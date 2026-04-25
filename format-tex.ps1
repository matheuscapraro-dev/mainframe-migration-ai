[CmdletBinding()]
param(
    [string[]]$Path = @('main.tex'),

    [switch]$All,

    [ValidateRange(40, 200)]
    [int]$Width = 100
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$protectedEnvironments = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
@(
    'verbatim', 'lstlisting', 'minted', 'alltt',
    'tabular', 'tabular*', 'longtable',
    'align', 'align*', 'equation', 'equation*', 'displaymath',
    'figure', 'figure*', 'table', 'table*',
    'tikzpicture',
    'itemize', 'enumerate', 'description',
    'thebibliography'
) | ForEach-Object {
    [void]$protectedEnvironments.Add($_)
}

$structuralCommands = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
@(
    'documentclass', 'usepackage', 'providecommand', 'newcommand', 'renewcommand',
    'title', 'author', 'address', 'maketitle',
    'part', 'chapter', 'section', 'subsection', 'subsubsection', 'paragraph', 'subparagraph',
    'tableofcontents', 'listoffigures', 'listoftables',
    'includegraphics', 'centering', 'caption', 'label',
    'item', 'bibitem',
    'bibliographystyle', 'bibliography',
    'input', 'include', 'appendix'
) | ForEach-Object {
    [void]$structuralCommands.Add($_)
}

function Get-BeginEnvironment {
    param([string]$Line)

    if ($Line.Trim() -match '^\\begin\{([^}]+)\}') {
        return $Matches[1]
    }

    return $null
}

function Get-EndEnvironment {
    param([string]$Line)

    if ($Line.Trim() -match '^\\end\{([^}]+)\}') {
        return $Matches[1]
    }

    return $null
}

function Test-IsStructuralLine {
    param([string]$Line)

    if ([string]::IsNullOrWhiteSpace($Line)) {
        return $false
    }

    $trim = $Line.TrimStart()

    if ([System.Text.RegularExpressions.Regex]::IsMatch($Line, '(^|[^\\])%')) {
        return $true
    }

    if ($trim -eq '}') {
        return $true
    }

    if ($Line -match '\\\\') {
        return $true
    }

    if ($Line -match '^\s') {
        return $true
    }

    if ($trim -match '^\\([A-Za-z@]+)\b') {
        return $structuralCommands.Contains($Matches[1])
    }

    return $false
}

function Get-ReflowedParagraphLines {
    param(
        [string[]]$Lines,
        [int]$Limit
    )

    $normalizedText = ($Lines | ForEach-Object { $_.Trim() }) -join ' '
    $normalizedText = [System.Text.RegularExpressions.Regex]::Replace($normalizedText, '\s+', ' ').Trim()

    if ([string]::IsNullOrWhiteSpace($normalizedText)) {
        return @()
    }

    $result = New-Object 'System.Collections.Generic.List[string]'
    $currentLine = ''

    foreach ($word in ($normalizedText -split ' ')) {
        if ([string]::IsNullOrEmpty($currentLine)) {
            $currentLine = $word
            continue
        }

        if (($currentLine.Length + 1 + $word.Length) -le $Limit) {
            $currentLine += ' ' + $word
        } else {
            $result.Add($currentLine)
            $currentLine = $word
        }
    }

    if ($currentLine.Length -gt 0) {
        $result.Add($currentLine)
    }

    return $result
}

function Resolve-TexFiles {
    param(
        [string[]]$Entries,
        [switch]$UseAll
    )

    $resolvedFiles = New-Object 'System.Collections.Generic.List[string]'

    if ($UseAll) {
        Get-ChildItem -Path $PSScriptRoot -Filter *.tex -File -Recurse |
            Sort-Object FullName |
            ForEach-Object {
                $resolvedFiles.Add($_.FullName)
            }

        return $resolvedFiles | Select-Object -Unique
    }

    foreach ($entry in $Entries) {
        $items = Get-ChildItem -Path $entry -ErrorAction Stop

        foreach ($item in $items) {
            if ($item.PSIsContainer) {
                Get-ChildItem -Path $item.FullName -Filter *.tex -File -Recurse |
                    Sort-Object FullName |
                    ForEach-Object {
                        $resolvedFiles.Add($_.FullName)
                    }

                continue
            }

            if ($item.Extension -ine '.tex') {
                throw "The path '$($item.FullName)' is not a .tex file."
            }

            $resolvedFiles.Add($item.FullName)
        }
    }

    return $resolvedFiles | Select-Object -Unique
}

function Format-TexFile {
    param(
        [string]$FilePath,
        [int]$Limit
    )

    $lines = [System.IO.File]::ReadAllLines($FilePath)
    $outputLines = New-Object 'System.Collections.Generic.List[string]'
    $paragraphBuffer = New-Object 'System.Collections.Generic.List[string]'
    $environmentStack = New-Object 'System.Collections.Generic.Stack[string]'

    function Flush-ParagraphBuffer {
        if ($paragraphBuffer.Count -eq 0) {
            return
        }

        foreach ($formattedLine in (Get-ReflowedParagraphLines -Lines $paragraphBuffer -Limit $Limit)) {
            $outputLines.Add($formattedLine)
        }

        $paragraphBuffer.Clear()
    }

    foreach ($line in $lines) {
        $beginEnvironment = Get-BeginEnvironment -Line $line
        $endEnvironment = Get-EndEnvironment -Line $line
        $insideProtectedEnvironment = $environmentStack.Count -gt 0

        if ([string]::IsNullOrWhiteSpace($line)) {
            Flush-ParagraphBuffer
            $outputLines.Add('')
            continue
        }

        if ($beginEnvironment) {
            Flush-ParagraphBuffer
            $outputLines.Add($line)

            if ($protectedEnvironments.Contains($beginEnvironment)) {
                $environmentStack.Push($beginEnvironment)
            }

            continue
        }

        if ($endEnvironment) {
            Flush-ParagraphBuffer
            $outputLines.Add($line)

            if ($environmentStack.Count -gt 0 -and $environmentStack.Peek().Equals($endEnvironment, [System.StringComparison]::OrdinalIgnoreCase)) {
                [void]$environmentStack.Pop()
            }

            continue
        }

        if ($insideProtectedEnvironment) {
            $outputLines.Add($line)
            continue
        }

        if (Test-IsStructuralLine -Line $line) {
            Flush-ParagraphBuffer
            $outputLines.Add($line)
            continue
        }

        $paragraphBuffer.Add($line)
    }

    Flush-ParagraphBuffer

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllLines($FilePath, $outputLines, $utf8NoBom)
}

$targetFiles = @(Resolve-TexFiles -Entries $Path -UseAll:$All)

if (-not $targetFiles -or $targetFiles.Count -eq 0) {
    throw 'No .tex files were found to format.'
}

foreach ($file in $targetFiles) {
    Format-TexFile -FilePath $file -Limit $Width
    Write-Host ("Formatted {0}" -f (Resolve-Path -Relative $file))
}

Write-Host ("Done. {0} file(s) formatted." -f $targetFiles.Count)