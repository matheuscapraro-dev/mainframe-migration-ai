# MoDisco: Um Framework de Engenharia Reversa Orientada a Modelos

## Metadados

| Campo | Informação |
|-------|-----------|
| **Autores** | Hugo Brunelière, Jordi Cabot, Grégoire Dupé, Frédéric Madiot |
| **Ano de Publicação** | 2014 |
| **Tipo** | Artigo de Pesquisa |
| **Periódico** | Information and Software Technology, vol. 56 (2014) |
| **DOI** | http://dx.doi.org/10.1016/j.infsof.2014.04.007 |
| **Páginas** | 1012–1032 |
| **Data de Recebimento** | 18 de fevereiro de 2013 |
| **Data de Aceitação** | 3 de abril de 2014 |
| **Data de Publicação Online** | 13 de abril de 2014 |
| **Instituições** | AtlanMod (Inria & LINA) - Ecole des Mines de Nantes, Mia-Software, Obeo |
| **Localização Instituições** | Nantes, Carquefou, França |

## Palavras-chave

- Engenharia Reversa (Reverse Engineering)
- Sistemas Legados (Legacy Systems)
- Model Driven Engineering (MDE)
- Framework
- Model Driven Reverse Engineering (MDRE)
- Modernização de Software
- Refatoração
- Retro-documentação
- Qualidade de Software

## Resumo

Este artigo apresenta o MoDisco, um framework de código aberto para Engenharia Reversa Orientada a Modelos (MDRE - Model Driven Reverse Engineering). O MoDisco foi desenvolvido para facilitar o design e construção de soluções baseadas em modelos dedicadas à engenharia reversa de sistemas legados. O framework implementa uma abordagem global de MDRE composta por duas fases principais: **Model Discovery** (descoberta de modelos da representação bruta do sistema legado) e **Model Understanding** (compreensão e processamento dos modelos para gerar visualizações derivadas relevantes).

A motivação por trás do MoDisco é resolver problemas críticos enfrentados pelas empresas na gestão, manutenção e/ou substituição de seus sistemas de software existentes. O framework foi desenvolvido como um projeto officially inserido na **Eclipse Foundation** e é reconhecido pela OMG como fornecedor de implementações de referência de vários padrões da indústria de Arquitetura Orientada por Modernização (ADM - Architecture Driven Modernization), incluindo o Knowledge Discovery Metamodel (KDM), o Software Measurement Metamodel (SMM), e o Generic Abstract Syntax Tree Metamodel (GASTM).

O artigo apresenta a arquitetura do MoDisco, seus componentes, aplicações em cenários industriais reais, avaliação de desempenho e lições aprendidas. O MoDisco foi testado com sucesso em projetos de modernização reais, demonstrando sua utilidade prática e escalabilidade para cenários industriais.

## Contexto e Motivação

### Problema Central

A maioria das empresas, independentemente de seu tamanho e tipo de atividade, enfrenta o problema de gerenciar, manter e/ou substituir (parte de) seus sistemas de software existentes. Esses sistemas legados são frequentemente aplicações grandes que desempenham um papel crítico na informação do sistema da empresa e com um impacto não negligenciável em suas operações diárias.

### Desafios Identificados

A engenharia reversa tradicional enfrenta vários desafios críticos:

1. **Heterogeneidade técnica dos sistemas legados** - sistemas foram construídos com diferentes tecnologias ao longo dos anos
2. **Complexidade estrutural** - aplicações legadas são frequentemente grandes e complexas
3. **Escalabilidade** - as soluções devem lidar com sistemas de tamanhos variáveis
4. **Adaptabilidade/Portabilidade** - muitas soluções existentes são específicas de uma tecnologia ou cenário particular de engenharia reversa

### Necessidade de MDRE

A melhoria da compreensão dos sistemas legados (arquitetura, funcionalidades, regras impostas, dados tratados) é um ponto-chave ao lidar com sua evolução/modernização. O processo de obtenção de representações úteis em nível superior de sistemas legados é chamado de engenharia reversa (RE), mas permanece um objetivo complexo de alcançar. O Model Driven Reverse Engineering (MDRE) foi proposto para aprimorar os processos de RE mais tradicionais.

## Fundamentação Teórica / Background

### Model Driven Engineering (MDE)

MDE é um paradigma que defende que muitos benefícios podem ser obtidos movendo-se de abordagens convencionais focadas em código para abordagens mais baseadas em modelos ou dirigidas por modelos. O MDE se baseia na suposição de que **"Tudo é um modelo"**.

**Noções Centrais do MDE:**

1. **Metamodelo** - Define os possíveis tipos de elementos e a estrutura dos modelos que se conformam a ele, similar à relação entre uma gramática e programas correspondentes
2. **Modelo** - Uma representação específica de um sistema ou aspecto dele
3. **Modelo de Transformação** - Pode ser:
   - **Model-to-Model (M2M)** - exemplo: Eclipse ATL
   - **Model-to-Text (M2T)** - exemplo: Eclipse Acceleo

### Standards e Frameworks

- **OMG (Object Management Group)** - popularizou MDE através da **Model Driven Architecture (MDA)**
- **MOF (Meta-Object Facility)** - metametamodelo comum
- **UML (Unified Modeling Language)** - linguagem de modelagem de propósito geral
- **OCL (Object Constraint Language)** - linguagem para consultas e restrições
- **QVT (Query/View/Transformation)** - especificação para transformação de modelos
- **MOF2Text** - para transformações de modelo para texto
- **Eclipse Modeling Framework (EMF)** - de facto standard para MDE, fornecendo implementação de EMOF (Essential MOF) chamada Ecore

### Engenharia Reversa Orientada a Modelos

MDRE é a aplicação de MDE à Engenharia Reversa. Enquanto modelos eram inicialmente usados em engenharia avançada (para especificar sistemas antes de sua implementação), MDRE propõe construir e usar modelos a partir da implementação do sistema, beneficiando-se diretamente dessas visualizações de nível superior.

**Princípios Complementares:**
- Complementaridade natural entre engenharia avançada e engenharia reversa
- Integração homogênea de ambas usando modelos
- Possibilidade de re-engenharia contínua dos sistemas

### Architecture Driven Modernization (ADM)

A OMG lançou a **ADM Task Force** com o objetivo principal de propor um conjunto de metamodelos padrão úteis para projetos de modernização, particularmente migrações técnicas de tecnologias antigas ou obsoletas para tecnologias mais modernas.

## Metodologia

### Arquitetura Global de MDRE do MoDisco

O MoDisco segue uma estratégia de mudar muito cedo do mundo heterogêneo dos sistemas legados para o mundo mais homogêneo dos modelos, beneficiando-se imediatamente das propriedades interessantes de MDE.

**Equação Fundamental:**
```
Model Driven Reverse Engineering = Model Discovery + Model Understanding
```

### Arquitetura em Três Camadas

O framework MoDisco é estruturado em três camadas verticais complementares:

#### 1. Infrastructure Layer (Camada de Infraestrutura)

Fornece generidade e automação através de um conjunto de tijolos básicos totalmente independentes de qualquer tecnologia legada e cenário de engenharia reversa. Inclui:

- **Metamodelos genéricos** - baseados em padrões OMG/ADM
- **Transformações de modelos** - operações como model-to-model e model-to-text
- **Recursos de navegação** - capacidades extensíveis de navegação, customização e orquestração de modelos
- **Componentes principais:**
  - Discovery Manager - gerencia todos os discoverers registrados
  - Model Browser - componente poderoso para navegar por modelos complexos
  - Query Manager - capacidades de consulta em modelos
  - Facets (EMF Facet) - extensão dinâmica de metamodelos em tempo de execução
  - Workflow engine - suporta encadeamento de operações

#### 2. Technologies Layer (Camada de Tecnologias)

Constrói-se sobre a camada de Infraestrutura e oferece cobertura (parcial ou total) para algumas tecnologias legadas. Componentes incluem:

- **Metamodelos específicos de tecnologia**
- **Descobridores de modelos (Model Discoverers)**
- **Transformações relacionadas**
- **Geradores de código**

**Suporte Atual a Tecnologias:**

1. **Java** - Metamodelo completo baseado em JDT, cobrindo a árvore de sintaxe abstrata (AST) completa
2. **JEE (Java Enterprise Edition)** - Inclui suporte JSP e arquivos de configuração (web.xml, ejb-jar.xml)
3. **XML** - Suporte genérico e schema-independente
4. **Em desenvolvimento** - Suporte para C#/.NET

#### 3. Use Cases Layer (Camada de Casos de Uso)

Fornece exemplos de reuso e integração, que podem ser simples demonstradores ou componentes mais completos implementando um processo específico de engenharia reversa. Inclui:

- Fluxos de trabalho MDRE pré-definidos
- Integrações de diferentes componentes das camadas anteriores
- Exemplos de automação completa

### Fase 1: Model Discovery (Descoberta de Modelos)

A descoberta de modelos é a ação de obter automaticamente modelo(s) bruto(s) a partir do sistema legado a ser engenharia reversa.

**Características dos Modelos Iniciais:**
- Têm correspondência direta com elementos do sistema legado
- Podem ser considerados como grafos de sintaxe abstrata completos ou parciais
- Não implicam análise, interpretação ou computação mais profunda nesta fase
- Utilizam metamodelos de baixo nível de abstração que se assemelham à tecnologia-fonte

**Processo de Descoberta:**

O processo pode ser dividido em duas etapas complementares:

1. **Injection (Injeção)** - Bridging entre espaços técnicos
   - Usa parsers ou APIs para acessar o conteúdo de artefatos legados
   - Cria o modelo correspondente
   - Exemplo: usar JDT para acessar representação em memória de código Java

2. **Transformation (Transformação)** - Mapeamento sintático intra-MDRE (opcional)
   - Mapeamento adicional dentro do espaço técnico MDE
   - Produz o modelo inicial real a partir da injeção anterior
   - Pode ser uma cadeia de transformações de modelos

**Implementação Flexível:**

- **Abordagem de dois passos:** Usar AST genérico intermediário (conforme OMG ASTM) depois transformar para metamodelo específico de linguagem
- **Abordagem direta:** Visitar AST diretamente para construir modelo específico de linguagem, integrando injeção e transformação

### Fase 2: Model Understanding (Compreensão de Modelos)

A fase de compreensão de modelos é principalmente baseada em transformação: utiliza (cadeias de) transformações de modelos para executar mapeamentos semânticos que geram um conjunto de modelos derivados.

**Ações Principais:**

1. **Exploração do Sistema Legado** via seus modelos iniciais (navigação de modelos)
   - Estende capacidades de navegação pela linguagem OCL
   - Navega em múltiplos níveis de detalhe
   - Retorna diferentes conjuntos de elementos, features estruturais, anotações, etc.

2. **Identificação de Informação Necessária** via esses modelos (consulta de modelos)
   - Filtragem iterativa de informações
   - Seleção de apenas a informação estritamente necessária

3. **Computação de Visualização** usando a informação identificada como origem (computação de modelos)
   - Realiza computação das visualizações esperadas

4. **Representação em Modelos Derivados** (construção de modelos)
   - Gera modelos derivados finais
   - Podem ser para visualização (formato SVG ou DOT) ou para uso externo

**Linguagens de Transformação Suportadas:**
- **Declarativas** - QVT
- **Imperativas** - Java, Kermeta
- **Híbridas** - ATL

**Características:**
- Modelos derivados conformam-se a metamodelos de nível de abstração superior
- Podem reificar o mesmo metamodelo, versão aumentada/reduzida, ou completamente diferente
- Podem ser temporários ou finais
- Permitem reuso da fase de Discovery para múltiplos cenários de RE

### Exemplo de Cenário: Java to Metrics

Um exemplo concreto:
1. Modelo inicial = modelo Java completo descoberto
2. Transformações derivam:
   - Grafo de dependências de classes Java (baseado em chamadas de método internas)
   - Métricas de complexidade de código (número de classes por pacote, média de métodos por classe)
3. Métricas enviadas para ferramenta de relatório externa para representações gráficas

## Principais Contribuições

### 1. Framework Genérico, Extensível e Customizável para MDRE

A principal contribuição do MoDisco é fornecer uma solução completa e aberta que resolve os principais desafios da MDRE:

- **Generidade** - baseado em padrões independentes de tecnologia (metamodelos) com componentes customizáveis
- **Extensibilidade** - desacoplamento claro entre informação representada e diferentes etapas do processo
- **Cobertura completa** - visualizações complementares e inter-relacionadas em diferentes níveis de abstração
- **Reusabilidade** - suporta reuso direto de componentes e resultados
- **Automação facilitada** - chaining de transformações de modelos pré-definidas

### 2. Abordagem MDRE Metodológica e Arquitetura

O artigo apresenta uma metodologia clara dividida em duas fases (Model Discovery e Model Understanding) implementada através da arquitetura em três camadas (Infrastructure, Technologies, Use Cases). Isso permite:

- Separação clara de responsabilidades
- Tratamento homogêneo de todos os cenários potenciais de RE
- Identificação e assemblagem coerente dos principais passos e componentes comumente usados em soluções MDRE

### 3. Framework de Código Aberto Eclipse

MoDisco foi implementado como um projeto official da Eclipse Foundation com:

- **Integração em Eclipse Simultaneous Releases** - Helios (junho 2010), Indigo (junho 2011), Juno (junho 2012), Kepler (junho 2013), Luna (junho 2014)
- **Parte do Eclipse Modeling Tools bundle**
- **Licença EPL** - permite adaptações comerciais e redistribuição

### 4. Implementação de Standards OMG/ADM

MoDisco fornece implementações concretas de três metamodelos padrão OMG ADM:

- **KDM (Knowledge Discovery Metamodel)** - representa todo o sistema de software
- **SMM (Software Measurement Metamodel)** - especifica medidas/métricas
- **GASTM (Generic Abstract Syntax Tree Metamodel)** - foca na AST de baixo nível

### 5. Componentes de Infraestrutura Reutilizáveis

Componentes desenvolvidos originalmente para MoDisco foram externalizados para reuso:

- **EMF Facet Project** - extensão dinâmica de metamodelos em tempo de execução

### 6. Suporte a Múltiplas Tecnologias Legadas

Framework oferece suporte pré-definido para:

- **Java** - Metamodelo completo baseado em JDT com discoverer e gerador
- **JEE** - Suporte JSP e arquivos de configuração
- **XML** - Suporte genérico schema-independente
- Componentes extensíveis para adicionar novas tecnologias

### 7. Componentes de Classe Mundi para MDRE

Conjunto compreto de componentes:

- Discovery Manager e Workflow
- Model Browser avançado com navegação infinita
- Query Manager com suporte multi-linguagem
- Facets para extensão dinâmica
- Suporte a métricas e visualizações

### 8. Demonstração Prática de Usabilidade

Aplicação bem-sucedida em dois cenários industriais reais:

- **Caso 1: Refatoração de aplicação Java** - 1000 K SLOC, ~60 K SLOC refatoradas automaticamente
- **Caso 2: Avaliação de qualidade de código** - integrado em solução comercial Mia-Quality

### 9. Avaliação de Desempenho e Escalabilidade

Benchmarks detalhados demonstrando:

- Performance aceitável para uso industrial
- Análise de tamanho de modelos descobertos
- Pegada de memória vs. tempo de execução
- Distribuição de esforço interno no processo de descoberta

### 10. Lições Aprendidas para Projetos de Software

Identificação de fatores-chave para sucesso:

- Colaboração com parceiro industrial (Mia-Software)
- Adoção de licença de código aberto
- Integração em comunidade amplamente reconhecida (Eclipse)
- Seguimento de processos estruturados de desenvolvimento
- Dependência de framework de referência estabelecido (EMF)

## Avaliação / Resultados

### Caso de Uso 1: Refatoração de Aplicação Java

#### Contexto
- **Empresa:** Grande empresa de aluguel de carros
- **Objetivo:** Automatizar tarefas massivas de refatoração em aplicação Java legada
- **Tamanho:** Aproximadamente 1.000 K linhas de código fonte (SLOC)
- **Metas:** Melhorar desempenho (uso de memória) e legibilidade de código

#### Processo
1. **Fase de Engenharia Reversa** - obter visualização exploração (modelo) do sistema
2. **Refatoração em Nível de Modelo** - modificações automáticas via transformações de modelos
3. **Engenharia Avançada** - geração automática de código Java refatorado

#### Transformações Aplicadas (3 regras de refatoração)
1. **Substituição de tipos wrapper Java** - Substituir tipos wrapper (Integer, Double, Float, Long) por tipos primitivos (int, double, float, long) em partes identificadas
2. **Limpeza de código inútil** - Remover chamadas desnecessárias para log (framework Apache Commons Logging)
3. **Delação de abuso** - Deletar usos abusivos de classe cliente específica (ValueHolder, simulando ponteiros C++)

#### Metodologia: Horse-shoe Model Adaptado
```
Java Application Input
    ↓
Reverse Engineering (MoDisco Java metamodel & discoverer)
    ↓
Application Model
    ↓
Restructuring (Model transformations in Java - 3 refactoring rules)
    ↓
Modified Application Model
    ↓
Forward Engineering (MoDisco Java generator)
    ↓
Refactored Java Application Output
```

#### Resultados
- **Código refatorado:** Aproximadamente 60 K SLOC do total da aplicação foram tratados e automaticamente refatorados
- **Benefício de desempenho:** Ganho de desempenho efetivo e melhoria geral na legibilidade do código modificado confirmada
- **Esforço:** 1 pessoa/mês (PM) para realizar o projeto completo (desenvolvimento interno, implementação e aplicação da solução baseada em MoDisco)
- **Comparação:** 
  - Abordagem semi-manual com expressões regulares textuais: ~7 PM (1 PM para fase de estudo + 500 SLOC/dia/pessoa para processamento manual)
  - Alerta: MoDisco economizou significativamente em tempo e recursos

#### Observações Técnicas
- **Principal Problema:** Escalabilidade - linked ao uso do framework EMF sem complementares soluções de escalabilidade (como CDO na época)
- **Solução:** Parametrização específica de Model Discovery para filtrar pacotes Java não envolvidos + divisão do modelo carregado em múltiplos modelos derivados

#### Benefícios Principais
1. Metamodelo Java, injector e extractor já fornecidos gratuitamente e diretamente reutilizáveis
2. Compreensão da aplicação e escrita de regras de transformação facilitadas pelo metamodelo bem-estruturado e capacidades de navegação do Model Browser
3. Automação geral da solução facilitada pela estrutura integrada do MoDisco e suporte de workflow

### Caso de Uso 2: Avaliação de Qualidade de Código

#### Contexto
- **Solução:** Mia-Quality - sistema de software dedicado ao monitoramento de qualidade de aplicações existentes
- **Deploy:** Aplicações múltiplas, incluindo software de gerenciamento de seguros
- **Desafio:** Analisar heterogeneidade de tecnologias em sistema de entrada

#### Processo: Avaliação de Qualidade Orientada a Modelos

```
Input Application (Heterogeneous Technologies)
    ↓
MEASUREMENT Phase
├─ MoDisco model discoverers (Java, JEE, XML) + transformations
├─ External tools (Checkstyle) via import capabilities
└─ Generate measurement models

    ↓
CONSOLIDATION Phase
├─ External quality analysis tools integration
├─ Aggregate data from different tools
└─ Unique quality measurement model (SMM metamodel as pivot)

    ↓
PRESENTATION Phase
├─ Display results in specified formats
└─ Sonar integration for graphical visualization
```

#### Componentes Utilizados
- **MoDisco Model Discoverers** - Java, JEE, XML para obter modelos de aplicações
- **MoDisco SMM Metamodel** - como metamodelo pivô para integração
- **Model Transformations** - conectar ferramentas externas e agregar dados
- **Model Browser Customizado** - base para editor de modelo de qualidade
- **Sonar Tool** - exibição gráfica de resultados

#### Dados Processados
- Dados trocados entre as três fases são quase exclusivamente modelos SMM
- Tratamento automático via código Java
- Edição manual via editor dedicado baseado em Model Browser

#### Resultados
- **Cobertura:** Solução genérica fit de necessidades expressas
- **Automação:** Bem-sucedida combinação de múltiplos componentes MoDisco
- **Aplicação Prática:** Aplicada com sucesso no software inicial de gerenciamento de seguros e outros projetos
- **Feedback de Usuário:** Relatado feedback positivo sobre produtividade e flexibilidade (graças ao uso do SMM Metamodel e integração de features do Model Browser)

#### Benefícios Principais
1. SMM metamodel já fornecido gratuitamente e diretamente utilizável - reconhecido como interoperabilidade padrão OMG
2. Múltiplos model discoverers MoDisco reutilizáveis para diferentes tipos de entrada
3. Componentes gráficos do Model Browser (tree viewer, suporte customização) usados como base para editor de qualidade - redução significativa de esforço de desenvolvimento

### Avaliação de Desempenho (Benchmarks)

#### Contexto Experimental
- **Máquina:** desenvolvimento padrão
- **Configuração:** Processador Quad Core 2.40 GHz (Intel), 4 GB RAM, x86, Windows 7
- **Foco:** Java model discoverer (componente-chave para escalabilidade)
- **Implementação:** EMF padrão (note: versão alternativa com CDO também disponível, mas não avaliada)
- **Medição:** Java standard API (System.currentTimeMillis(), Runtime.getRuntime())

#### Experimento 1: Tamanho de Modelos Descobertos

**Entrada:** Plug-ins Eclipse Platform de tamanhos crescentes (LOC)

**Resultados:**

| Sistema | LOC | Elementos de Modelo | XMI Serializado |
|---------|-----|-------------------|-----------------|
| Pequeno | <800 | 3.500 | <1 MB |
| Médio | ~40.000 | 155.000+ | 42 MB |
| Grande | 325.000 | 1.450.000 | ~400 MB |

**Comportamento Observado:**
- Número de elementos modelo e tamanho serializado crescem rapidamente
- Tamanho de modelos descobertos permanece relativamente proporcional ao tamanho de sistemas entrada
- Multiplicador: 4-5 para número de elementos, 0.0010-0.0013 para tamanho XMI
- **Implicação:** Escalabilidade previsível para sistemas ainda maiores, necessitando otimizações (lazy loading, armazenamento em banco de dados como CDO)

#### Experimento 2: Tempo vs. Pegada de Memória de Descoberta

**Entrada:** Dois maiores projetos Java de Experimento 1 (mais relevantes para cenários MDRE realistas)

**Resultados:**

| Projeto | LOC | Tempo Descoberta | Memória Pico |
|---------|-----|-----------------|-------------|
| org.eclipse.jdt.core | ~120.000 | 250.000 ms (~4 min) | 350 MB |
| org.eclipse.jdt.ui | ~325.000 | 400.000 ms (~7 min) | 500+ MB |

**Observações:**
- Tempos de execução total razoáveis considerando natureza e frequência de processo de descoberta clássico
- Pegada de memória potencialmente importante (~500 MB) poderia implicar problemas escalabilidade em computadores padrão
- **Correlação Importante:** Pegada em memória é proporcionalmente ao tempo
  - Permite antecipar memória dinamicamente alocada em dado processo descoberta
  - Útil para otimização de processos descoberta longos em sistemas muito grandes

#### Experimento 3: Distribuição de Tempo Durante Processo Descoberta

**Objetivo:** Coletar informação sobre tempo necessário por subtarefa em processo descoberta Java completo

**Subtarefas Analisadas:**

1. Criação da árvore de sintaxe abstrata (AST) do programa Java
2. Visita da árvore para gerar elementos de modelo correspondentes
3. Resolução de referências entre elementos de modelo criados
4. Redefinição de alguns métodos quando necessário
5. Serialização XMI do modelo construído

**Resultados (Gráfico Fig. 19):**

| Subtarefa | Percentual de Tempo |
|-----------|------------------|
| Criação AST | Alto (significativo) |
| Visita de AST | Relativamente rápido |
| Resolução de Referências | Variável (depende detalhe) |
| Redefinição de Métodos | Pequeno |
| Serialização XMI | Alto (significativo) |

**Implicações Chave:**
- AST creation e serialização muito time-consuming
- Visita de AST (navegação + produção elementos) relativamente rápida em comparação
- Identifica duas partes principais de processo descoberta onde ganhos consideráveis possíveis
- Informa onde melhorias significativas de escalabilidade podem ser obtidas (Section 9)

### Estatísticas do Projeto MoDisco

#### Infraestrutura do Projeto

- **Website:** Dedicado no Eclipse.org
- **Documentação:** MoDisco Wiki section regularmente atualizada
- **Repositório:** Acesso direto ao código-fonte (SVN migrado para Git)
- **Comunidade:** Forum público e mailing list (modisco-dev@eclipse.org)
- **Rastreamento:** Integração completa Eclipse Bugzilla

#### Atividade e Métricas (até fevereiro 2014)

**Bugs/Issues:**
- Total em Bugzilla: 884 bugs registrados (até 18 fevereiro 2014)
- **Resolvidos:** 611 fixes (taxa de resolução ~70%)
- **Pendentes:** Processados progressivamente por prioridade
- **Tipos:** Relato de problemas, patches concretos, contribuições propostas, feature requests

**Código-Fonte:**
- **Commits:** Mais de 1.610 commits desde primeiro release oficial (Helios junho 2010)
- **Nota:** 3.263 commits apenas para Helios release inicial
- **Linhas de Código:** 719.000+ linhas em mais de 2.047.000 linhas disponíveis no repositório
- **Esforço Último Ano:** Principalmente estabilização (bug fixing, melhoria performance, enhancments menores)

**Releases Eclipse:**
- Helios (junho 2010) - primeira release oficial
- Indigo (junho 2011)
- Juno (junho 2012)
- Kepler (junho 2013)
- Luna (junho 2014 - em andamento)

**Comunidade:**
- **Forum:** 245+ discussões diferentes, 955+ posts em total
- **Downloads:** 78.000+ downloads totais de todas versões lançadas (incluindo SR1, SR2 para cada uma)
- **Crescimento:** Comunidade progressivamente aumentando em visibilidade e tamanho

## Trabalhos Relacionados Discutidos

### Categorias de Trabalhos Relacionados

A literatura sobre Engenharia Reversa pode ser categorizada em dois grupos principais:

#### 1. Soluções Específicas de Engenharia Reversa

**Migrações Técnicas Específicas:**
- COBOL procedural → COBOL orientado a objetos
- COBOL → Java
- COBOL → Java EE
- Mainframe → Java EE

**Características:** Componentes e mapeamentos dedicados, parsers/gramáticas/metamodelos proprietários
**Limitação:** Generidade e reusabilidade limitada em outros contextos

**Integração de Sistemas Legados:**
- Reverse engineering de conceitos API como modelos de alto nível
- Foco em mapeamento de definição e geração de wrappers correspondentes

**Detecção de Design Patterns:**
- Usando ontologias para detecção automatizada de design patterns
- Potencialmente adaptável ao contexto MoDisco

**Separação de Interface Gráfica:**
- Separação e reusabilidade posterior de interfaces gráficas
- Potencialmente integrável ao MoDisco via troca de modelos

**Descoberta de Modelos (Model Discovery):**
- **Columbus** - parsing C/C++, serialização em múltiplos formatos (XML, UML XMI)
- **JaMoPP** - metamodelo Java alternativo completo com Model Discovery de código-fonte
- **SpoonEMF** - fornecimento de recursos alternativos de Model Discovery Java

**Execução Dinâmica:**
- Uso de traces de execução para gerar diagramas de sequência UML2
- Visualização de visualizações dinâmicas de sistema

**Serviços Web:**
- Descrições WSDL expressadas como modelos UML para composição

**Análise de Código:**
- **ConQAT** - análise de código-fonte para:
  - Detecção de clones
  - Conformidade arquitetônica
  - Geração de dashboard

**Compreensão/Análise de Programa:**
- **GUPRO** - repositório de grafo central com visualizações (tabelas, trechos código)
- **SWAG Kit** - visualização gráfica específica de sistemas C/C++
- **CodeCrawler** - ferramenta visualização (baseada em Moose)
- **CodeCity** - visualização gráfica 3D avançada (baseado em Moose)

**Análise de Artefatos:**
- Extração de informação-chave de artefatos de software
- Suporte rastreabilidade e conformidade verificação entre artefatos

**Análise Arquitetônica:**
- Definições formais de visualizações arquitetônicas
- Algoritmos para verificação conformidade

#### 2. Plataformas/Frameworks Genéricos de Engenharia Reversa

**Linguagem Workbenches (Metamodeling Tools):**
- **MetaEdit** e **MetaEdit+**
- **GME (Generic Modeling Environment)**
- **MetaEnv**

**Características:** Facilitaram criação de metamodelos genéricos, mas mais focados em ambientes de modelagem para atividades forward engineering típicas

**Abordagens Iniciais de Integração:**
- Framework de integração usando schema interoperação comum CORUM
- Abordagem horseshoe-like anterior
- **Diferença MoDisco:** Não propõe sistematicamente conformidade com representação padrão única; oferece múltiplos metamodelos base com possibilidade plugging de outros

**Moose Platform:**
- Toolbox bem-reconhecido para construção de soluções software e data analysis
- Suite oferecendo conjunto de ferramentas built-up em torno plataforma comum
- Core fixo comum nomeado **FAMIX** dedicado representação sistemas orientados objeto

**Diferença Principal com MoDisco:**
- Moose: Confia em core único comum
- MoDisco: Ênfase em abordagem mais aberta com metamodelos tecnologia-específica (OO ou outros) para evitar perda informação em fase descoberta inicial; metamodelo genérico pode ser usado depois transformando modelos específicos

## Limitações

### Limitações Técnicas Identificadas

#### 1. Escalabilidade com EMF
- **Problema:** Framework EMF padrão ainda tem problemas escalabilidade quando lidando com modelos muito grandes
- **Manifestação:** Pegada memória significativa durante descoberta (500+ MB para sistemas grandes)
- **Fonte:** Estrutura em memória EMF carrega modelos completos
- **Soluções Exploradas/Planejadas:**
  - Integração CDO (Connected Data Objects)
  - Lazy loading de elementos em tempo manipulação
  - Paralelização de transformações modelo
  - Armazenamento em banco dados vez arquivo

#### 2. Serialização e Armazenamento
- **Problema:** Tamanho serialização XMI pode ser limitador
- **Exemplo:** 400 MB XMI para projeto 325K LOC
- **Implicação:** Pode limitar carregamento e salvamento modelos grandes
- **Soluções:** Alternativas de armazenamento diferentes (databases)

#### 3. Resolução de Referências Completa
- **Problema:** Resolução avançada referências é muito intensiva tempo
- **Atualmente:** Intencionalmente pulada em benchmarks devido complexidade
- **Impacto:** Tempo alocado a resolução referência depende muito grau detalhes necessário
- **Oportunidades:** Otimizações scenario-específicas de performance

#### 4. Dependência de Tecnologia Específica
- **Problema:** Enquanto MoDisco oferece genericity, cada nova tecnologia requer:
  - Novo metamodelo
  - Novo discoverer
  - Customizações browser
  - Queries e facets associadas
  - Transformações
  - Geradores
- **Custo:** Esforço significante para adicionar suporte nova tecnologia

#### 5. Aplicação em Pesquisa vs. Indústria
- **Desafio:** Pesquisa prototypes frequentemente caem em ciclo morte por falta:
  - UI apropriada
  - Documentação completa
  - Completude
  - Suporte
- **Requisito:** Parceria industrial necessária para industrialização

### Limitações de Cobertura

#### 1. Suporte Limitado a Tecnologias
- **Atual:** Java, JEE, XML
- **Ausências Notáveis:** C#/.NET, COBOL, outras linguagens procedurais
- **Status:** Suporte expandindo (pesquisa em C#/.NET na época dentro ARTIST project)

#### 2. Modelos Dinâmicos Menos Suportados
- **Foco:** Principalmente em engenharia avançada estática
- **Interesse:** Modelos dinâmicos vs. observação estática de código-fonte considerados

#### 3. Verificação e Conformidade Arquitetônica Limitadas
- **Nota:** MoDisco fornece representações de artefatos
- **Não Foco:** Verificação conformidade arquitetônica (podem ser complementadas por outras soluções)

### Limitações Operacionais

#### 1. Esforço para Contribuições Externes
- **Desafio:** Incorporar contribuições externas requer:
  - Todos passos process submissão
  - QA
  - Testing
  - Integration
- **Resultado:** Poucas contribuições externes realmente alcançam integração oficial (exemplos: GASTM, SMM)

#### 2. Manutenção a Longo Prazo
- **Desafio:** Envolvimento externo sustentado não é simples
- **Requerimento:** Compromisso multi-ano (manutenção, release engineering, bug fixes)

## Trabalhos Futuros

### Investigação de Escalabilidade

1. **Lazy Loading**
   - Objetivo: Minimizar pegada em memória
   - Implementação: Carregar elemento modelo apenas quando requisitado pelo usuário
   - Benefício: Permitir processamento sistemas muito grandes

2. **Paralelização de Transformações**
   - Objetivo: Reduzir tempo execução
   - Implementação: Executar regras transformação em paralelo quando possível
   - Benefício: Melhor performance em systems multi-core

3. **Otimizações Específicas de Descoberta**
   - Foco em partes time-consuming (AST creation, XMI serialization)
   - Potencial para ganhos significativos baseado em análise distribuição tempo

### Expandir Suporte a Tecnologias

1. **C#/.NET Modernization**
   - Status: Experimentos em andamento no contexto ARTIST FP7-ICT European project
   - Objetivo: Estender cobertura MoDisco

2. **Novas Linguagens**
   - Demandas recebidas: COBOL, outras procedurais
   - Desafio: Esforço de implementação significante

### Componentes Avançados de Model Understanding

1. **Visualizações de Abstração Superior**
   - Objetivo: Fornecer visualizações mais abstratas para melhorar compreensão sistema
   - Foco específico: Domain experts - visualizações relevantes ao domínio

2. **Extração Automatizada de Regras de Negócio**
   - Objetivo: Semi-automaticamente extrair regras negócio que sistema legado realmente implementa
   - Uso: Permitir organização validar se ainda alinhadas com políticas organizacionais
   - Status: Pesquisa em andamento

### Externalização de Componentes

1. **Spin-off em Projetos Independentes**
   - Exemplo de Sucesso: **EMF Facet Project**
     - Originalmente desenvolvido dentro MoDisco
     - Agora projeto dedicado standalone
     - Facilita reuso em proyectos não-RE
   - Próximos Candidatos: Componentes adicionais de infraestrutura

2. **Integração com Tools Externos**
   - Expandir integração com ferramentas externas beyond current
   - Aproveitar especialização ferramentas específicas

### Direções de Pesquisa Relacionadas

1. **Model Driven Software Evolution** (MDSE)
   - Contexto: Protocolos globais incluindo qualquer tipo modificação (estrutural, funcional, manutenção, não apenas modernização pura)
   - Rol MoDisco: Fase MDRE necessária primeiro para obter modelos requeridos

2. **Validação Industrial Contínua**
   - Objetivo: Testar extensibilidade framework aplicando-o outras tecnologias
   - Benefício: Feedback real de cenários industriais

## Referências Principais Citadas

[1] **Rekoff Jr., M.** (1985) - On reverse engineering. IEEE Transactions on Systems, Man and Cybernetics, 15, 13–17.

[2] **Chikofsky, E.J., Cross II, J.** (1990) - Reverse engineering and design recovery: a taxonomy. IEEE Software, 7, 13–17.

[3] **Canfora, G., Di Penta, M., Cerulo, L.** (2011) - Achievements and challenges in software reverse engineering. Communications of the ACM, 54, 142–151.

[9] **Kent, S.** (2002) - Model driven engineering. In Integrated Formal Methods. Lecture Notes in Computer Science, vol. 2335. Springer, 286–298.

[12] **Bézivin, J.** (2005) - On the unification power of models. Software and System Modeling (SoSyM), 4, 171–188.

[13] **Jouault, F., Allilaire, F., Bézivin, J., Kurtev, I.** (2008) - ATL: a model transformation tool. Science of Computer Programming, Special Issue on Experimental Software Toolkits (EST), 72, 31–39.

[15] **OMG** - Model Driven Architecture (MDA).

[16] **OMG** - Meta Object Facility (MOF).

[17] **OMG** - Unified Modeling Language (UML).

[18] **OMG** - Query/View/Transformation (QVT).

[20] **Eclipse Modeling Framework (EMF) Project**.

[23] **OMG** - Architecture Driven Modernization (ADM).

[25] **Girba, T.** (2010) - The Moose Book. Self Published.

[26] **van Deursen, A., Visser, E., Warmer, J.** (2007) - Model-driven software evolution. In 1st Workshop on Model-Driven Software Evolution (MoDSE 2007), Amsterdam, The Netherlands.

[38] **Ferenc, R., Beszedes, A., Tarkiainen, M., Gyimothy, T.** (2002) - Columbus – reverse engineering tool and schema for C++. In International Conference on Software Maintenance (ICSM 2002). IEEE Computer Society, 172–181.

[43] **Deissenboeck, F., Heinemann, L., Hummel, B., Juergens, E.** (2010) - Flexible architecture conformance assessment with ConQAT. In International Conference on Software Engineering (ICSE'10). IEEE/ACM, 247–250.

[46] **Lanza, M.** (2004) - CodeCrawler – polymetric views in action. In International Conference on Automated Software Engineering (ASE 2004), Linz, Austria.

[47] **Wettel, R., Lanza, M., Romain, R.** (2011) - Software systems as cities: a controlled experiment. In International Conference on Software Engineering (ICSE 2011), Honolulu, Hawaii, USA.

[52] **OMG** - Object Constraint Language (OCL).

[54] **Eclipse ATL Project** - ATL: A Model Transformation Tool.

[55] **Eclipse MoDisco Project**.

[56] **AtlanMod Team** (INRIA, EMN and LINA).

[57] **Mia-Software**.

[60] **Eclipse Public License (EPL)**.

[61] **Eclipse CDO Project** - Connected Data Objects.

[62] **Checkstyle Development Tool**.

[63] **Sonar Tool**.

[68] **ARTIST FP7-ICT European Project** - Architecture Driven Modernization.

## Sobre os Autores

### Hugo Brunelière (Autor Principal)

- **Afiliação Atual:** AtlanMod (Inria & LINA), Ecole des Mines de Nantes
- **Especialidade:** Model Driven Engineering, Reverse Engineering
- **Papel:** Coordenador principal do projeto MoDisco
- **Contato:** hugo.bruneliere@inria.fr
- **Telefone:** +33 2 51 85 82 21
- **Contribuição:** Conceito framework, abordagem MDRE, liderar desenvolvimento

### Jordi Cabot

- **Afiliação Atual:** AtlanMod (Inria & LINA), Ecole des Mines de Nantes
- **Especialidade:** Model Driven Engineering, Transformações de Modelos
- **Contato:** jordi.cabot@inria.fr
- **Contribuição:** Desenvolvimento abordagem MDE, design transformações

### Grégoire Dupé

- **Afiliação Atual:** Mia-Software
- **Localização:** 4 rue du Chateau de l'Eraudière, 44324 Nantes, França
- **Papel:** Industrialização e desenvolvimento
- **Contato:** gdupe@mia-software.com
- **Contribuição:** Implementação industrial, componentes infraestrutura

### Frédéric Madiot

- **Afiliação Atual:** Obeo
- **Localização:** 7 boulevard Ampère, Espace Performance La Fleuriaye, 44481 Carquefou, França
- **Contato:** frederic.madiot@obeo.fr
- **Contribuição:** Desenvolvimento infraestrutura Eclipse, integração comunitária

### Contribuições Especiais Reconhecidas

- **Fabien Giquel** (MoDisco committer, Mia-Software) - coleta dados casos uso, benchmarks, estatísticas
- **Nicolas Bros** (MoDisco committer, Mia-Software) - coleta dados casos uso, benchmarks, estatísticas

### Contexto Institucional

O projeto MoDisco resultou originalmente de pesquisa dentro da **MODELPLEX FP6-IST European Project** e continua sendo suportado pelo **ARTIST FP7-ICT European Project** com participação combinada de:

- **Inria** (Institut National de Recherche en Informatique et en Automatique) - liderança em pesquisa
- **LINA** (Laboratoire d'Informatique de Nantes Atlantique) - pesquisa universitária
- **Ecole des Mines de Nantes** - educação e pesquisa
- **Mia-Software** (parte SODIFRANCE Group) - industrialização e aplicações comerciais
- **Obeo** - desenvolvimento Eclipse e infraestrutura open source

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### Contribuição para a Área de Modernização de Sistemas Legados

O artigo sobre MoDisco faz contribuições fundamentais para a modernização de sistemas legados por:

1. **Fornecimento de Framework Aberto e Reutilizável**
   - Oferece componentes reutilizáveis que reduzem significativamente o tempo e custo de desenvolvimento de soluções de modernização
   - Economia de esforço demonstrada: redução de ~7 PM para ~1 PM em caso de refatoração Java
   - Componentes (metamodelos, descobridores, transformações) podem ser estendidos para novas tecnologias

2. **Automatização de Processes de RE**
   - Metodologia clara (Discovery + Understanding) permite automatizar grande parte do trabalho de análise
   - Chains de transformações permitem processos repetiveis e confiáveis
   - Reduz dependência de análise manual propensa a erros

3. **Generalidade e Extensibilidade**
   - Arquitectura em três camadas permite suporte a diferentes tecnologias legadas
   - Model-based approach facilita adaptação para novos cenários
   - SMM metamodel fornece forma padrão para expressar métricas em qualquer sistema

4. **Compreensão Facilitada de Sistemas Complexos**
   - Model Browser com navegação infinita e customização permite exploração eficiente de código antigo
   - Abstrações em múltiplos níveis permitem entendimento de arquitetura sem perder informação
   - Derivação de visualizações (grafos dependência, métricas) facilita análise

### Relevância Específica para Mainframes

O MoDisco, embora não tenha implementação específica para mainframes no artigo, tem relevância definida para motivação mainframe:

1. **Tecnologias Legadas Críticas**
   - Sistemas mainframe são exatamente o tipo de "legacy system" que o MoDisco é desenhado endereçar
   - Mainframes rodam aplicações críticas de negócio - exatamente o cenário usado como motivação
   - Tamanho e complexidade de mainframes (frequentemente centenas de milhares linhas COBOL) demandam abordagens automatizadas que MoDisco oferece

2. **Heterogeneidade Técnica**
   - Ambientes mainframe frequentemente combinam múltiplas linguagens (COBOL, Natural, PL/SQL, etc.)
   - Arquitetura MoDisco em três camadas permite suporte paralelo múltiplas tecnologias
   - Abordagem plugável de discoverers facilita construção soluções para languages mainframe

3. **Casos de Uso Diretos**
   - **Modernização Técnica** - um dos casos uso citados pelo MoDisco
   - **Refatoração** - demonstrado em sucesso com caso aplicação Java
   - **Retro-documentação** - crítica para mainframes onde documentação frequentemente desatualizada
   - **Qualidade Assurance** - importante para sistemas críticos como mainframes

4. **Métricas e Análise**
   - SMM metamodel e suporte a métricas permitem quantificação complexidade
   - Importantes para decisões modernização (vale a pena reengineering total vs. refactoring?)

### Ponte para Abordagens Modernas com IA

O artigo no MoDisco estabelece fundações críticas que podem ser combinadas com técnicas IA modernas:

1. **Representações Estruturadas para Análise com LLM**

   - **Problema:** LLMs (Large Language Models) trabalham melhor com representações estruturadas
   - **Solução MoDisco:** Converte código legado em modelos estruturados (modelos Java, KDM, etc.)
   - **Aplicação IA:** Estas representações podem ser usadas como entrada para LLMs para:
     - Geração automática de documentação
     - Refactoring suggestions
     - Identificação de pontos modernização
     - Tradução código (COBOL → Java)

2. **Automação Semi-Automatizada**

   - MoDisco já fornece automação parcial via transformações
   - LLMs podem ser integrados para providenciar as partes menos estruturadas:
     - Análise semântica de lógica de negócio
     - Nomeação inteligente de variáveis/métodos
     - Síntese de comentários documentação
     - Decisões de refactoring baseadas contexto

3. **Compreensão Semantica Aumentada**

   - **Métodos Tradicionais (MoDisco):** Análise sintática e estrutural
   - **Métodos IA:** Análise semântica de intenção e lógica
   - **Sinergia:** Combinar ambos para compreensão mais profunda
     - Estrutura (MoDisco) + Semantica (LLM) = Compreensão completa

4. **Geração de Código Melhorada**

   - MoDisco pode descobrir modelos fonte
   - Transformações tradicionais geram esboço
   - LLMs podem refinar/melhorar código gerado:
     - Adicionando tratamento erro robusto
     - Seguindo padrões contemporâneas
     - Otimizando estrutura

5. **Extração de Conhecimento de Domínio**

   - MoDisco extrai conhecimento técnico (estrutura, interfaces)
   - LLMs podem complementar extraindo conhecimento de negócio:
     - Regras de negócio implementadas
     - Processos de negócio codificados
     - Restrições e validações de domínio
   - Combinação: Visão técnica + conhecimento domínio = Modernização informada

6. **Escalabilidade Combinada**

   - MoDisco oferece escalabilidade até ~325K LOC (benchmark)
   - LLMs podem processar documentação, comentários, artefatos adicionais
   - Juntos podem cobrir sistemas ainda maiores

### Exemplos Concretos de Sinergia MoDisco + IA para Mainframes

1. **COBOL para Java com IA**
   - MoDisco: Descobrir modelo estrutura COBOL
   - LLM: Traduzir lógica negócio, sugerir patterns Java
   - Resultado: Migração mais inteligente mantendo semântica

2. **Recuperação Documentação com IA**
   - MoDisco: Descobrir modelos arquitetura e dependências
   - LLM: Gerar documentação baseada em estrutura descoberta + análise código
   - Resultado: Documentação automática de mainframes

3. **Refactoring Inteligente com IA**
   - MoDisco: Descobrir código duplicado, violações arquitetura
   - LLM: Sugerir refactorings semanticamente equivalentes
   - Resultado: Refactoring confiável mantendo comportamento

4. **Analysis Risco de Modernização com IA**
   - MoDisco: Extrair métricas complexidade, dependências críticas
   - LLM: Analisar risco baseado em padrões históricos
   - Resultado: Estratégia modernização mais informada

## Citações-Chave

> "Most companies, independently of their size and activity type, are facing the problem of managing, maintaining and/or replacing (part of) their existing software systems. These legacy systems are often large applications playing a critical role in the company's information system and with a non-negligible impact on its daily operations."

*Contextualizando a importância crítica da modernização de sistemas legados para negócios modernos.*

> "Reverse engineering is almost as old as computer science itself. Initially targeting hardware analysis, it quickly extended its scope to mainly focus on software systems. Then, following the spectacular expansion and advent of software from the end of the 1980s, RE has been usually regarded in the context of dealing with legacy systems."

*Estabelecendo a importância histórica e contínua da engenharia reversa na evolução de sistemas de software.*

> "Model Driven Reverse Engineering (MDRE) is commonly defined as the application of Model Driven Engineering (MDE) principles and techniques to the reverse engineering challenge."

*Definição fundamental do conceito central do artigo e sua abordagem inovadora.*

> "MoDisco is intended to make easier the design and building of model-based solutions dedicated to legacy systems RE. As an empirical evidence of its relevance and usability, we report on its successful application in real industrial projects and on the concrete experience we gained from that."

*Demonstrando o objetivo prático e validação industrial do framework proposto.*

> "The main principle is to quickly get initial models representing the artifacts of the legacy system without losing any of the information required for the process. These 'raw' models are sufficiently accurate to be used as a starting point of the considered MDRE scenario, but do not represent any real increase of the abstraction or detail levels."

*Explicando a filosofia central da abordagem MoDisco de preservação de informação enquanto transiciona para mundo dos modelos.*

> "Thus, we are currently exploring the possible use of optimization techniques such as the lazy loading of elements at the model manipulation time (e.g., during a transformation)."

*Identificando desafios de escalabilidade e direções futuras para resolver problemas com modelos muito grandes.*

---

**Documento preparado:** Resumo Compreensivo e Detalhado do Artigo MoDisco (2014)
**Linguagem:** Português (Brasileiro)
**Estrutura:** 16 Seções Conforme Solicitado
**Data da Análise:** Março 2026