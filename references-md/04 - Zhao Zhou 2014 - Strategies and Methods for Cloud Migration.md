# Strategies and Methods for Cloud Migration

## Metadados

| Campo | Informação |
|-------|-----------|
| **Autores** | Jun-Feng Zhao, Jian-Tao Zhou |
| **Ano** | 2014 |
| **Tipo** | Artigo de Periódico (ART) |
| **Periódico** | International Journal of Automation and Computing |
| **Volume/Número** | 11(2), April 2014 |
| **Páginas** | 143-152 |
| **DOI** | 10.1007/s11633-014-0776-7 |
| **Instituições** | College of Computer Science, Inner Mongolia University, Hohhot 010021, China |

## Palavras-chave

- Migration (Migração)
- Legacy system (Sistema legado)
- Cloud computing (Computação em nuvem)
- Infrastructure as a Service (IaaS)
- Platform as a Service (PaaS)
- Software as a Service (SaaS)
- Service-Oriented Architecture (SOA)
- Cloud migration strategies (Estratégias de migração em nuvem)
- Software modernization (Modernização de software)
- Application migration (Migração de aplicações)

## Resumo

O artigo apresenta uma revisão abrangente das estratégias e métodos para migração de sistemas legados para a nuvem. Os autores analisam conquistas de pesquisa e estado da prática em migração para nuvem, classificando os métodos de migração existentes em **cinco estratégias específicas** de acordo com os modelos de serviço em nuvem: migração para IaaS, migração para PaaS, substituição por SaaS, revisão baseada em SaaS e reengenharia para SaaS. Para cada estratégia, são considerados processos distintos, tarefas diferentes e características características. O artigo discute as semelhanças e diferenças entre as estratégias de migração propostas, revisa ferramentas de desenvolvimento relacionadas (MoDisco, Blu Age, Modelio), e identifica desafios e tópicos de pesquisa futura importantes na migração de sistemas legados para computação em nuvem. O trabalho visa fornecer uma apresentação geral da migração de sistemas legados para nuvem e identificar importantes desafios e direções de pesquisa futura para a comunidade acadêmica e profissional.

## Contexto e Motivação

A computação em nuvem oferece aos usuários uma grande quantidade de recursos virtualizados facilmente utilizáveis e acessíveis, como hardware, plataformas de desenvolvimento e serviços. Esses recursos podem ser reconfigurados dinamicamente para se ajustar a uma carga variável, permitindo otimização de recursos. O modelo de negócio em nuvem é "pay-as-you-go" (pagamento sob demanda), o que permite que as empresas reduzam despesas de capital aproveitando os serviços em nuvem.

**Motivações principais para migração:**
1. Aproveitar os benefícios da computação em nuvem (ausência de investimento inicial, menor custo operacional, alta escalabilidade)
2. Proteger investimentos existentes em sistemas legados que contêm dados e funcionalidades valiosas
3. Modernizar sistemas legados desatualizados que permanecem em uso apesar da existência de tecnologias mais modernas
4. Permitir que organizações continuem aproveitando ativos de software existentes enquanto aproveitam as características da nuvem

Os sistemas legados são frequentemente computadores obsoletos que permanecem em uso porque as organizações investiram considerable tempo e dinheiro neles ou porque conter dados valiosos. A combinação de pesquisa acadêmica ativa e aplicações industriais generalizadas demonstra a importância crescente deste tópico.

## Fundamentação Teórica / Background

### Modelos de Serviço em Nuvem

De acordo com as características de recursos virtualizados, emergiram três modelos principais de serviço em nuvem:

1. **Infrastructure as a Service (IaaS)**: Uma forma de hospedagem que inclui acesso à rede, serviços de roteamento e armazenamento. O provedor geralmente fornece hardware e serviços administrativos para armazenar aplicações e uma plataforma para executá-las. Uma máquina virtual é construída para cada aplicação, carregada com todo o software necessário, depois enviada ao ambiente de hospedagem do fornecedor de IaaS e implantada para execução.

2. **Platform as a Service (PaaS)**: Uma plataforma de desenvolvimento e implantação de aplicações entregue como serviço aos desenvolvedores pela web. Fornece hardware mais uma certa quantidade de software de aplicação, como bancos de dados, middleware e ferramentas de desenvolvimento.

3. **Software as a Service (SaaS)**: Um modelo de entrega de software em que o software e dados associados são hospedados centralmente na nuvem. SaaS é normalmente acessado pelos usuários através de um cliente fino via navegador web.

### Conceitos-chave

**Migration (Migração)**: O processo de mudança de um sistema de software de um ambiente operacional para outro que, na maioria dos casos, é considerado melhor.

**Legacy System (Sistema Legado)**: Um sistema de computador desatualizado que permanece em uso mesmo depois que tecnologias mais modernas emergiram, porque a organização investiu considerável tempo e dinheiro nele ou porque o sistema contém dados valiosos.

### Pesquisas Anteriores

Pesquisas anteriores no campo abrangem:
- Ferramentas de suporte à decisão para migração em nuvem em empresas (considerando benefícios, riscos, custos e fatores organizacionais e socioteconológicos)
- Métodos de migração, focando em como migrar eficientemente sistemas legados para nuvem
- Ferramentas de desenvolvimento para suportar migração de sistemas legados para nuvem

## Metodologia

Este é um artigo de **revisão sistemática e análise comparativa** de métodos e estratégias de migração para nuvem. A metodologia inclui:

### Abordagem de Pesquisa

1. **Revisão Bibliográfica**: Revisão abrangente de conquistas de pesquisa e estado da prática em migração para nuvem, cobrindo publicações acadêmicas, documentos técnicos de fornecedores de nuvem (Amazon, Microsoft, Cisco) e aplicações industriais.

2. **Análise Comparativa**: Análise comparativa de métodos existentes de migração, identificando similitudes e diferenças através de mapeamento estruturado de métodos propostos em literatura para estratégias identificadas.

3. **Taxonomia de Estratégias**: Classificação dos métodos de migração em cinco estratégias específicas de acordo com modelos de serviço em nuvem (IaaS, PaaS e SaaS com sub-estratégias).

4. **Mapeamento de Pesquisa**: Mapeamento explícito de métodos existentes (referenciados em literatura) para as cinco estratégias propostas, usando tabelas comparativas (Table 1 e Table 4).

5. **Levantamento de Ferramentas**: Revisão de ferramentas de desenvolvimento relacionadas que suportam migração de sistemas legados (MoDisco, Blu Age, Modelio).

6. **Identificação de Desafios**: Análise estruturada de desafios e tópicos de pesquisa futura em migração para nuvem.

### Estrutura do Artigo

- Seção 2: Revisão de estratégias de migração existentes e proposição de classificação
- Seção 3: Investigação de métodos de migração para IaaS e PaaS
- Seção 4: Investigação de trabalhos sobre migração para SaaS e comparação de estratégias
- Seção 5: Revisão de ferramentas de desenvolvimento
- Seção 6: Discussão de desafios e tópicos de pesquisa futura
- Seção 7: Conclusão

## Principais Contribuições

### 1. Taxonomia de Estratégias de Migração para Nuvem

A principal contribuição é a proposição de uma **classificação abrangente em cinco estratégias específicas** de migração para nuvem:

#### 1.1 Migração para IaaS
- **Descrição**: Implementa migração apenas portando o sistema legado para nuvem usando IaaS
- **Esforço de Migração**: Pouco
- **Complexidade**: Fácil
- **Modificação de Aplicação**: Não necessário ser compatível com PaaS
- **Vantagens**: Flexibilidade de preço, liberdade de gerenciamento de recursos para hardware
- **Características**:
  - Usuários têm privilégios completos na máquina virtual (VM) alocada
  - Melhor escolha quando não há tempo para reengenharia de aplicações
  - Implementação relativamente fácil com bom custo-benefício
  - Não aproveita completamente a plataforma em nuvem

**Pré-requisitos e Considerações**:
- Requisitos dinâmicos de recursos
- Restrição à localização de armazenamento de dados
- Requisitos de dispositivos de hardware especiais
- Volume de fluxo de dados

**Pesquisa Associada**: Zhou (2011) propôs framework de gerenciamento de migração com automação de instalação e validação de configuração para EC2

#### 1.2 Migração para PaaS
- **Descrição**: Sistema legado é refatorado de acordo com a plataforma de PaaS
- **Esforço de Migração**: Moderado
- **Complexidade**: Moderada
- **Modificação de Aplicação**: Adaptar para ser compatível com PaaS é necessário
- **Vantagens**: Mecanismo de preço flexível, manutenção conveniente, reuso de componentes, escalabilidade
- **Características**:
  - Não é obrigatório para gerenciamento de recursos, mas é necessário fazer o sistema legado compatível com requisitos do provedor de PaaS
  - PaaS fornece um stack de TI em nuvem completo para desenvolvimento e entrega de software
  - Produz numerosas restrições em todas as camadas tecnológicas da stack de aplicação

**Restrições Técnicas de Compatibilidade**:
1. Linguagem de programação
2. Banco de dados
3. Middleware
4. Biblioteca de terceiros
5. Restrições da PaaS selecionada

**Exemplo Prático**: Tran et al. (2011) compararam empiricamente:
- Migração de PetShop.Net para Windows Azure
- Migração de Java Pet Store para Amazon EC2
- Identificaram diferenças entre migração para PaaS vs IaaS

#### 1.3 Migração para SaaS - Três Sub-estratégias

#### 1.3.1 Substituição por SaaS
- **Descrição**: Sistemas legados são completamente substituídos por software comercial entregue como serviço em nuvem
- **Esforço de Migração**: Pouco
- **Complexidade**: Fácil
- **Modificação de Aplicação**: Não necessário
- **Vantagens**: Mecanismo de preço flexível, manutenção conveniente
- **Características**:
  - Reduz bastante o esforço de migração
  - Reengenharia desnecessária
  - Requer apenas exportação de dados locais para banco de dados em nuvem
  - Melhor escolha para provedores independentes de software (ISVs)

#### 1.3.2 Revisão Baseada em SaaS
- **Descrição**: Algumas funcionalidades de sistemas legados são substituídas por serviço em nuvem
- **Esforço de Migração**: Moderado
- **Complexidade**: Moderada
- **Modificação de Aplicação**: Adaptação necessária
- **Vantagens**: Mecanismo de preço flexível, manutenção conveniente, reuso
- **Características**:
  - Integração de lógica de negócio para integrar serviços em nuvem e não-em-nuvem
  - Requer consideração de integração de serviços e dados
  - Necessita composição de serviços

#### 1.3.3 Reengenharia para SaaS
- **Descrição**: Sistemas legados são reengenheirados para serviço em nuvem
- **Esforço de Migração**: Muito
- **Complexidade**: Difícil
- **Modificação de Aplicação**: Reengenharia e redesenho de estrutura, engenharia reversa, geração de serviço
- **Vantagens**: Mecanismo de preço flexível, manutenção conveniente, reuso, escalabilidade
- **Características**:
  - Trabalho muito desafiador, pode requerer engenharia reversa, redesenho de estrutura, geração de serviço
  - Aproveita completamente as virtudes da nuvem
  - Requer migração para SOA como pré-requisito geral
  - Permite que o sistema-alvo aproveite completamente as características essenciais da nuvem

**Relação SOA-Cloud**: 
- SOA decompõe a arquitetura inteira em componentes de grão grosseiro fornecendo serviços de negócio
- Cloud permite implantação de arquitetura em escala
- SOA e Cloud são tecnologias complementares e habilitadoras uma da outra
- SOA fornece diretrizes para tornar a arquitetura de software escalável
- Cloud habilita a implantação de arquitetura em escala
- A convergência de computação em nuvem e SOA suporta o desenvolvimento de SaaS

### 2. Mapeamento de Métodos Existentes para Estratégias Propostas

**Table 1 - Mapeamento de métodos existentes para estratégias propostas:**

| Referência | Migrate to IaaS | Migrate to PaaS | Replace by SaaS | Revise based on SaaS | Reengineer to SaaS |
|-----------|-----------------|-----------------|-----------------|----------------------|-------------------|
| Binz et al. (2011) | type I, type III | type II, type III | − | type III | − |
| Andrikopoulos et al. (2013) | type III | type I, type II | − | type I, type IV | type IV |
| Gartner | rehost, revise | refactor, revise, rebuild | replace | − | − |
| Cisco | to IaaS | to PaaS | to SaaS | − | − |
| Solentive | to IaaS | to PaaS | to SaaS | − | − |

Este mapeamento demonstra que as cinco estratégias propostas cobrem todos os casos de migração e permitem melhor compreensão e comparação explícita dos métodos de migração.

### 3. Revisão Detalhada de Migration to IaaS

**Pesquisa Focada em:**
- Métodos de migração
- Decisões de migração

**Table 2 - Foco de pesquisa existente em migração para IaaS:**

| Referência | Método de Migração | Decisão de Migração |
|-----------|-------------------|-------------------|
| Cisco (2010) | + | − |
| Amazon (2010) | + | − |
| Zhang et al. (2011) | + | − |
| Infraestrutura como Serviço | − | + |
| Khajeh-Hosseini et al. (2010) | − | + |
| Kothari & Arumugam | + | + |
| Sattaluri | − | + |
| Yunus | − | + |
| Vu & Asal (2012) | + | − |

**Pesquisadores e suas Contribuições:**
- Kothari & Arumugam: Introduziram diretrizes para avaliar a viabilidade de migração de aplicações
- Sattaluri: Discutiu aspectos diferentes que precisam ser considerados durante migração de aplicações para IaaS
- Yunus: Apresentou custos e riscos de migração de aplicações para IaaS
- Mossburg: Listou quatro pontos importantes que levam a migração em nuvem bem-sucedida

**Caso de Estudo Importante:** Khajeh-Hosseini et al. (2010) investigaram migração de sistema de TI de um data center interno da empresa para EC2, discutindo implicações organizacionais:
- Benefícios da nuvem
- Riscos significativos: deterioração da satisfação do cliente, qualidade de serviço diminuída, aumento de dependência de terceiros externos, falta de recursos de suporte

### 4. Revisão Detalhada de Migration to PaaS

**Guias Fornecidos por:**
- Microsoft
- Cisco 
- Solentive

**Limitação**: Estas diretrizes são restritas aos PaaS fornecidos pelos desses vendedores, não são aplicáveis a casos gerais.

**Passos de Verificação Geral (Vu & Asal, 2012; referência [36]):**
1. Linguagem de programação
2. Banco de dados
3. Restrições e limitações da PaaS selecionada
4. Requisitos relacionados a hardware, software e dados de entrada

**Soluções Gerais**: Foram discutidas soluções gerais para resolver problemas de incompatibilidade em migração de banco de dados.

**Pesquisa Empirical em Plataformas Específicas**:
- **PetShop.Net → Windows Azure**: Demonstrou processo de migração para PaaS da Microsoft
- **Java Pet Store → Amazon EC2**: Demonstrou processo de migração para IaaS da Amazon
- **Comparação**: Identificou diferenças entre migração para PaaS vs IaaS

### 5. Migração para SOA (Service-Oriented Architecture)

SOA é um conjunto de princípios e metodologias para projetar e desenvolver software na forma de serviços interoperáveis. Esses serviços são funcionalidades de negócio bem-definidas e construídas como componentes de software que podem ser reutilizados para diferentes fins.

**Três Perspectivas de Métodos de Migração:**

#### 5.1 Perspectiva 1: Planejamento da Migração
- **Metodologia**: Service Migration And Reuse Technique (SMART)
- **Desenvolvido por**: Carnegie Mellon Software Engineering Institute
- **Objetivo**: Ajudar organizações a tomar decisões iniciais sobre a viabilidade de reutilizar componentes legados como serviços em ambiente SOA
- **Características**: Considera interações específicas requeridas pelo ambiente SOA alvo e alterações necessárias nos componentes legados

**Outras Contribuições:**
- Reference [47]: Visão geral de decisões de reengenharia de aplicação em SOA, identificando questões-chave e propondo modelo de decisão

#### 5.2 Perspectiva 2: Implementação da Migração
**Técnicas para adaptar segmento de código legado para web services**

- **Architecture-Based Service-Oriented Approach** (Zhang et al., 2011):
  - Modernização de sistema legado em ambiente de computação baseado em serviço
  - Ênfase em identificação e empacotamento de serviços
  - Cinco passos de modernização:
    1. Avaliação de sistema legado
    2. Recuperação de arquitetura
    3. Identificação de serviço
    4. Empacotamento de serviço
    5. Publicação de serviço

- **Model-Driven Approach** (Oldevik et al., 2011):
  - Migração de sistemas legados para arquitectura orientada a serviços
  - Estratégia de migração implementada por envolvimento (wrapping) de componentes legados existentes
  - Usa Unified Modeling Language (UML) para especificar modelos de migração
  - Alimenta geradores de código orientados por modelo para gerar serviços implantáveis
  - Testado em sistema de "oil drift prediction" com sucesso na modelagem e geração de serviços e wrappers

#### 5.3 Perspectiva 3: Cumprimento de Processo de Migração Completo

**Service-Oriented Software Reengineering (SoSR) Methodology** (Reference [50]):
- Aplicada para reenginetar sistem legado em sistema orientado a serviço
- Formada por conjunto de práticas recomendadas que é:
  - Centrada em arquitetura
  - Orientada a serviços
  - Específica para papéis
  - Orientada por modelo (model-driven)

**Model-Based Approach** (Winter & Ziemann, 2007):
- Migração de sistemas legados para arquiteturas orientadas a serviços
- Relaciona modelo corporativo intencional ao sistema de software legado
- Onde modelos apropriados representam artefatos de software em todos os níveis de abstração
- Atividades no processo de migração (engenharia reversa, modelagem corporativa, engenharia direta, migração legada) dependem de modelos que servem como base para extração de abstrações ou transformações

### 6. Estrutura Conceitual para Migração SOA: SOA-MF

**Autores**: Maryam Razavian e Patricia Lago

**Propósito**: Fornecer ilustração holística do processo de migração SOA, junto com elementos conceituais distintos do processo

**Questão Abordada**: "O que implica a migração de sistemas legados para SOA?"

**Modelo de Ferradura (Horseshoe Model)**:

1. **Recuperação (Recovery)**: 
   - Recuperar abstrações perdidas
   - Elicitar fragmentos legados adequados para migração para SOA

2. **Transformação (Alter and Reshape)**:
   - Alterar e reformular abstrações legadas
   - Reformular em abstrações baseadas em serviços

3. **Renovação (Renovation)**:
   - Renovar sistema alvo baseado em abstrações transformadas
   - Integrar novos requisitos

**Níveis de Abstração**: 
Pode ser realizado em diferentes níveis de abstração, desde "nível de código" até "nível corporativo"

**Table 3 - Mapeamento de abordagens de migração existentes para tiers de abstração de SOA-MF:**

| Referência | Code | Basic Design | Composite Design | Concept |
|-----------|------|--------------|------------------|---------|
| Nezhad et al. (2006) | − | − | − | + |
| Brogi et al. (2008) | − | + | + | − |
| (Reference [44]) | − | − | + | − |
| Lewis et al. (2008) SMART | − | − | − | + |
| Zhang et al. (2005) | − | + | + | − |
| Oldevik et al. (2011) | − | + | + | − |
| Reference [50] SoSR | − | + | + | + |
| Winter & Ziemann (2007) | − | + | + | + |

### 7. Migração para SaaS

#### 7.1 Insights de Pesquisa e Desenvolvimento

**Babar & Chauhan (2011)** - Projeto de modernização de Hackystat (framework de software open source):

**Três Passos de Processo de Migração:**

1. **Identificação de Requisitos-Chave**:
   - Identificar primeiro os requisitos-chave que podem ser migrados para nuvem
   - Focar em requisitos que se beneficiam da flexibilidade e escalabilidade da computação em nuvem

2. **Análise de Requisitos em Contexto de Arquitetura Existente**:
   - Analisar requisitos identificados no contexto da arquitetura existente
   - Ganhar boa compreensão dos tipos de mudança arquitetural necessários

3. **Modificação de Arquitetura**:
   - Modificar arquitetura de acordo com mudanças ou alterações de arquitetura identificadas

**Características**: Este trabalho focou em migração de sistema baseado em serviços para plataforma de computação em nuvem, não envolvendo engenharia reversa.

#### 7.2 Metodologia Genérica para Migração para Nuvem

**Zhang et al. (2011)** - Sete Passos (reference [19]):

1. **Representação da aplicação legada**
2. **Redesenho do modelo de arquitetura com serviços identificados**
3. **Transformação de arquitetura orientada por modelo (MDA)**
4. **Geração de web service**
5. **Invocação de funcionalidades legadas**
6. **Seleção de plataforma de computação em nuvem adequada**
7. **Provisão de serviço web em nuvem aos usuários finais**

**Benefícios**: Esta metodologia de sete passos guia desenvolvedores passo a passo e melhora produtividade e efetividade de migração.

#### 7.3 Abordagens Baseadas em Modelo para Migração para SaaS

**CloudMIG** (Frey & Hasselbring, 2010):
- Abordagem baseada em modelo para migrar sistema de software legado para aplicação em nuvem escalável e eficiente de recursos
- Foca na perspectiva do provedor SaaS
- Facilita migração de sistema de software corporativo em direção a ambiente em nuvem genérico baseado em IaaS e PaaS
- Pode gerar partes consideráveis de arquitetura alvo eficiente de recursos usando heurísticas baseadas em regras
- Ajuda provedores SaaS a migrar semi-automaticamente software existente para plataforma de computação em nuvem

**MOMISC Framework** (Li, 2010; reference [21]):
- Oferece conjunto de soluções e ferramentas para suportar migração de sistemas existentes para nuvem
- Foco em derivação de estrutura legada, redesenho de estrutura de sistema e implantação de sistema redesenhado
- Validado com migração de aplicação de reserva de hotel para EC2

#### 7.4 REMICS - Projeto Europeu de Pesquisa Avançada

**Projeto**: Reuse and Migration of Legacy Applications to Interoperable Cloud Services (REMICS)
- **Patrocinador**: European Commission
- **Período**: Iniciado em 2010, duração de três anos
- **Escopo**: Pesquisa mais avançada em migração de sistema legado para service cloud

**Componentes da Metodologia REMICS:**

1. **Atividade de Recuperação (Recover)**:
   - Extrai arquitetura da aplicação legada
   - Implementada por descoberta de conhecimento e engenharia reversa
   - Beneficia de tecnologias de engenharia orientada por modelo para geração de novo sistema

2. **Atividade de Migração (Migrate)**:
   - Reforma arquitetura de origem em arquitetura alvo para plataforma de serviço em nuvem
   - Aplica padrões de SOA e computação em nuvem
   - Componentes legados podem ser substituídos ou envolvidos (wrapped)
   - Arquitetura pode ser redesenhada por composição de serviços

3. **Implementação de Serviço em Nuvem**:
   - Alcançada por MDA (Model-Driven Architecture)

**Trabalho Futuro Identificado:**
- Descoberta de conhecimento envolvendo recuperação de negócio e regras, necessária para identificar serviços e projetar novos processos de negócio
- Engenharia reversa de código legado
- Integração de metodologia abrangente com padrões e transformações de design dedicadas, especialmente para migração para nuvem
- Integração de ferramentas e métodos de migração com métodos de desenvolvimento baseado em modelo
- PIM para SOA e computação em nuvem que pode adaptar muitas plataformas diferentes em nuvem e tecnologias divergentes
- Desenvolvimento de métodos, linguagens, transformações e ferramentas

**Resultado Final**: REMICS propõe progresso significativo na migração de sistemas legados para service clouds, melhorando significativamente o conceito baseline de ADM (Architecture-Driven Modernization).

### 8. Comparação Abrangente Entre Estratégias de Migração

**Table 4 - Comparação entre estratégias de migração:**

| Aspecto | Migrate to IaaS | Migrate to PaaS | Replace by SaaS | Revise based on SaaS | Reengineer to SaaS |
|--------|----------------|----------------|-----------------|--------------------|-------------------|
| **Esforço de Migração** | Pouco | Moderado | Pouco | Moderado | Muito |
| **Complexidade de Migração** | Fácil | Moderada | Fácil | Moderada | Difícil |
| **Modificação de Aplicação** | Não necessário ser compatível com PaaS | Necessário ser compatível com PaaS | Sem necessidade | Adaptação necessária | Engenharia reversa, Redesenho de estrutura, Geração de serviço |
| **Efeito na Poupança de Despesas de Capital** | Preço flexível Liberdade de gerenciamento de recursos para hardware | Preço flexível Mecanismo conveniente de manutenção | Preço flexível Mecanismo conveniente de manutenção, Manutenção sem necessidade de recursos de hardware | Preço flexível Mecanismo conveniente de manutenção, Reuso | Preço flexível Mecanismo conveniente de manutenção, Reuso, Escalabilidade |

**Critério de Seleção de Estratégia:**
- A estratégia ideal para migração especial para nuvem depende das necessidades individuais de cada organização e da condição do sistema legado
- Com estratégia PaaS: Organizações precisam determinar extensão de modificações requeridas para aplicação ser compatível com plataforma em nuvem
- Se modificações extensivas são necessárias para PaaS: Estratégia IaaS pode ser escolha melhor
- Como mecanismo efetivo de entrega de software: SaaS poderia ser escolha ideal para fornecedores independentes de software
- Desafio para reengenharia para SaaS é óbvio

## Avaliação / Resultados

### 1. Mapeamento e Análise de Métodos Existentes

O artigo realiza análise comparativa de métodos existentes em literatura, através de mapeamento explícito em tabelas (Tables 1 e 3), demonstrando que:

- As cinco estratégias propostas cobrem todos os casos de migração conhecidos
- Diferentes perspectivas em literatura podem ser consolidadas em estrutura consistente
- Métodos existentes podem ser melhor compreendidos e comparados

**Resultado de Mapeamento (Table 1)**: Métodos de Binz, Andrikopoulos, Gartner, Cisco e Solentive foram mapeados com sucesso nas cinco estratégias propostas.

### 2. Análise de Pesquisa Focada em IaaS

**Resultado**: A pesquisa em IaaS foi classificada em dois aspectos principais:

1. **Método de Migração**: Foco em como executar a migração (→ Cisco, Amazon, Zhang et al., Vu & Asal)
2. **Decisão de Migração**: Foco em como tomar decisões de migração (→ Khajeh-Hosseini, Sattaluri, Yunus)

**Exemplo de Estudo de Caso Significativo** (Khajeh-Hosseini, Greenwood, Sommerville, 2010):
- Migração de sistema de TI de data center interno para EC2 (Amazon)
- Identificou benefícios e riscos significativos
- Mostrou importância de considerar implicações organizacionais gerais nas mudanças trazidas pela migração

### 3. Validação Empírica de Migração para PaaS

**Comparação Empírica** (Tran et al., 2011):
- **PetShop.Net → Windows Azure**: Demonstrou processo bem-sucedido em plataforma PaaS
- **Java Pet Store → Amazon EC2**: Demonstrou processo bem-sucedido em plataforma IaaS
- **Resultado**: Diferenças identificadas entre requisitos de migração para PaaS vs IaaS foram documentadas

### 4. Validação de Frameworks e Metodologias

Vários frameworks foram validados através de casos de estudo:

1. **Migration Management Framework** (Zhang, 2011):
   - Validado com migração de Hadoop e RUBiS para EC2
   - Identificou como erros principais na migração: erros de instalação e erros de configuração

2. **MDA-based Generic Methodology** (Zhang et al., 2011):
   - Seguido em 7 passos
   - Demonstrou melhoria em produtividade e efetividade de migração

3. **Hackystat Modernization Project** (Babar & Chauhan, 2011):
   - Forneceu insights práticos sobre modernização de sistema baseado em serviços para nuvem

4. **MOMISC Framework** (Li, 2010):
   - Validado com migração bem-sucedida de aplicação de reserva de hotel para EC2

### 5. Análise de Distribuição de Pesquisa

**Figure 1 - Distribuição de pesquisa relacionada**:

O artigo apresenta figura (não reproduzível aqui em texto) que mostra:
- **Eixo X**: Estratégias de migração (Migration to IaaS, Migration to PaaS, Replace by SaaS, Revise based on SaaS, Reengineer to SaaS)
- **Eixo Y**: Pesquisa relacionada correspondente a estratégias específicas
- **Elementos Sólidos**: Campos de pesquisa existentes
- **Elementos Vazados/Vazios**: Campos de pesquisa não resolvidos

Este diagrama demonstra visualmente:
- Concentração de pesquisa em áreas específicas
- Lacunas de pesquisa que precisam ser abordadas
- Distribuição desigual de esforços de pesquisa entre estratégias

## Trabalhos Relacionados Discutidos

### 1. Pesquisa em Suporte à Decisão de Migração

- Khajeh-Hosseini et al. (2011): Ferramentas de suporte à decisão para migração em nuvem
- Khajeh-Hosseini et al. (2012): The Cloud Adoption Toolkit
- Ward et al. (2010): Workload migration into clouds: challenges, experiences, opportunities
- Menzel & Ranjan (2012): CloudGenius - suporte à decisão para migração de servidor web

### 2. Pesquisa em Métodos e Frameworks de Migração

**Estratégias de Migração em Geral:**
- Binz et al. (2011): CMotion Framework - migração de aplicações para e entre nuvens
- Andrikopoulos et al. (2013): Como adaptar aplicações para ambiente em nuvem

**Migração para IaaS:**
- Amazon (2010): Guia oficial de migração para AWS
- Cisco (2010): Planning for cloud migration
- Mossburg: Quatro pontos importantes para migração bem-sucedida
- Kothari & Arumugam (2010): Diretrizes de avaliação de viabilidade
- Sattaluri (2011): Aspectos de migração para IaaS
- Yunus (2010): Custos e riscos de migração para IaaS
- Vu & Asal (2012): Methodology and practicability for legacy application cloud migration

**Migração para PaaS:**
- Microsoft (2013, 2010): Guias de migração para Windows Azure
- Tran et al. (2011): Application migration to cloud - taxonomy of critical factors

**Migração para SOA:**
- Carnegie Mellon SEI: SMART (Service Migration And Reuse Technique)
- Reference [47]: Reengineering decisions in SOA
- Zhang et al. (2005): Service identification and packaging in SOA
- Oldevik et al. (2011): Model-driven migration to SOA
- Chung et al. (2007): Service-Oriented Software Reengineering (SoSR)
- Winter & Ziemann (2007): Model-based migration to SOA
- Razavian & Lago (2010): SOA-MF (Conceptual Framework for SOA Migration)

**Migração para SaaS:**
- Frey & Hasselbring (2010): CloudMIG approach
- Li (2010): MOMISC Framework
- REMICS Project: Reuse and Migration of Legacy Applications to Interoperable Cloud Services

### 3. Pesquisa em Integração de Serviços e Composição

- Nezhad et al. (2006): Web services interoperability specifications
- Halevy et al. (2006): Data integration - the teenage years
- Dustdar & Schreiner (2005): Survey on web services composition
- Brogi et al. (2008): Semantics-based composition-oriented discovery of web services

### 4. Pesquisa em Reverse Engineering e Modernização

- Bruneliere et al. (2010): MoDisco - generic framework for model-driven reverse engineering
- Canfora et al. (2011): Achievements and challenges in software reverse engineering

### 5. Pesquisa em Arquitetura e Design Patterns

- Vaquero et al. (2008): A break in the clouds: Towards a cloud definition
- Geelan (2008): Twenty Experts Define Cloud Computing
- Armbrust et al. (2009): Above the Clouds: A Berkeley View of Cloud Computing
- Buyya et al. (2008): Market-oriented cloud computing
- Low et al. (2011): Understanding determinants of cloud computing adoption
- Bhardwaj et al. (2010): Cloud computing - IaaS study
- Watson et al. (2008): Cloud computing for e-science

## Limitações

### 1. Foco em Pesquisa Acadêmica

O artigo principalmente analisa pesquisa acadêmica publicada e documentos técnicos. As aplicações industriais reais podem divergir dos métodos propostos em literatura.

### 2. Ferramentas de Desenvolvimento

Embora o artigo revise ferramentas como MoDisco, Blu Age e Modelio, a maioria destas ferramentas ainda estava em desenvolvimento durante o período do artigo (2012-2013), com características limitadas.

### 3. Propriedade Específica do Fornecedor

Muitos microsserviços e soluções são específicas de fornecedor (Amazon, Microsoft Azure, Cisco), limitando a generalização de resultados.

### 4. Falta de Metodologia Holística Consolidada

Conforme reconhecido pelos autores, não existia metodologia holística consolidada que unificasse todos os aspectos de migração para nuvem no momento do artigo.

### 5. Pesquisa Limitada em Certos Domínios

Conforme demonstrado por Figure 1, certas áreas tinham pesquisa limitada:
- Design patterns para cloud computing (novidade do domínio)
- Escalabilidade em IaaS
- Uso de características essenciais da nuvem em PaaS
- Estratégias de teste para verificação de sistema pós-migração

### 6. Ênfase Limitada em Características Essenciais da Nuvem

Embora identificado como desafio, o artigo nota que pesquisa existente não deu atenção suficiente a exploração de características essenciais da nuvem, como MapReduce para processamento paralelo de grandes volumes de dados.

## Trabalhos Futuros

### 1. Metodologia Holística

**Necessidade**: Uma metodologia holística de migração de sistemas legados para nuvem é necessária.

**Componentes Necesários:**
1. Divisão de migração de sistemas legados em tipos razoáveis
2. Classificação de provedores de nuvem e sistemas legados
3. Para cada tipo específico de sistema legado:
   - Seleção de provedores de nuvem
   - Seleção de tipo de migração
   - Adaptações requeridas para migração
   - Divulgação de vantagens e riscos acompanhantes
4. Seleção de estratégia de migração baseada em informações anteriores
5. Proposição de processos de adaptação de acordo com migração dada

**Objetivo**: Com orientação dessa metodologia holística, organizações podem migrar eficientemente sistemas legados para nuvem, ao invés de hesitar sobre o que fazer e como fazer.

### 2. Escalabilidade em IaaS

**Desafio**: Para migração para IaaS, se quantidade de recursos requeridos é estável, é desnecessário adaptar aplicação. Para algumas aplicações, requisitos de recursos podem variar significativamente, requerendo novo componente de gerenciamento de recursos.

**Trabalho Necessário**:
- Implementação de componente de gerenciamento de recursos que permite aquisição e liberação automática de recursos sob demanda
- Soluções para otimizar eficientemente consumo de recursos na nuvem
- Discussão sobre como realizar gerenciamento de recursos está ausente presentemente

### 3. Uso de Características Essenciais da Nuvem

**Desafio**: Para migração para PaaS, além de adaptação a linguagens de programação, bancos de dados e componentes de terceiros, organizações precisam considerar redesenho de alguns processos de negócio para explorar características essenciais da nuvem.

**Exemplos de Características**:
- **MapReduce**: Modelo de programação simples data-parallel projetado para escalabilidade e tolerância a falhas
- Pode paralelizar automaticamente e executar programa em grande cluster de máquinas commodity
- Necessário redesenhar processos de negócio relacionados quando sistema legado envolve processamento de grandes volumes de dados

**Trabalho Necessário**: Pesquisa existente não deu atenção suficiente a aproveitamento completo de características essenciais da nuvem.

### 4. Refatoração de Arquitetura

**Desafio**: Para reengenharia de sistema legado para SaaS, arquitetura de aplicações legadas existentes precisa ser refatorada usando design patterns para SOA e computação em nuvem.

**Contexto**:
- SOA e computação em nuvem são tecnologias complementares
- SOA habilita escalabilidade melhor de arquitetura de software e reuso de componentes de aplicação
- Computação em nuvem aborda arquitetura de implantação que escala facilmente
- SOA recebeu atenção considerável e está em estado estabelecido
- Há pouca pesquisa em cloud design patterns devido à novidade do domínio

### 5. Ambiente Integrado de Desenvolvimento (IDE)

**Necessidade**: Para migração para SaaS, refere-se a reengenharia integral. Ferramentas bom são pré-requisito para execução bem-sucedida de trabalho.

**Objetivo**: Ambiente integrado de desenvolvimento pode promover eficiência de migração.

**Componentes Necesários**:
1. **Model Recovery Tool**: Extrai modelo do sistema legado
2. **Migration Process Tool**: Oferece suporte para abordagem de migração de sistemas legados para aplicação SOA implantada em plataformas de computação em nuvem
3. **Component Recovery Tool**: Responsável por identificação de componente, descoberta de serviços, interfaces e dependências
4. **Pattern Composition Tool**: Adota design patterns de SOA e computação em nuvem para arquitetura de fonte, implementando refatoração iterativa de arquitetura legada para arquitetura de serviço em nuvem alvo
5. **Service Generation Tool**: Automatiza estrutura de código-alvo ou geração de código-alvo de acordo com MDA

**Status de Ferramentas**: Uma série de ferramentas está planejada para ser desenvolvida em REMICS, e algumas foram liberadas.

**Problema Identificado**: Já que links entre ferramentas de desenvolvimento são principalmente manuais, integração entre elas é necessária.

### 6. Tópicos de Pesquisa Adicionais

1. **Migração Entre Plataformas de Nuvem**: 
   - Além de migrar sistemas legados de ambientes tradicionais para plataformas em nuvem, migração de aplicação entre plataformas de nuvem pode ser necessária
   - Tema de pesquisa futura: Como migrar aplicações de uma plataforma de nuvem para outra

2. **Estratégias de Teste**:
   - Necessidade de estudar estratégias de teste
   - Verificar se sistema gerado após migração tem mesma funcionalidade e melhor desempenho que antes

### 7. Trabalho em Andamento dos Autores

Os autores descrevem seu trabalho em andamento na migração de um **sistema de gerenciamento de workflow para plataforma em nuvem Aneka**.

**Objetivo**: 
- Sistema de workflow existente rodando em data center interno será fornecido como SaaS aos usuários finais
- Sistema de workflow alvo irá focar em computação científica em grandes volumes de dados
- Aproveitará plenamente as virtudes da nuvem

**Abordagem de Migração**: Reengenharia para SaaS com exploração de características essenciais da nuvem.

**Exemplo Prático**: 
- Modelo de programação MapReduce pode ser adotado para implementar processamento paralelo de big data
- Análise de log de execução de sistema de workflow

**Componentes-Chave do Trabalho:**

#### i) Recuperação de Estrutura de Software

- Sistema de gerenciamento de workflow implementado usando linguagem orientada a objetos
- Descobrir modelo estático usando Modisco
- Classes agrupadas em camadas através de algoritmo de análise de link (inclui camada de interface do usuário, camada de lógica de negócio, camada de acesso a dados)
- Análise adicional da camada de lógica de negócio para identificação de serviço em migração legada para SaaS
- Algoritmo de clustering especial adotado para extração de módulos funcionais em sistemas legados
- Método de análise ortogonal de estrutura para módulos funcionais mais precisos

#### ii) Identificação de Serviço

- Análise de dois aspectos: requisitos de sistema alvo e implementação de sistema legado
- Funções de negócio apropriadas para provisão como serviços identificadas baseadas em análise de requisitos de sistema de workflow alvo
- Módulos funcionais em implementação de sistema legado descobertos em primeiro passo
- Funções de negócio correspondidas com módulos funcionais
- Serviços candidatos em sistema legado e novos serviços encontrados
- Módulos funcionais em sistema legado podem ser eficientemente reutilizados

#### iii) Refatoração de Modelo

- Após identificação de serviço, necessário refatorar arquitetura de software existente para integrá-los
- Para alguns serviços candidatos especiais (como aqueles relacionados a processamento de big data), necessário recuperar modelo dinâmico de sua implementação em sistema legado
- Análise do modelo dinâmico encontrará lógica de negócio que pode ser melhorada pela virtude de computação em nuvem
- Adaptação do modelo dinâmico
- Reimplementação do processo de negócio baseado em modelo de programação em nuvem
- Sistema alvo pode aproveitar plenamente características essenciais da nuvem

## Referências Principais Citadas

1. **Vaquero, L. M., Rodero-Merino, L., Caceres, J., Lindner, M.** (2008). "A break in the clouds: Towards a cloud definition." ACM Sigcomm Computer Communication Review, 39(1), 50-55.

2. **Armbrust, M., Fox, A., Griffith, R., Joseph, A. D., Katz, R. H., Konwinski, A., ... Zaharia, M.** (2009). "Above the Clouds: A Berkeley View of Cloud Computing." Technical Report, UC Berkeley.

3. **Khajeh-Hosseini, A., Sommerville, I., Bogaerts, J., Teregowda, P.** (2011). "Decision support tools for cloud migration in the enterprise." Proceedings of 2011 IEEE International Conference on Cloud Computing (CLOUD), 541-548.

4. **Khajeh-Hosseini, A., Greenwood, D., Sommerville, I.** (2010). "Cloud migration: A case study of migrating an enterprise IT system to IaaS." Proceedings of 2010 IEEE International Conference on Cloud Computing (CLOUD), 450-457.

5. **Binz, T., Leymann, F., Schumm, D.** (2011). "CMotion: A framework for migration of applications into and between clouds." Proceedings of 2011 IEEE International Conference on Service-Oriented Computing and Applications, 1-4.

6. **Zhang, W. Q., Berre, A. J., Roman, D., Huru, H. A.** (2009). "Migrating legacy applications to the service Cloud." Proceedings of 14th Conference Companion on Object Oriented Programming Systems Languages and Applications, 59-68.

7. **Tran, V., Keung, J., Liu, A., Fekete, A.** (2011). "Application migration to cloud: A taxonomy of critical factors." Proceedings of 2nd International Workshop on Software Engineering for Cloud Computing, 22-28.

8. **Zhang, G.** (2011). "Data and Application Migration in Cloud based Data Centers: Architectures and Techniques." Ph.D. Dissertation, Georgia Institute of Technology.

9. **Frey, S., Hasselbring, W.** (2010). "Model-based migration of legacy software systems to scalable and resource-efficient cloud-based applications: The CloudMIG approach." Proceedings of 1st International Conference on Cloud Computing, GRIDs, and Virtualization, 155-158.

10. **Razavian, M., Lago, P.** (2010). "Understanding SOA migration using a conceptual framework." Journal of Systems Integration, 1(3), 33-34.

11. **Canfora, G., Di Penta, M., Cerulo, L.** (2011). "Achievements and challenges in software reverse engineering." Communications of the ACM, 54(4), 142-151.

12. **Bruneliere, H., Cabot, J., Jouault, F., Madiot, F.** (2010). "MoDisco: A generic and extensible framework for model driven reverse engineering." Proceedings of IEEE/ACM International Conference on Automated Software Engineering, 173-174.

13. **Winter, A., Ziemann, J.** (2007). "Model-based migration to service-oriented architectures." Proceedings of 11th European Conference on Software Maintenance and Reengineering (CSMR 2007), 107-110.

14. **Chung, S., An, J. B. C., Davalos, S.** (2007). "Service-oriented software reengineering: SoSR." Proceedings of 40th Annual Hawaii International Conference on System Sciences, 172c.

15. **Andrikopoulos, V., Binz, T., Leymann, F., Strauch, S.** (2013). "How to adapt applications for the cloud environment." Computing, 95(6), 1-43.

## Sobre os Autores

### Jun-Feng Zhao

- **Grau de Bacharelado (B.Sc.)**: Ciência da Computação, Inner Mongolia Normal University, China
- **Grau de Mestrado (M.Sc.)**: Engenharia de Software, National University of Defense Technology, China (2006)
- **Posição Atual**: Lecturer e Ph.D. candidate, College of Computer Science, Inner Mongolia University
- **Interesses de Pesquisa**: 
  - Software reengineering (Reengenharia de software)
  - Formal modeling (Modelagem formal)
  - Cloud computing (Computação em nuvem)
- **Email**: cszjf@imu.edu.cn

### Jian-Tao Zhou

- **Grau de Doutorado (Ph.D.)**: Tsinghua University, China (2005)
- **Posição Atual**: Professor e Ph.D. supervisor, College of Computer Science, Inner Mongolia University
- **Interesses de Pesquisa**:
  - Network computing (Computação em rede)
  - Formal methods (Métodos formais)
- **Função**: Autora correspondente
- **Email**: cszjtao@imu.edu.cn

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### 1. Contribuição para a Área

Este artigo de Zhao e Zhou (2014) fornece **contribuição estrutural e taxonomia fundamental** para o campo de migração de sistemas legados para nuvem, estabelecendo:

#### 1.1 Taxonomia Consolidada
- Propõe classificação abrangente de **cinco estratégias específicas** de migração para nuvem (vs. múltiplas taxonomias fragmentadas em literatura anterior)
- Mapeamento explícito de métodos propostos por diferentes pesquisadores para estratégias consolidadas
- Permite análise comparativa clara e seleção de estratégia apropriada baseada em contexto organizacional

#### 1.2 Análise Comparativa Estruturada
- **Table 4** fornece comparação detalhada entre estratégias em 5 dimensões (esforço, complexidade, modificação de aplicação, efeito de despesa de capital)
- Facilita tomada de decisão baseada em critérios específicos

#### 1.3 Identificação de Lacunas de Pesquisa
- **Figure 1** demonstra visualmente lacunas em pesquisa de migração para nuvem
- Identifica sete tópicos específicos de pesquisa futura
- Fornece direcionamento para pesquisadores futuros neste domínio

#### 1.4 Revisão Abrangente de Ferramentas
- Documenta estado de ferramentas de desenvolvimento disponíveis (MoDisco, Blu Age, Modelio)
- Identificar necessidade de integração entre ferramentas

### 2. Relevância para Modernização de Mainframes

#### 2.1 Aplicabilidade Direto a Mainframes

O artigo, embora focado em computação em nuvem genérica, é **altamente relevante para modernização de mainframes** por várias razões:

**Mainframes são exemplos prototípicos de "sistemas legados"**:
- Muitos mainframes foram desenvolvidos há décadas
- Continuam em uso porque contêm funcionalidades críticas e dados valiosos
- Organizações investiram significativamente em sistemas mainframe
- Frequentemente executam aplicações de negócio críticas

**As cinco estratégias de migração propostas aplicam-se diretamente a mainframes**:

##### 2.1.1 Migração para IaaS
- **Aplicação**: Mover aplicações mainframe legadas para máquinas virtuais em ambientes IaaS (ex: Amazon EC2)
- **Vantagem para Mainframes**: Permite manter aplicações legadas mainframe com mínimas modificações
- **Desafio**: Mainframes frequentemente requerem configurações especializadas (requisito identificado: "special hardware devices requirement")

##### 2.1.2 Migração para PaaS
- **Aplicação**: Refatorar aplicações mainframe para plataformas gerenciadas (ex: Microsoft Azure)
- **Vantagem**: Reduz responsabilidade de gerenciamento de infraestrutura
- **Desafio**: Requer adaptação significativa para compatibilidade com restrições de PaaS (linguagem de programação, banco de dados, middleware)
- **Relevância para Mainframes**: Muitas aplicações mainframe usam COBOL ou linguagens legadas, não suportadas por muitas plataformas PaaS

##### 2.1.3 Migração para SaaS (Substituição/Revisão/Reengenharia)
- **Aplicação**: Substituir funcionalidades mainframe com serviços SaaS comerciais (ex: SAP em nuvem, Salesforce)
- **Vantagem**: Reduz necessidade de manutenção de código legado
- **Desafio**: Nem todas as funcionalidades mainframe têm equivalentes SaaS
- **Reengenharia**: Opção para modernizar lógica de negócio mainframe como sistema de serviço em nuvem

#### 2.2 Metodologia de Análise Aplicável a Mainframes

O artigo propõe metodologia estruturada para decisão de migração que é aplicável a mainframes:

1. **Classificação de Sistemas Legados**: Mainframes variam em complexity, idade, tecnologias
2. **Seleção de Estratégia Apropriada**: Tabela 4 permite seleção baseada em critérios organizacionais
3. **Consideração de Fatores Organizacionais**: O artigo enfatiza importância de considerar implicações organizacionais (baseado em caso de estudo Khajeh-Hosseini et al.)

#### 2.3 SOA como Ponte para Modernização Mainframe

O artigo identifica **Service-Oriented Architecture (SOA) como tecnologia habilitadora central** para migração para SaaS:

**Relevância para Mainframes**:
- Mainframes frequentemente contêm lógica de negócio valiosa em aplicações COBOL/JCL monolíticas
- SOA permite expor essa lógica de negócio como serviços reutilizáveis sem modificar sistema mainframe subjacente
- A metodologia SOA-MF proposta (Razavian & Lago) pode ser aplicada para transformação incremental de mainframes
- Permite estratégia de "strangler" – substituir funcionalidades mainframe gradualmente com serviços modernos

### 3. Ponte para Abordagens Modernas com IA

#### 3.1 Engenharia Reversa como Base para Compreensão com IA

O artigo enfatiza **engenharia reversa** como componente crítico de migração para SaaS (reengineriaria):

**Conexão com IA**:
- Engenharia reversa tradicional de código legacy (particularmente COBOL mainframe) é processo manual tedioso
- **Modelos de Linguagem Grande (LLMs)** podem accelerar análise e compreensão de código legado
- Artigo menciona ferramentas como MoDisco que usam Model-Driven Engineering (MDE) – padrão complementar a abordagens baseadas em IA

#### 3.2 Recuperação de Conhecimento de Negócio

O artigo identifica **descoberta de conhecimento** como componente crítico do projeto REMICS:

**"Knowledge discovery involves business and rule recovery that are necessary for identifying services and designing new business processes except reverse engineering of legacy code."**

**Aplicação de IA**:
- LLMs podem ser treinados em documentação mainframe legada para gerar descrições de processos de negócio
- Técnicas de processamento de linguagem natural podem extrair regras de negócio de código-fonte
- IA pode ajudar identificar relacionamentos entre funcionalidades mainframe e serviços modernos

#### 3.3 Identificação de Serviço com IA

O artigo descreve decomposição de aplicações mainframe monolíticas em serviços:

**Trabalho em Andamento dos Autores:**
- Usa "algoritmo de clustering especial" para extrair módulos funcionais de sistemas legados
- "Método de análise ortogonal de estrutura" para módulos funcionais mais precisos
- "Matching de funções de negócio com módulos funcionais"

**Modernização com IA**:
- **Large Language Models** podem ser usados para gerar descrições de funcionalidade baseadas em análise de código
- **Graph Neural Networks** podem identificar dependências e fronteiras de serviços em arquitetura monolítica
- **LLMs podem gerar código de "wrapper" ou "adapter"** para expor funcionalidades legadas como APIs modernas

#### 3.4 Geração de Código com IA

O artigo menciona **Model-Driven Architecture (MDA) com geradores de código automatizados**:

**Ferramentas Revisadas:**
- Blu Age: "Compiling UML2 models" a aplicações modernas
- REMICS: "MDA" para implementação de serviço em nuvem
- Modelio: Geração de modelos de implementação

**Evolução com IA**:
- LLMs podem fazer **tradução automática de código** (ex: COBOL → Java/Python)
- Aprimoramento de geradores de código MDA com treinamento em LLM
- Geração de código com conscientização de padrões de nuvem moderna

#### 3.5 Refatoração de Arquitetura com IA

O artigo identifica **refatoração de arquitetura** como desafio crítico:

**"Architecture refactoring: To reengineer legacy system to SaaS, the architecture of existing legacy applications need to be refactored using design patterns for SOA and cloud computing."**

**Aplicação de IA**:
- LLMs podem ser treinados em design patterns SOA e cloud computing
- **Análise de código com IA** pode sugerir refatorações apropriadas baseadas em estrutura existente
- **Geração de padrões** pode ser automatizada para alinhamento com arquitetura alvo

#### 3.6 Teste e Validação com IA

O artigo identifica como desafio:

**"Testing strategies need to be studied to verify whether the generated system after migration has the same functionality and better performance as before."**

**Aplicação de IA**:
- LLMs podem **gerar suites de teste automaticamente** baseadas em documentação e código legado
- **Análise de comparação funcional** usando IA para validar equivalência pós-migração
- **Teste de performance** usando modelos preditivos treinados em perfis de mainframe

#### 3.7 Metodologia Holística Integrada com IA

O artigo identifica como necessidade crítica:

**"Holistic methodology: Up to now, the existing research mostly focused on the consideration of a special migration approach. A holistic methodology of migrating legacy systems to the cloud is needed."**

**Oportunidade para Modernização com IA**:

Uma **abordagem holística de modernização mainframe com IA** poderia integrar:

1. **Análise de Código com IA**: Compreensão automática de lógica de negócio mainframe
2. **Extração de Conhecimento**: Captura de regras e processos implementados em código COBOL
3. **Decomposição em Serviços**: Com assistência de IA para identificação de granularidade apropriada
4. **Migração Incremental**: Estratégia de "strangler pattern" com geração de código IA
5. **Integração de Sistemas**: Orquestração de mainframes legados com serviços modernos em nuvem
6. **Teste Contínuo**: Validação assistida por IA de funcionalidade e performance

### 3.8 Exemplo Prático: Workflow Management System (Trabalho dos Autores)

Os autores descrevem seu trabalho em andamento que é especialmente relevante:

**Sistema**: Migrando **sistema de gerenciamento de workflow** (aplicação típica mainframe) de data center interno para nuvem Aneka como SaaS

**Componentes**:
- Recuperação de estrutura de software com Modelio
- Identificação de serviço analisando requisitos e implementação
- Refatoração de modelo para aplicar modelo de programação MapReduce

**Aplicação de IA para Este Caso**:
- LLMs podem gerar descrições de arquitetura automática do workflow system
- Graph analysis com IA pode identificar borders de serviço naturais
- Geração automática de adaptadores para expor workflows como API REST
- Otimização automática usando MapReduce com recomendações de IA

### 3.9 Síntese: Caminho para Modernização Mainframe com IA

Este artigo proporciona **fundação teórica e estrutural** para modernização de mainframes. Ao integrar técnicas de **IA e Large Language Models**, o caminho para modernização fica mais viável:

| Etapa | Abordagem Tradicional (2014) | Abordagem com IA (Moderna) |
|-------|------------------------------|--------------------------|
| **Compreensão** | Engenharia reversa manual, documentação legada | LLMs analisam código COBOL/JCL, geram documentação automática |
| **Análise de Negócio** | Entrevistas, documentação desatualizada | Machine learning extrai regras de negócio, LLMs geram prozesses |
| **Design de Serviço** | Análise manual, workshops | IA identifica granularidade, gera diagrama de serviços |
| **Implementação** | Reescrita manual ou wrapping | LLMs geram código modernizado, tradução automática |
| **Teste** | Teste manual, comparação funcional | IA gera testes, valida equivalência, testa performance |
| **Implantação** | Migração "big bang" arriscada | IA coordena "strangler pattern", migração incremental |

## Citações-Chave

### 1. Definição de Sistema Legado e Motivação
> "A legacy system is an outdated computer system that remains in use even after more modern technology has emerged either because the organization may have invested considerable time and money in it or the legacy system holds valuable data."

**Relevância**: Define claramente o contexto de sistema legado que caracteriza muitos mainframes modernos.

### 2. Benefícios da Nuvem
> "Cloud computing provides many benefits needed by enterprise, such as no up-front investment, lower operating cost, high scalability, and so on."

**Relevância**: Articula a proposta de valor central para motivar migração de mainframes para nuvem.

### 3. Estratégias de Migração como Framework de Decisão
> "The most ideal strategy for a special migration to the cloud relies on the individual needs of each organization and the condition of the legacy system, so organizations need to choose the most rational strategy before the migration."

**Relevância**: Enfatiza que decisão de estratégia deve ser baseada em contexto organizacional específico, não em abordagem única "tamanho único".

### 4. Interdependência SOA-Cloud
> "SOA and Cloud are perfectly complementary. SOA provides the guideline for making the software architecture scalable, while Cloud enables deployment of architecture scale. So the convergence of cloud computing and SOA supports the development of SaaS."

**Relevância**: Identifica SOA como ponte crítica entre arquitetura legada monolítica e arquitetura de nuvem moderna baseada em serviços.

### 5. Desafio de Metodologia Holística
> "A holistic methodology of migrating legacy systems to the cloud is needed... With the guidance of this holistic methodology, organization can efficiently migrate legacy systems to the cloud, rather than hesitate about what to do and how to do when facing a migration task."

**Relevância**: Articula necessidade de framework abrangente – justamente o tipo de abordagem que IA pode ajudar a operacionalizar, fornecendo suporte consistente em cada etapa do processo de migração.

---

**Tipo de Documento**: Artigo de Periódico (Peer-Reviewed)
**Data de Acesso**: 15 de março de 2026
**Relevância Atual**: Alto – embora publicado em 2014, fornece fundações teóricas que continuam relevantes para modernização de sistemas legados com tecnologias emergentes como IA