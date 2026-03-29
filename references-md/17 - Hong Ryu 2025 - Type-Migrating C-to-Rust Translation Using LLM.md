# Type-migrating C-to-Rust Translation Using a Large Language Model

## 1. Metadados

| Campo | Valor |
|---|---|
| Título | Type-migrating C-to-Rust translation using a large language model |
| Autores | Jaemin Hong, Sukyoung Ryu |
| Ano | 2025 |
| Publicação | Empirical Software Engineering, Volume 30, Article 3 |
| Tipo | Artigo de Pesquisa (Peer-Reviewed) |
| DOI | https://doi.org/10.1007/s10664-024-10573-2 |
| Páginas | 38 páginas |
| Instituições | School of Computing, KAIST (Korea Advanced Institute of Science and Technology), Daejeon, Coreia do Sul |
| Data de Publicação | Online: 17 de outubro de 2024; Aceito: 10 de outubro de 2024 |

## 2. Palavras-chave

- Rust (linguagem de programação)
- Tradução de código
- Migração de tipos
- Modelos de linguagem grande (LLM)
- C-to-Rust
- ChatGPT
- Análise estática
- Segurança de memória
- Tradução automática de código
- Type checking
- Compiler feedback
- Modernização de sistemas legados

## 3. Resumo (300-500 palavras em português)

Este artigo aborda o problema desafiador de traduzir programas escritos em C para Rust de forma automática, com foco especial na migração de tipos nas assinaturas das funções. Rust é uma linguagem moderna que oferece garantias de segurança contra erros de memória e data races através de seu robusto sistema de tipos, enquanto C é vulnerável a essas classes de bugs. A tradução manual de código legado de C para Rust é extremamente demorada e propensa a erros, motivando a busca por soluções de automação.

O trabalho propõe aproveitamento de modelos de linguagem grande (LLMs), como GPT-3.5 Turbo e GPT-4o mini, para realizar a tradução automática com migração de tipos. A migração de tipos é um desafio fundamental porque existe correspondência m-para-n entre tipos C e Rust: um único tipo C pode ser mapeado para múltiplos tipos Rust diferentes dependendo do contexto semântico, e vice-versa. Além disso, simplesmente solicitar ao LLM que traduza funções C individualmente resulta em código Rust com tipos não-migrados ou mal-migrados, além de grande quantidade de erros de tipo.

O artigo apresenta Tymcrat (Type-migrating C-to-Rust automatic translator), uma ferramenta que implementa três técnicas principais: (1) geração de múltiplas assinaturas candidatas para cada função, permitindo que o LLM explore diferentes opções de migração de tipos; (2) augmentação de funções com assinaturas de suas cálees já traduzidas, fornecendo contexto crucial para reestruturar corretamente os corpos das funções; e (3) correção iterativa de erros de tipo usando feedback do compilador Rust, aplicando automaticamente as sugestões do compilador ou solicitando que o LLM corrija erros não-sugeridos.

A avaliação empírica abrangeu 41 programas GNU escritos em C. Os resultados demonstram que a abordagem proposta alcança um aumento de 63,5% em tipos migrados e uma redução de 71,5% em erros de tipo em comparação com a tradução naïve (linha de base). A análise revelou introdução de 73 tipos Rust distintos quando usando GPT-3.5 Turbo com 4 assinaturas candidatas. Estudos de caso indicaram que 82% das traduções usando GPT-3.5 Turbo e 85% usando GPT-4o mini seguem idiomas Rust apropriados. O custo monetário médio para traduzir um programa foi de apenas $10,76, tornando a abordagem economicamente viável.

O trabalho contribui significativamente ao combinar técnicas de aprendizado de máquina com análise estática e feedback de compilador, demonstrando que LLMs podem ser efetivamente leverageds para tarefas complexas de transformação de código quando apropriadamente guiados e fornecidos com informações contextuais de qualidade.

## 4. Contexto e Motivação (200-400 palavras)

Rust é uma linguagem de programação de sistemas modernista que resolve limitações críticas do C através de um sistema de tipos robusto e regras de borrowing que garantem, formalmente, a ausência de erros de memória e data races. Enquanto isso, programas C legacy contêm vulnerabilidades estruturais: invalid memory accesses, buffer overflows, use-after-free bugs e race conditions são comuns e frequentemente resultam em vulnerabilidades de segurança críticas.

A motivação para este trabalho surge de reconhecimento crescente na comunidade de programação de sistemas sobre o valor de migrar código Critical C para Rust. Mozilla substituiu módulos do Firefox com versões Rust do Servo. O kernel Linux oficialmente adicionou suporte a Rust. Esses exemplos ilustram que C-to-Rust translation é uma prática reconhecida como valiosa para aumentar confiabilidade e segurança em sistemas críticos.

Contudo, tradução manual demanda esforço significativo. Para programas com milhões de linhas de código, a automação é essencial. A maior barreira técnica não é simplesmente "reescrever código C em sintaxe Rust", mas sim realizar migração genuína de tipos—remover tipos C inseguros e introduzir tipos Rust que ofereçam garantias de segurança.

Abordagens existentes (C2Rust, Laertes, Crown, Concrat) utilizam análise estática para migrar apenas um conjunto muito limitado de tipos Rust (menos de 10 tipos especializados cada). Como Rust oferece mais de 600 tipos primitivos e de biblioteca, essas abordagens deixam a maioria dos tipos não-migrados. Isso reflete um segundo achado importante: investigação em dez projetos Rust mais populares do GitHub revelou que programadores Rust usam pelo menos 120 tipos distintos em assinaturas de funções.

Projetar análise estática especializada para centenas de tipos restantes seria computacionalmente impraticável. Esta limitação motiva exploração de abordagem alternativa: leveragiar Large Language Models, que foram treinados em vasto corpus de código idiomatic e, portanto, possuem conhecimento encapsulado sobre semântica de programas e idiomas linguísticos—incluindo qual tipo Rust é apropriado em determinado contexto.

## 5. Fundamentação Teórica (300-500 palavras)

**Desafios Fundamentais da Migração de Tipos C-to-Rust**

O trabalho fundamenta-se em dois desafios principais que explicam por que tradução de código é não-trivial neste domínio:

**Desafio 1: Correspondência M-para-N de Tipos**

Em contraste com Java-to-C# (onde existe relação 1:1 entre tipos), C-to-Rust apresenta correspondência complexa. Um exemplo prototípico: o tipo `int*` em C pode ser apropriadamente migrado para:
- `&mut i32` quando representar referência mutável segura
- `Option<i32>` quando implementar função parcial (que pode falhar)
- `*mut i32` quando segurança não puder ser garantida

A escolha correta depende fundamentalmente de como o parâmetro é utilizado e manipulado no corpo da função. Técnicas convencionais de mining de mapeamento de API (API mapping mining), efetivas para Java-to-C#, falham aqui porque requerem correspondência sintática biunívoca entre tipos.

**Desafio 2: Reestruturação de Corpos de Funções**

Após migração de tipo em assinatura, o corpo da função e de seus chamadores deve ser reestruturado. Exemplo: se `int*` é migrado para `Option<i32>` em função que retorna resultado de divisão, os padrões de verificação de erro mudam fundamentalmente—de verificação de código inteiro de retorno para pattern matching sobre `Option`.

Lidar com todos os padrões C possíveis via regras de reescrita sintáticas predefinidas demandaria esforço manual monumental.

**Fundamentação em Large Language Models**

O trabalho baseia-se em propriedade chave de LLMs modernos: foram treinados em bilhões de tokens de código humano-escrito e idiomático, capturando implicitamente conhecimento de:
- Semântica de programas
- Idiomas e padrões linguísticos
- Correspondências apropriadas entre tipos em diferentes linguagens

Estudos prévios (Chen et al. 2021; Yang et al. 2024) demonstraram que LLMs possuem capacidades promissoras em tarefas relacionadas a código: geração de código, repair, summarização.

**Técnica de Prompting Estruturado**

O trabalho incorpora princípio de "eliciting reasoning with prompting" (Mialon et al. 2023), especificamente chain-of-thought prompting (Kojima et al. 2022). Em vez de instruir LLM para traduzir diretamente, instruções estruturadas resultam em melhor performance:

1. Gerar múltiplas assinaturas candidatas
2. Traduzir função com cada candidata
3. Selecionar "melhor" tradução baseada em idioma Rust

**Feedback de Compilador como Sinal de Aprendizado**

Feedback iterativo do compilador Rust fornece sinal de qualidade estruturado. O compilador oferece duas categorias de mensagens de erro:
- Com sugestões automáticas de correção
- Sem sugestões (requerem raciocínio semântico)

Esta distinção fundamental estrutura a abordagem de correção iterativa.

## 6. Metodologia (300-500 palavras)

**Visão Geral da Abordagem**

A abordagem consiste em pipeline de transformação implementado em ferramenta Tymcrat. O fluxo é:

1. Análise sintática do programa C para construir grafo de chamadas
2. Ordenamento topológico: traduzir funções folha primeiro, progredindo para raiz
3. Para cada função: executar processo de 4 etapas

**Etapa 1: Geração de Assinaturas Candidatas**

Para função C dada, Tymcrat solicita ao LLM: "Se essa função fosse escrita em Rust, qual seria sua assinatura? Forneça N assinaturas idiomáticas distintas."

Configurável: n pode ser 1, 2, 3, ou 4 (estudo varia esse parâmetro). Qualidade crucial: descartar candidatas com erros de tipo antes de prosseguir.

Exemplo: função `div` (divisão com tratamento de erro) gera duas candidatas:
- `fn div(n: i32, d: i32, q: &mut i32) -> i32`
- `fn div(n: i32, d: i32) -> Option<i32>`

**Etapa 2: Tradução com Augmentação de Assinaturas de Cálees**

Estratégia crítica: traduzir cálees antes de callers. Ao traduzir função que chama outras, aumentar código-fonte C com assinaturas Rust já-traduzidas das funções chamadas.

Razão: sem informação sobre assinatura traduzida de callee, LLM não pode estruturar corretamente corpo da função. Exemplo: chamador de `div` deve compreender que `div` agora retorna `Option`, não inteiro, portanto debe usar pattern matching.

Desafio especial: recursão mútua. Solução: escolher arbitrariamente uma função mutuamente recursiva, traduzir sem assinaturas de outras, depois retraduzir com assinaturas disponíveis, mantendo assinatura original.

**Etapa 3: Correção Iterativa de Erros via Feedback do Compilador**

Algoritmo two-phase:

**Fix-by-Suggestion (Algoritmo 1):** Loop enquanto o compilador Rust oferece sugestões automáticas, aplicando-as iterativamente.

**Fix-by-LLM (Algoritmo 2):** Para erros residuais sem sugestões automáticas, enviar código errado + todas mensagens de erro ao LLM solicitando correção. Critério de sucesso: número de erros deve diminuir. Se não diminui, descartar tentativa e parar.

Type-checking separado: corpos de cálees substituídos com `todo!()` macro para prevenir que erros em cálees contaminem análise.

**Etapa 4: Seleção de Melhor Tradução**

Múltiplas traduções existem (uma por assinatura candidata). Critérios:
1. Primário: número mínimo de erros de tipo
2. Secundário (desempate): solicitar ao LLM selecionar mais idiomática, comparando duas por vez (limitation token)

**Implementação e Modelos**

Implementado em Rust com integração compilador Rust. Utilizados dois modelos LLM: GPT-3.5 Turbo e GPT-4o mini via OpenAI API. Temperatura = 0 para determinismo aproximado. Limite de 3.000 tokens por função. Paralelismo: múltiplas funções folha traduzidas simultaneamente; múltiplas candidatas de mesma função traduzidas em paralelo.

## 7. Principais Contribuições

* **Primeira aplicação sistemática de LLMs para type-migrating C-to-Rust translation**, identificando explicitamente desafios específicos (correspondência m-para-n, reestruturação de corpos) e propondo técnicas guiadas para resolvê-los.

* **Técnica de geração de assinaturas candidatas múltiplas**, aumentando probabilidade de migração apropriada de tipos ao instruir LLM a gerar várias assinaturas idiomáticas e selecionar a melhor baseada em validação de tipo.

* **Estratégia de augmentação com assinaturas de cálees traduzidas**, garantindo que quando LLM traduz função que chama outras, ele possui informação contextual crítica sobre como tipos foram migrados nas dependências.

* **Algoritmo iterativo de correção de erros de tipo baseado em feedback do compilador**, combinando sugestões automáticas do compilador com raciocínio semântico do LLM para resolver tipos residuais.

* **Tymcrat: ferramenta concreta implementando abordagem proposta**, avaliada em 41 programas GNU reais.

* **Avaliação empírica abrangente** cobrindo 5 research questions: (RQ1) efetividade em promover migração de tipos; (RQ2) qualidade de migração em relação a idiomas Rust; (RQ3) redução de erros de tipo; (RQ4) comparação com abordagens existentes; (RQ5) overhead de performance.

* **Demonstração que técnicas de prompting estruturado com LLMs + feedback de compilador > naïve LLM-based translation**, com ganhos de 63,5% em tipos migrados e 71,5% em redução de erros de tipo.

## 8. Resultados e Avaliação (500+ palavras, tabelas, métricas)

**RQ1: Promoção de Migração de Tipos**

| Configuração | Tipos Rust Introduzidos (GPT-3.5) | Tipos Rust Introduzidos (GPT-4o mini) |
|---|---|---|
| Tymcrat₀ (baseline) | 1,450 | 1,450 |
| Tymcrat₁ | +5.0% | -11.9% |
| Tymcrat₂ | +43.3% | +5.6% |
| Tymcrat₃ | +59.2% | +15.5% |
| Tymcrat₄ | +63.5% | +18.8% |

Achados principais:
- Gerar 2+ assinaturas candidatas efetivamente promove migração de tipos
- GPT-4o mini demonstra melhor performance baseline (1,450 tipos mesmo sem candidatas)
- Ganhos maiores com GPT-3.5 Turbo sugerem que LLMs menor-capacidade beneficiam mais de múltiplos candidatos
- Proporção de assinaturas fully-migrated (contendo apenas tipos comuns e Rust):
  - GPT-3.5: Tymcrat₀ 70.7% → Tymcrat₄ 79.9% (aumento de 14.8%)
  - GPT-4o mini: Tymcrat₀ 87.1% → Tymcrat₄ 85.6%

Assinaturas unmigrated (contendo apenas tipos C):
  - GPT-3.5: Tymcrat₀ 13.0% → Tymcrat₄ 2.1% (redução 84.7%)
  - GPT-4o mini: Tymcrat₀ 3.0% → Tymcrat₄ 1.4% (redução 50.9%)

**RQ2: Qualidade de Migração de Tipos**

Análise de diversidade de tipos Rust introduzidos:

| Métrica | GPT-3.5 Turbo | GPT-4o mini |
|---|---|---|
| Tipos distintos (Tymcrat₀) | 41 | 57 |
| Tipos distintos (Tymcrat₄) | 73 | 69 |
| Aumento de diversidade | 78.0% | 21.1% |

Top 15 tipos introduzidos (Tymcrat₄, GPT-3.5 Turbo em frequência decrescente):
reference > Result > str > Option > slice > String > Box > Vec > File > never > Write > tuple > Cow > Metadata > Ordering

Comparação com real-world Rust projects (10 mais estrelados no GitHub):
- 9 tipos em comum entre tradução (Tymcrat₄) e código real
- Tipos não-idiomáticos identificados: File (deveria ser Write/Read traits), Cow (frequentemente desnecessário), Any (deveria ser generics)

Estudos de caso (300 funções, 10 por tipo):
- Amostra: 10% margem de erro, 90% confiança
- GPT-3.5 Turbo: 123/150 funções (82%) aderem a idiomas Rust
- GPT-4o mini: 128/150 funções (85%) aderem a idiomas Rust
- Concordância entre avaliadores: 281/300 casos (93.7%)

**RQ3: Redução de Erros de Tipo**

| Configuração | Erros de Tipo (GPT-3.5) | Erros de Tipo (GPT-4o mini) |
|---|---|---|
| Tymcrat⁻ᶠᵃ₄ (baseline) | ~100 | ~400 |
| Tymcrat⁻ᶠ₄ (sem error fixes) | -29.6% | -34.9% |
| Tymcrat⁻ᵃ₄ (sem augmentation) | -53.2% | -58.7% |
| Tymcrat₄ (full approach) | -65.1% | -71.5% |

Funções sem erros de tipo:
- GPT-3.5: baseline 100% + 213.5% com full approach
- GPT-4o mini: baseline 100% + 197.4% com full approach
- Proporção final com Tymcrat₄ + GPT-4o mini: apenas 55.9% funções sem erros

Avaliação de correção semântica (41 funções selecionadas aleatoriamente por programa):
- GPT-3.5 Turbo: 56.1% traduzidas corretamente (23/41), 43.9% semanticamente incorretas
- GPT-4o mini: 78.0% traduzidas corretamente (32/41), 22.0% semanticamente incorretas
- Cruzamento entre avaliadores: 30/41 GPT-3.5, 35/41 GPT-4o mini

Conclusão importante: ausência de erros de tipo ≠ correção semântica

**RQ4: Comparação com Abordagens Existentes**

| Abordagem | Assinaturas Fully-Migrated | Erros de Tipo | Preservação de Semântica |
|---|---|---|---|
| C2Rust | 12.4% | 0 | Sim (sintático) |
| Laertes | 16.9% | 0 | Sim |
| Crown | 21.6% | 0 | Sim |
| Tymcrat₄ (GPT-4o mini) | 88.5% a 91.3% | 148-597 por programa | Não guarentido |

Tymcrat migra significativamente mais tipos, mas introduz erro de tipo que outras abordagens estáticas evitam.

**RQ5: Overhead**

| Métrica | Tymcrat₀ → Tymcrat₄ |
|---|---|
| Tempo de tradução (GPT-3.5) | +98.8% |
| Tempo de tradução (GPT-4o mini) | +68.5% |
| Tempo com error fixes (ambos) | +115-194.9% |
| Input tokens (GPT-3.5) | +233.2% |
| Output tokens (GPT-3.5) | +287.0% |
| Custo monetary médio | $10.76 por programa |

Distribuição de tempos (Tymcrat₄ GPT-4o mini):
- Mínimo: 287 segundos (time-1.9)
- Máximo: 9,900 segundos (nano-7.2)
- Desvio padrão: 2,349 segundos
- Conclusão: tempo razoável para transformação one-shot

## 9. Trabalhos Relacionados (200-400 palavras)

**Tradução Neural de Linguagens de Programação**

O campo de tradução neural de código tem sido extensivamente estudado na última década. Abordagens iniciais (Nguyen et al. 2013, 2014, 2015; Chen et al. 2018) utilizaram aprendizado supervisionado, mas limitados a pares de linguagens com dados de treinamento adequados (ex.: Java-C#).

TransCoder (Roziere et al. 2020) introduziu aprendizado não-supervisionado, permitindo treinamento com bases de código monolíngues. Extensões subsequentes (Lachaux et al. 2021; Roziere et al. 2022; Szafraniec et al. 2023) melhoraram TransCoder incorporando código ofuscado, testes unitários e representações intermediárias de compiladores. SDA-Trans (Liu et al. 2023) também emprega abordagem não-supervisionada mas leveragia estrutura sintática e conhecimento de domínio.

Limitação crítica: essas abordagens focam em pequenos programas (1-2 funções) e não motivaram augmentação de funções com assinaturas de cálees.

**LLMs para Tradução de Código**

Poucos estudos exploraram LLMs pré-treinados para tradução de código. UniTrans (Yang et al. 2024b) é notável por fornecer informação adicional (testes unitários gerados) e solicitar correções iterativas. Porém, UniTrans visa programas pequenos sem tipos complexos, focando em correção semântica rater que migração de tipos.

Pan et al. (2024) categorizaram bugs de tradução produzidos por LLMs através de múltiplos pares de linguagens, cobrindo erros de tipo e runtime.

**Avaliação de Código Traduzido**

Métricas convencionais incluem BLEU (Nguyen et al. 2013), adequado para análise sintática de sequências de tokens. CodeBLEU (Ren et al. 2020) melhora BLEU considerando similaridade de árvores sintáticas e grafos de dataflow.

Computational accuracy (Roziere et al. 2020) verifica preservação de semântica através execução de testes unitários. Este trabalho não emprega essas métricas porque: (1) ausência de código Rust humano-traduzido para benchmark; (2) erros de tipo previnem compilação e execução de testes.

**Tradução Estática C-to-Rust Existente**

- **C2Rust**: tradução sintática mantendo fidelidade sintática, introduz apenas 2 tipos Rust (never, Option para ponteiros de função)
- **Laertes**: estende C2Rust com análise de Rust compiler e analysis, introduz reference/slice/Box, 16.9% assinaturas fully-migrated
- **Crown**: análise de ownership, 21.6% assinaturas fully-migrated, mas crashes com variadic functions/unions
- **Concrat**: especializado em lock-related types para programas concorrentes, introduz guard types

Contribuição deste trabalho: combinação inédita de LLMs com técnicas de guia estruturado e feedback de compilador, demonstrando viabilidade de abordagem hybrid machinery-learning-meets-static-analysis.

## 10. Limitações

**Limitações Técnicas Intrínsecas**

* **Comportamento não-determinístico de LLMs**: Apesar de temperatura = 0, LLMs podem ainda exibir comportamento não-determinístico. Tymcrat pode produzir resultados diferentes para mesmo programa em execuções distintas. Mitigação: executar múltiplas vezes e agregar resultados.

* **Limite de tokens**: Funções excedendo 3.000 tokens não são traduzidas. Programas com funções grandes são apenas parcialmente traduzidas. (41 programas testados omitiem 1-26 funções cada).

* **Preservação de semântica não garantida**: 44% das funções sem erros de tipo (GPT-3.5) e 22% (GPT-4o mini) exibem comportamento semanticamente incorreto. Ausência de erros de tipo não implica correção.

* **Taxa residual alta de erros de tipo**: Mesmo com Tymcrat₄ + GPT-4o mini (versão otimizada), 44.1% das funções contêm ainda erros de tipo. Tradução automatizada não é fim-to-end compilável para maioria programas.

**Limitações em Qualidade de Migração de Tipos**

* **Tipos não-idiomáticos residuais**: 18% traduções (GPT-3.5) e 15% (GPT-4o mini) utilizam tipos não-idiomáticos (Result desnecessário, File vs Write/Read, Cow retornado, Any para generics).

* **Não cobre borrow checking**: Rust possui duas fases de verificação: type checking e borrow checking. Este trabalho somente aborda tipo; borrow errors podem surgir após corrigir tipo errors.

**Limitações em Escopo e Generalização**

* **Seleção de benchmark viiesada**: Programas coletados de GNU Package Blurbs podem compartilhar estilos similares. Exclusão de programas > 100K LOC omite padrões complexos em software large-scale.

* **Filtro Wikipedia**: Seleção de 41 de 88 programas baseada em entrada Wikipedia exclui packages mais recentes using modern C practices.

* **Ausência de testes de regressão**: Sem test suites executáveis (programas não compilam), impossível verificar automaticamente correção tradução. Apenas case studies manuais (41 funções) feitos.

* **Modelos específicos**: Avaliação utiliza apenas GPT-3.5 Turbo e GPT-4o mini. Generalizabilidade para modelos open-source ou proprietários diferentes não estabelecida.

## 11. Trabalhos Futuros

**Integração com Análise Estática**

* Explorar técnicas que combinam força relativa: LLMs para type migration em escala, análise estática para corretude garantida. Exemplo: usar static analysis para determinar se função é realmente parcial antes de instruir LLM a introduzir Option/Result.

* Implementar heurísticas baseadas em padrões sintáticos para reduzir tipos não-idiomáticos (ex.: evitar File em favor Write/Read traits; reduzir Any via generics; minimizar Cow desnecessário).

**Aprimoramento de Correção Semântica**

* Desenvolver técnicas automáticas para verificar preservação de semântica tradução. Gerar testes unitários automaticamente ou usar formal verification tools como SMT solvers.

* Classificar tipos de erros não-resolvidos (seguindo metodologia Pan et al. 2024) para guiar desenvolvimento de técnicas específicas por classe de erro.

**Extensão a Borrow Checking**

* Atual trabalho somente aborda type checking. Rust borrow checking é igualmente crítico. Futuro: estender abordagem para lidar com borrow errors—exemplo, usando análise de lifetime para guiar LLM.

**Escalabilidade e Modelos Alternativos**

* Testar com modelos open-source (LLaMA, Mistral) ou mais novos (GPT-4o full, Claude).

* Aumentar limite de tokens por função ou implementar stratégia para funções grandes (chunking, summarização).

* Explorar fine-tuning de LLMs em corpus C-to-Rust existente.

**Avaliação Mais Abrangente**

* Incluir C programs de fontes diversas (Windows/POSIX, embedded systems, kernels).

* Condutor mais case studies com mais pesquisadores para aumentar confiabilidade avaliação qualitativa.

* Executar programas traduzidos contra test suites quando parcialmente compiláveis.

## 12. Referências Citadas - Principais (20-30 refs)

1. Ahmed, T., & Devanbu, P. (2023). Few-shot training LLMs for project-specific code-summarization. In *Proceedings of ASE '23*.

2. Chen, H., Mao, Y., Wang, X., et al. (2011). Linux kernel vulnerabilities: State-of-the-art defenses and open problems. In *Proceedings of APSys '11*.

3. Chen, M., Tworek, J., Jun, H., et al. (2021a). Evaluating large language models trained on code. arXiv:2107.03374.

4. Chen, X., Liu, C., & Song, D. (2018). Tree-to-tree neural networks for program translation. In *NeurIPS*, vol. 31.

5. De Simone, S. (2022). Linux 6.1 officially adds support for Rust in kernel. InfoQ.

6. Dong, Y., Jiang, X., Jin, Z., & Li, G. (2024). Self-collaboration code generation via ChatGPT. arXiv:2304.07590.

7. Emre, M., Schroeder, R., Dewey, K., & Hardekopf, B. (2021). Translating C to safer Rust. *Proc. ACM Program. Lang.*, 5(OOPSLA).

8. Emre, M., Boyland, P., Parekh, A., et al. (2023). Aliasing limits on translating C to safe Rust. *Proc. ACM Program. Lang.*, 7(OOPSLA1).

9. Fan, Z., Gao, X., Mirchev, M., Roychoudhury, A., & Tan, S. H. (2023). Automated repair of programs from large language models. In *ICSE '23*.

10. Feng, Z., Guo, D., Tang, D., et al. (2020). CodeBERT: A pre-trained model for programming and natural languages. arXiv:2002.08155.

11. Goregaokar, M. (2017). Fearless concurrency in Firefox Quantum. Rust Blog.

12. Guo, D., Ren, S., Lu, S., et al. (2021). GraphCodeBERT: Pre-training code representations with data flow. arXiv:2009.08366.

13. Hong, J., & Ryu, S. (2023). Concrat: An automatic C-to-Rust lock API translator for concurrent programs. In *ICSE '23*.

14. Hutt, T. (2021). Would Rust secure cURL? Blog post.

15. Jung, R., Jourdan, J. H., Krebbers, R., & Dreyer, D. (2017). RustBelt: Securing the foundations of Rust. *Proc. ACM Program. Lang.*, 2(POPL).

16. Kojima, T., Gu, S. S., Reid, M., Matsuo, Y., & Iwasawa, Y. (2022). Large language models are zero-shot reasoners. In *NeurIPS*, vol. 35.

17. Lachaux, M. A., Roziere, B., Szafraniec, M., & Lample, G. (2021). DOBF: Deobfuscation pre-training objective for programming languages. In *NeurIPS*, vol. 34.

18. Li, J., Li, G., Li, Y., & Jin, Z. (2023a). Structured chain-of-thought prompting for code generation. arXiv:2305.06599.

19. Li, J., Zhao, Y., Li, Y., Li, G., & Jin, Z. (2023b). AceCode: Utilizing existing code to enhance code generation. arXiv:2303.17780.

20. Liu, F., Li, J., & Zhang, L. (2023). Syntax and domain aware model for unsupervised program translation. In *ICSE '23*.

21. Matsakis, N. D., & Klock, F. S. (2014). The Rust language. In *HILT '14*.

22. Mialon, G., Dessì, R., Lomeli, M., et al. (2023). Augmented language models: A survey. arXiv:2302.07842.

23. Nguyen, A. T., Nguyen, T. T., & Nguyen, T. N. (2013). Lexical statistical machine translation for language migration. In *ESEC/FSE '13*.

24. OpenAI (2022). Introducing ChatGPT. Blog post.

25. OpenAI (2024). GPT-4o mini: Advancing cost-efficient intelligence. Blog post.

26. Ouyang, L., Wu, J., Jiang, X., et al. (2022). Training language models to follow instructions with human feedback. In *NeurIPS*, vol. 35.

27. Pan, R., Ibrahimzada, A. R., Krishna, R., et al. (2024). Lost in translation: A study of bugs introduced by LLMs while translating code. In *ICSE '24*.

28. Ren, S., Guo, D., Lu, S., et al. (2020). CodeBLEU: A method for automatic evaluation of code synthesis. arXiv:2009.10297.

29. Roziere, B., Lachaux, M. A., Chanussot, L., & Lample, G. (2020). Unsupervised translation of programming languages. In *NeurIPS*, vol. 33.

30. Zhang, H., David, C., Yu, Y., & Wang, M. (2023). Ownership guided C to Rust translation. In *CAV '23*.

## 13. Sobre os Autores

**Jaemin Hong** é candidato a PhD em Ciência da Computação na School of Computing do KAIST (Korea Advanced Institute of Science and Technology), Daejeon, Coreia do Sul. Seus interesses de pesquisa incluem análise estática e transformação de programas. Hong recebeu seu B.S. em Ciência da Computação e Ciências Matemáticas pelo KAIST. Este trabalho representa contribuição significativa como primeira-autor no domínio de tradução automática de código leveragando Large Language Models.

**Sukyoung Ryu** é Professora na School of Computing do KAIST. Seus interesses de pesquisa abrangem linguagens de programação e análise de programas. Ryu é recipiente de vários prêmios incluindo Google Faculty Research Award e múltiplos Prêmios de Melhor Artigo em conferências top-tier. Recebeu seu PhD em Ciência da Computação pelo KAIST e trabalhou na Harvard University e Sun Microsystems Laboratories. Ryu forneceu supervisão crítica e direcionamento científico para este projeto, além de contribuição substancial para redação final.

O trabalho foi suportado por financiamento do National Research Foundation of Korea (NRF), Institute for Information & Communications Technology Promotion (IITP), e Samsung Electronics Co., Ltd.

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA (200-400 palavras - MAIS IMPORTANTE)

Este trabalho possui relevância profunda e direta para modernização de sistemas legados, particularmente mainframes, em contexto de aplicação de Inteligência Artificial.

**Analogia Estrutural C ↔ COBOL**

Embora o artigo trate especificamente C-to-Rust, os desafios fundamentais são análogos a COBOL-to-modern-language migration. COBOL, como C, é linguagem procedural sem type system robusto ou garantias de segurança. Sistemas mainframe críticos freqüentemente codificam lógica business complexa em COBOL com poucas abstrações de tipo, vulneráveis a erros de dados e inconsistências. Aplicação direta de abordagem deste artigo poderia aplicar LLMs para COBOL-to-Java, COBOL-to-Python, ou COBOL-to-Rust translation com type migration.

**Escala e Custo Econômico**

Mainframe modernization é problema de escala: programas legacy podem conter milhões de linhas de código. Translação manual é prohibitivamente cara. Este trabalho demonstra que tradução automatizada via LLMs é economicamente viável: $10.76 por programa em média. Para portfólio mainframe de centenas/milhares de programas, custo total permaneceria administrável comparado com esforço manual estimado em anos-pessoa.

**Sintonia entre Desafios e Solução Proposta**

Desafios articulated neste artigo ecoam exactamente em modernização legacy:

1. **Complexidade semântica**: Código legacy embute conhecimento business implícito em estruturas e tipos idiossincráticos. LLMs, treinados em código moderno idiomatic, podem inferir intenção e sugerir abstrações mais limpas—exemplo, COBOL group items → Java objects com proper encapsulation.

2. **Contextualização transitive**: O trabalho enfatiza provisão de contexto (assinaturas de funções cálees) ao LLM. Em modernização mainframe, contexto análogo (formato de registros, dependências entre módulos) igualmente crítico. Arquitetura proposta é generalizável.

3. **Iteração guiada por feedback**: Compiler feedback (Rust) fornece sinal estruturado. Em COBOL, equivalente seria static analyzer ou type builder—ferramenta que articula violações de contrato entre camadas legacy, guiando LLM iterativamente.

**Mitigação de Risco via Tipos**

Rust oferece garantias formais de segurança. Similarmente, migração COBOL → linguagem com type system robusto (Java, Rust, mesmo Python com type hints) reduz surface de bugs. Validação de tipo automated (como proposto neste artigo) significa que bugs são captured durante transformação, não em produção.

**Combinação IA + Análise Estática**

Conclusão do artigo enfatiza complementaridade: abordagens baseadas em análise estática (determinísticas, garantem correção) com abordagens LLM-based (flexíveis, escaláveis). Para mainframe modernization, estratégia optimal seria:

- LLM para geração de candidate refactorings em escala
- Static analysis para validação e garantias de preservação de semântica
- Iteração guiada por compiler/linter feedback

This hybrid approach maximizes benefits of both worlds.

## 15. Citações-Chave (5-10 citações diretas em inglês)

1. "Rust, a modern system programming language, introduces new types that prevent memory bugs and data races... translating legacy system programs from C to Rust emerges as a promising approach to enhance their reliability." (p. 2)

2. "Type migration cannot be achieved through syntactic mappings between type names... a single C type can be migrated to multiple Rust types, and multiple C types can be migrated to a single Rust type." (p. 2)

3. "LLMs are trained on vast collections of human-written code, providing an intuitive understanding of program semantics and programming idioms... they have the potential to translate C functions to Rust while migrating the types in their signatures." (p. 3)

4. "Simply requesting LLMs to translate each C function does not yield satisfactory results for various reasons... they often retain a C type as it is or migrate a C type to a Rust type not following Rust idioms." (p. 3)

5. "To increase the possibility of migrating each C type to a proper Rust type, we explicitly instruct the LLM to perform the following steps: (1) generate multiple candidate Rust signatures for each C function; (2) translate the function using each candidate signature; and (3) select the most idiomatic translation." (p. 3)

6. "Compared to Tymcrat₀ and Tymcrat₄, the proposed approach increases fully-migrated signatures by 14.8% and decreases unmigrated types by 84.7% compared to the baseline." (p. 19)

7. "The proposed approach migrates significantly more types than existing approaches, including C2Rust, Laertes, Crown, and Concrat." (p. 29)

8. "Future research should explore the possibility of combining LLM-based translation with static analysis-based translation to effectively migrate types while avoiding type errors." (p. 29)

## 16. Análise Crítica (200-300 palavras)

**Pontos Fortes**

O trabalho representa avanço significativo na aplicação de LLMs para transformação de código. A identificação explícita de desafios (correspondência m-para-n, reestruturação de corpos) é rigorosa. O design das três técnicas (gerção de candidatas, augmentação com signatures de cálees, iteração baseada em feedback de compilador) é elegante e principled. Avaliação empírica é abrangente, cobrindo 5 research questions distintas com metrics múltiplos, e comparação com abordagens existentes fornece contexto valioso.

**Limitações Críticas**

1. **Correção semântica não garantida**: 44% das funções sem erros de tipo (GPT-3.5) ainda apresentam comportamento semanticamente incorreto. Para modernização critical-systems (mainframes), essa taxa é inaceitavelmente alta. O artigo não propõe solução satisfatória.

2. **Taxa residual de tipo errors**: 55.9% máximo funções sem erros (GPT-4o mini + full approach) significa tradução não é end-to-end viável sem intervenção humana extensiva. Reivindicação de "automação" é parcial.

3. **Limitação de tamanho de função**: 3.000-token cutoff exclui funções grandes. Muitos programas legacy contêm funções volumosas que não são traduzidas. Escalabilidade é questionável.

4. **Dependência de modelo proprietary**: Uso de GPT-3.5 Turbo e GPT-4o mini introduce dependência de APIs de terceiros, custo contínuo, e questões de privacidade (código enviado a OpenAI). Generalizabilidade para modelos open-source não demonstrada.

**Recomendações para Melhoria**

- Integrar verificação formal ou SMT solvers para garantir preservação de semântica
- Testar com modelos open-source para reduzir dependência proprietary
- Extend a borrow checking (não apenas type checking) para Rust
- Avaliar em C programs de diversos domínios além GNU packages

**Conclusão**

Trabalho sólido que demonstra viabilidade de LLMs em transformação de código guiada. Porém, longe de ser solução completa. Futuro deve focar em hybrid approaches integrando machine learning + análise estática + formal verification para atingir confiabilidade necessária em modernização de sistemas críticos legacy.

---