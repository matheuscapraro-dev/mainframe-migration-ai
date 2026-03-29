# Microservices Migration in Industry: Intentions, Strategies, and Challenges

## Metadados

| Campo | Descrição |
|-------|-----------|
| **Autores** | Jonas Fritzsch, Justus Bogner, Stefan Wagner, Alfred Zimmermann |
| **Ano** | 2019 |
| **Tipo** | Artigo de Conferência (CNF) |
| **Conferência** | 2019 IEEE International Conference on Software Maintenance and Evolution (ICSME) |
| **DOI** | 10.1109/ICSME.2019.00081 |
| **Instituições** | University of Stuttgart, Germany; University of Applied Sciences Reutlingen, Germany |
| **Páginas** | 481-490 |
| **Data de Publicação** | 2019 |

## Palavras-chave

microservices, migration, interviews, empirical study, refactoring, decomposition, agile transformation, industry, legacy systems, monolithic architectures, service-oriented architectures

## Resumo

Este trabalho apresenta um estudo qualitativo sobre intenções, estratégias e desafios relacionados à migração de sistemas legados para arquitetura de Microservices. Os pesquisadores conduziram 16 entrevistas em profundidade com 16 profissionais de software de 10 empresas diferentes, baseados na Alemanha, investigando o processo de migração de 14 sistemas em diferentes domínios e tamanhos. Nove dos sistemas estavam em curso de migração, três tinham migrado recentemente e um era um desenvolvimento greenfield. Os principais fatores motivadores identificados foram mantibilidade (10 menções) e escalabilidade (7 menções). Como resultado das altas complexidades dos sistemas legados, a maioria das empresas preferiu fazer uma reescrita utilizando tecnologias atuais em vez de decompor as bases de código existentes. Essa preferência foi frequentemente causada pela ausência de uma abordagem adequada de decomposição. O artigo identifica como principais desafios técnicos: encontrar o corte de serviço correto (8 menções), falta de expertise (8 menções) e práticas de DevOps/automação (6 menções). Entre os desafios organizacionais destacam-se: mudança de mentalidade (9 menções), colaboração entre times (7 menções) e justificativa aos gestores/clientes (6 menções). O estudo revela ainda que apenas 3 das 14 empresas utilizaram explicitamente Domain-Driven Design (DDD) para determinar o corte de serviço, e o padrão Strangler foi aplicado em 7 dos 14 casos investigados.

## Contexto e Motivação

A indústria de software enfrenta um desafio significativo: sistemas monolíticos que cresceram ao longo de anos ou décadas tornaram-se complexos demais e praticamente não mantíveis. Esses sistemas legados frequentemente precisam ser modernizados para permitir que as empresas permaneçam competitivas em um ambiente que muda rapidamente. A arquitetura de Microservices emergiu como uma solução promissora, oferecendo benefícios como melhor mantibilidade, ciclos de release mais curtos, escalabilidade, disponibilidade em nuvem e alta disponibilidade.

No entanto, a literatura científica sobre empirismo relacionado a Microservices ainda está em estágio inicial. Estudos de mapeamento recentes confirmam um forte interesse industrial em migrar sistemas legados, mas há uma lacuna entre a pesquisa acadêmica e a prática industrial. Segundo Jamshidi et al., papers recentemente publicados tiveram "pouco ou nenhum impacto na prática de microservices", possivelmente devido ao acesso limitado a aplicações em escala industrial.

A importância de um planejamento bem realizado para a migração surge de seu alto custo, longa duração e reestruturações organizacionais envolvidas, além do refatoramento arquitetural em si. Embora existam publicações discutindo benefícios e desafios da adoção de Microservices, abordando aspectos de design e padrões, há uma necessidade crítica de pesquisa empírica focada na indústria que forneça experiências práticas e rationales reais para as decisões tomadas.

## Fundamentação Teórica / Background

O estado da arte em Microservices compreende várias perspectivas:

**Benefícios e Desafios**: Múltiplas publicações discutem benefícios e desafios da adoção de Microservices, enquanto outros estudos abordam aspectos de design específicos e padrões arquiteturais.

**Maturidade Industrial vs Acadêmica**: Estudos indicam que o estado de prática industrial já alcançou um grau razoável de maturidade, enquanto a academia ainda se encontra em estágio inicial. De acordo com Vural et al., isso se aplica igualmente aos estudos empíricos.

**Trabalhos Relacionados Prévios**:
- **Balalaie et al.** extraíram padrões comuns de três projetos de migração industrial
- **Di Francesco et al.** consultaram 18 profissionais para obter insights mais generalizáveis sobre atividades e desafios de migração por fase
- **Taibi et al.** derivaram um framework de processo a partir de 21 entrevistas com profissionais experientes que já migraram seus monolitos, identificando mantibilidade e escalabilidade como principais drivers, com decomposição e divisão de dados como desafios técnicos maiores
- **Knoche et al.** conduziram uma pesquisa com 71 participantes, identificando escalabilidade como driver principal para early adopters, enquanto negócios tradicionais visavam mantibilidade de longo prazo
- **Ghofrani e Lübke** focaram em desafios durante uma migração

**Diferencial do Trabalho**: Enquanto dois estudos entrevistaram grupos de tamanho similar, este trabalho replica o design básico do estudo mas também apresenta insights adicionais através de uma discussão de cada sistema. Em contraste com Di Francesco et al., concentra-se em intenções e estratégias de alto nível em vez de atividades específicas, resultando em uma visão holística que envolve aspectos organizacionais junto com os técnicos.

## Metodologia

### Abordagem de Pesquisa

Foi seguida uma abordagem qualitativa através de entrevistas semi-estruturadas. Métodos qualitativos visam entender fenômenos dentro de seu contexto real, lidam com complexidade existente e são úteis para responder às questões "como". Esta abordagem é apropriada para intenções, estratégias e desafios de migração, pois estão intimamente vinculados ao contexto. Além disso, entrevistas fornecem flexibilidade para investigar detalhes adicionais sobre aspectos específicos, permitindo focar nas rationales dos participantes.

### Diretrizes Metodológicas

O trabalho seguiu as diretrizes de Runeson e Höst em cinco etapas:
1. Design do estudo de caso
2. Preparação para coleta de dados
3. Coleta de evidências
4. Análise dos dados coletados
5. Relatório dos resultados

### Design do Estudo

**Objetivo Overarching**: Analisar o processo de migração de arquiteturas monolíticas para Microservices baseado em sistemas reais da indústria.

**Objetivo Específico**: Obter uma visão holística identificando intenções, estratégias aplicadas, desafios e a interação entre esses conceitos, descrevendo aspectos principais para cada caso individualmente para aumentar a transparência.

### Questões de Pesquisa

- **RQ1**: Quais são as intenções para migração de sistemas existentes para Microservices?
- **RQ2**: Quais estratégias de migração de Microservices e abordagens de decomposição as empresas aplicam?
- **RQ3**: Quais são os maiores desafios técnicos e organizacionais durante uma migração para Microservices?

### Preparação e Coleta de Evidências

**Pré-entrevista**: Um preâmbulo de entrevista foi criado e enviado aos participantes com antecedência para familiarizá-los com o estudo, explicando o processo e tópico, visando manter padrões éticos, garantindo confidencialidade e solicitando consentimento para gravações de áudio.

**Guia de Entrevista**: Para garantir comparabilidade, um guia de entrevista para moderadores foi preparado, contendo questões de entrevista, observações e fornecendo uma estrutura básica.

**Execução das Entrevistas**:
- **Período**: Quarto trimestre de 2018
- **Total de Entrevistas**: 16 entrevistas individuais
- **Modalidade**: 6 entrevistas presenciais e 10 via software de comunicação remota com compartilhamento de tela
- **Duração**: Aproximadamente 45 a 75 minutos cada
- **Moderadores**: Dois primeiros autores
- **Confidencialidade**: Anonimato garantido, gravações deletadas após transcrição
- **Processo**: O guia preparado foi seguido aproximadamente e adaptado baseado nas reações dos participantes
- **Transcrição**: Logo após cada entrevista, a gravação foi transcrita e enviada ao participante para revisão e aprovação final

### Seleção de Participantes

**Critérios**:
- Profissionais de software em papéis técnicos (desenvolvedor ou arquiteto)
- Experiência profissional mínima de 5 anos
- Conhecimento sólido de arquiteturas orientadas a serviços
- Participação na implementação de um sistema baseado em Microservices
- Participação principalmente em contexto de migração

**Localização**: Todos os participantes baseados na Alemanha, embora algumas empresas fossem ativas em vários países europeus ou globalmente

**Método de Seleção**: Amostragem por conveniência via consultas a várias empresas e contatos existentes dentro do grupo de pesquisa

### Análise de Dados

**Ferramenta**: Software MAXQDA para análise de dados qualitativos

**Processo**:
1. **Primeira Análise**: Todas as declarações respondendo a uma questão específica foram codificadas para melhorar navegação e facilitar extração de dados demográficos

2. **Criação de Códigos**: Um conjunto de códigos para questões de pesquisa foi criado, com categorias principais definidas como Intenções, Estratégias e Desafios

3. **Segunda Análise**: Todos os transcritos foram codificados com este esquema, durante o qual novos sub-códigos emergiram e códigos existentes foram renomeados, divididos ou mesclados conforme a compreensão foi aprofundada

4. **Interpretação**: Diferentes estratégias foram seguidas:
   - As partes codificadas foram relidas
   - Declarações foram conectadas (diferentes formulações frequentemente tinham o mesmo significado)
   - Tabulação foi usada para obter uma visão geral dos dados, identificar resultados e tirar conclusões
   - Rastreabilidade foi melhorada fornecendo o guia de entrevista, sistema de códigos e frequências de códigos em um repositório online

## Principais Contribuições

### 1. Identificação de Intenções de Migração (RQ1)

#### Drivers Principais para Substituição do Sistema Legado

**Falta de Mantibilidade (10 menções - dominante)**
- Descrição: Diversos sintomas relacionados à falta de mantibilidade foram identificados:
  - Visão geral perdida (S1, S10)
  - Mudanças muito custosas (S4)
  - Mudanças propensas a efeitos colaterais (S11)
  - Analisabilidade ruim (S11)
  
P2 descreveu o sistema simplesmente como tendo "reached the end of its lifetime, it just didn't work anymore" (atingiu o fim de sua vida útil, simplesmente não funcionava mais).

**Problemas de Operabilidade (5 menções)**
- Falta de rastreabilidade (S11)
- Tempos de inicialização longos (S9)
- Downtime durante atualizações (S6)
- Dificuldades em aplicar atualizações em geral (S14)

**Aspectos de Performance (3 menções)**
- Consumo de memória (S6, S9, S14)
- Gargalos de largura de banda (S6, S9, S14)

**Requisitos Funcionais Não Atendidos (5 menções)**
- Tecnologias obsoletas que impedem novas funcionalidades (S6, S11)
- Requisitos que não podiam ser implementados no design existente (S3, S7, S12)
- Tempo para mercado inadequado para novas funcionalidades (S6, S9, S12, S13)
- Caso especial S6: Uma mudança significativa podia levar até 6 meses para entrar em produção

#### Drivers Principais para Escolha de Microservices

**Escalabilidade Arquitetural (7 menções)**
- Escalabilidade do sistema (S2, S5, S6, S7, S9, S12, S14)
- Escalabilidade de equipes de desenvolvimento (S1, S3, S6, S7)
- Para S3, também facilitaria uma estratégia multi-vendor

**Mantibilidade e Unidades Menores (menções implícitas)**
- Objetivo de unidades menores, mais gerenciáveis e mantíveis (S4, S5, S11)

**Estratégia de Empresa (4 menções)**
- Microservices prescritos por estratégia de empresa (S3, S9, S10)
- Nota: Nem sempre percebido como justificado - "It was hip and so they went for it" (Era moderno e então foram para isso - P3)

**Cloud Readiness (2 menções)**
- Objetivo de alcançar cloud readiness (S9, S13)

**Atributos de Qualidade Adicionais**
- Interoperabilidade (S4, S6)
- Confiabilidade (S6, S13)

#### Resultados Alcançados

- **P1, P7, P16** confirmaram decisões mais rápidas e tempo para mercado significativamente menor
- **P4** confirmou redução no número de defeitos encontrados através de testes manuais, provando o impacto positivo da automação de testes em pipelines CI/CD
- **P2** estava confiante na mantibilidade de longo prazo do sistema

### 2. Estratégias de Migração e Abordagens de Decomposição (RQ2)

#### Estratégias de Migração Predominantes

**Reescrita (9 casos - dominante)**
- A estratégia prevalente foi reescrever a aplicação existente combinada com extensão de funcionalidades (7 casos)
- P2 experimentou que dividir um sistema complexo seria frequentemente muito difícil
- P7 considerou seu sistema muito grande para uma migração brownfield: "The best consultant on earth can't grasp what they have built over 10 years" (O melhor consultor do mundo não consegue entender o que foi construído ao longo de 10 anos)
- Esta estratégia foi frequentemente causada pela ausência de uma abordagem adequada de decomposição

**Padrão Strangler (7 casos)**
- Aplicado para gradualmente substituir o sistema existente com Microservices
- Permite coexistência de sistema antigo e novo durante a transição

**Desenvolvimento Greenfield (4 casos)**
- S5, S7, S12 e S14 começaram como desenvolvimento greenfield de Microservices
- S7, S12 e S14 também substituíram uma solução COTS

**Evolução Contínua (2 casos)**
- S8 e S11 foram modernizados em um processo de evolução contínua com esforços moderados a baixos

#### Operação Paralela de Sistemas

- Em 5 casos, o sistema antigo e novo foram operados em paralelo, às vezes com balanceamento de carga variável (S3, S9, S12, S13, S14)
- Isso permitiu migração gradual mas com sincronização necessária

#### Timeframes de Migração

- Variam de 1,5 a mais de 3 anos baseado em migrações já finalizadas ou datas esperadas
- Em vários casos, grandes equipes foram montadas para desenvolvimento inicial e depois reduzidas (ex: S2 formou equipes de até 40 pessoas para encurtar a duração)
- Para alguns projetos maiores, vários contractors foram envolvidos ou o sistema passou por várias fases de projeto de migração antes de transicionar para modo de desenvolvimento de produto contínuo

#### Abordagens de Decomposição

**Desafio Fundamental**
- "What is a service, how big is it and what should it contain?" (O que é um serviço, qual deve ser seu tamanho e o que deve conter?) - pergunta que causou "longa discussão" na equipe de P12

**Decomposição Funcional (7 casos - 50%)**
- S4, S6, S7, S10, S12, S13, S14 utilizaram decomposição funcional
- Abordagem postulada pelos princípios de design de Microservices

**Domain-Driven Design (DDD) (3 casos apenas)**
- Apenas 3 dos 14 participantes relataram uso explícito de DDD, seguinte número baixo:
  - S4: Usou DDD sem envolver ferramentas adicionais, resultando em ~100 Microservices em 15 domínios
  - S12: Usou DDD com event storming, consultou especialistas externos para identificar melhores práticas
  - S14: Usou conceitos de DDD
  
- Nota importante: DDD não foi garantidor de sucesso em outros casos de migração também

**Abordagens Não-Sistemáticas (9 casos - 64%)**
- Para os sistemas restantes, utilização de abordagem diferente ou não-sistemática foi relatada
- Frequentemente descrito como tarefa do arquiteto ou resultado reuniões de grupos de arquitetura
- Significativa sobreposição com uso da estrutura do sistema existente como base (5 casos)
  - S6: Documentação muito extensiva do sistema legado foi crucial para guiar decomposição
  - P12: Fez experiências positivas aprendendo com criadores originais do sistema

**Abordagens Microservices-Específicas da Literatura**
- Abordagens de refatoramento específicas de Microservices descritas na literatura acadêmica (parcialmente com suporte de ferramentas) NÃO foram consideradas por nenhum dos entrevistados
- Quando perguntados diretamente:
  - P6 e P14: Não estavam cientes de tais ferramentas
  - P2 e P12: Convencidos de que não há forma de automatizar
  - **Conclusão**: Pesquisadores não consideraram ou ainda não estão cientes de abordagens do tipo:
    - Baseadas em análise estática de código
    - Baseadas em process mining
    - Baseadas em execution traces

#### Anti-Padrões e Problemas de Corte Identificados

**Wrong Cuts Anti-Pattern (4 casos)**
- Identificado em S3, S4, S9, S12
- Dois participantes comentaram:
  - P3: "Our service cut was not good, we sometimes needed to touch two or three services for a change" (Nosso corte de serviço não era bom, às vezes precisávamos tocar dois ou três serviços para uma mudança)
  - P11: "The code was not split up appropriately, traffic overhead and data volume increased unnecessarily" (O código não foi dividido apropriadamente, overhead de tráfego e volume de dados aumentaram desnecessariamente)

**Shared Persistency Anti-Pattern (S5)**
- Resultado de cortes inadequados

**Inappropriate Service Intimacy Anti-Pattern (S3, S5)**
- Resultado de cortes inadequados

#### Flexibilidade e Granularidade de Serviços

**Pontos Positivos**:
- Participantes (P4, P14, P16) appreciaram a flexibilidade conquistada em fundir e dividir serviços depois
- Para serviços fine-grained, isso seria menos custoso

**Preferência por Serviços de Granularidade Maior**:
- Participantes conscientemente visaram serviços de maior granularidade em muitos casos
- Razões: dificuldade em encontrar o corte certo de serviço e tendência de evitar arquiteturas macro muito complexas
  - Exemplo S6: P7 seguiu a regra "per microservice a 4-developers team and 3 months to production" (por microservice uma equipe de 4 desenvolvedores e 3 meses para produção) para evitar serviços muito fine-grained

#### Tamanhos de Sistema Resultantes

- S1: 9 serviços
- S2: 10 serviços
- S3: 10 serviços
- S4: ~100 Microservices estruturados em 15 domínios
- S5: 6 serviços
- S6: 60 serviços
- S7: ~250 serviços
- S8: 9 serviços
- S9: ~10 serviços
- S10: 20 serviços
- S11: 10 serviços
- S12: ~45 serviços
- S13: 7 serviços
- S14: ~175 serviços

### 3. Desafios Técnicos Identificados (RQ3)

#### Desafio Primário: Encontrar o Corte de Serviço Correto (8 menções)

- Encontrar a decomposição correta é igualmente reportado como a falta de expertise
- P2 advocou por uma abordagem greenfield-like: "Most productive and successful Microservices projects that I know are greenfield developments" (Os projetos de Microservices mais produtivos e bem-sucedidos que conheço são desenvolvimentos greenfield)
- P2 tinha medo da monolith complexa e do esforço necessário de substituir transações por eventual consistency
- **Impacto**: Resulta em anti-padrões como Wrong Cuts, compartilhamento inadequado de persistência e intimidade inadequada entre serviços

#### Desafio Secundário: Falta de Expertise (8 menções)

- Principais problemas:
  - Familiarização com variedade de tecnologias e ferramentas em tempo hábil
  - Dificuldades em recrutar pessoal qualificado (P1, P3, P6, P9, P12, P16)
- P5 e P6 viram isso como desajador particular para equipes pequenas (C3): seria quase impossível ter especialistas dedicados para todas as áreas
  - Frequentemente levou a compromissos de design por questões de simplicidade (ex: serviço único comportando dados inteiros)

#### Terceiro Desafio: DevOps e Automação (6 menções)

- Para beneficiar plenamente de Microservices, práticas de DevOps como automação de build e testes precisam ser estabelecidas
- Muitas organizações enfrentaram desafios ou adiaram tais atividades (S2, S5, S8, S9, S10, S11)
- Possível motivo: Tarefas de prioridade mais alta ou falta de pessoal experiente
- **Status**:
  - Maioria reportou grau decente de automação e uso de pipelines CI/CD
  - Deployment contínuo totalmente automatizado existia apenas em 3 casos (S9, S12, S14)

#### Quarto Desafio: Integração de Serviços (4 menções)

- Para S1, S2, S7, S11
- Incluía interoperabilidade com software de terceiros ou monolith existente (S11)
- **Exemplo S1**: Desafio em conseguir solution para service discovery, eventualmente alcançado com Eureka (Spring Cloud)
- Outro para S1: Alcançar certo grau de fault tolerance ao "reacting in a graceful way" a serviços falhando ou ausentes

#### Quinto Desafio: Tamanho, Complexidade ou Tecnologias Obsoletas do Sistema Legado (4 menções)

- Obstáculos para S3, S6, S11, S13
- **Exemplo S6 (P7)**: Sistema monolítico muito grande, business criticidade, componentes proprietários inclusos
  - Break down não era opção
  - Solução: Abordagem de dois passos - primeiro mover funcionalidade baseada em operações de leitura, depois funções críticas de escrita
  - Estratégia de extração: 1) iniciar na camada externa com funcionalidade documentada e externa, 2) gradualmente mover para estrutura interna e isolar, 3) coordenar com arquiteto e unidade de negócio, 4) extrair para novo serviço

#### Sexto Desafio: Segurança (4 menções)

- Esforço aumentado para garantir segurança do sistema reportado para S2, S5, S7, S14
- Para P5: Discussões "lengthy philosophical and controversial discussions" sobre quão confiável a solution precisava ser
- Para S2: Aumento na quantidade de dados sensíveis transmitidos levou a concerns adicionais de security e privacy

#### Sétimo Desafio: Fault Tolerance e Resiliência (2 menções)

- Para P1 e P5: Construir uma arquitetura resiliente com serviços fault tolerant foi visto como challenging
- Exemplos de soluções:
  - S9: Switch de central database para stream-based architecture foi visto como um dos challenges

#### Perspectiva de Gerentes Sobre Desafios Técnicos

- Vários entrevistados (P4, P5, P8, P15, P16) não consideraram aspectos técnicos como o desafio principal
- P8: "There are always people, maybe external ones, who can master it" (Sempre há pessoas, talvez externas, que conseguem dominar)
- P4 com 30 anos de experiência: "From 30 years of work experience, I can assure that you get the technology right, but you have to bring the people on board" (Com 30 anos de experiência de trabalho, posso garantir que você consegue acertar a tecnologia, mas precisa trazer as pessoas junto)

### 4. Desafios Organizacionais Identificados (RQ3)

#### Desafio Primário: Mudança de Mentalidade (9 menções - principal)

- Identificado como o desafio principal em muitas migrações envolvendo transição de modelos de processo tradicionais para metodologias ágeis
- **Exemplo S6 (P7)**: "People who realize that their constructed systems and achievements will become obsolete, fear to loose their position in the new world [...] the most difficult thing is to take along everybody and convince them of the new strategy." (Pessoas que percebem que seus sistemas construídos e achievements ficarão obsoletos, temem perder sua posição no novo mundo [...] a coisa mais dificil é levar todos junto e convencê-los da nova estratégia)
- P16 fez experiências similares
- P7 destacou importância de incluir cuidadosamente pessoas no novo processo e tecnologias
- **Evidência de Sucesso**: Prototyping e rolling releases ajudarem membros de time a ganhar confiança e support a transição

#### Desafio Secundário: Colaboração Entre Times Autônomos (7 menções)

- Visto como challenging em 7 casos
- P6: Experiência que cortes verticais causaram pain points em colaboração horizontal
- Vários participantes: Primeiros meses de restructuring causaram frictions constantes em colaboração (P3, P4, P10)
- **Mitigações Implementadas**:
  - C6, C8 e C10 tentaram mitigar com coaching regular
  - P12: Implementou conceito de "guilds" com sucesso para melhorar colaboração entre times
  - P14: Enfatizou importância de ongoing coaching por consultores externos para tópicos técnicos e process-related

#### Terceiro Desafio: Justificação aos Gestores/Clientes (6 menções)

- Os esforços adicionais que vêm com uma fase de migração precisam ser justificados
- Alocar recursos necessários foi reportado como desafiador em vezes (S3, S5, S6, S11, S13, S14)

#### Quarto Desafio: Recrutamento de Pessoal (6 menções)

- Dificuldades em recrutar desenvolvedores qualificados em Microservices (P1, P3, P6, P9, P12, P16)
- Este problema foi reforçado pela falta de expertise geral no campo

#### Quinto Desafio: Governance Central (3 menções)

- Como Microservices dependem de descentralização, governance central e decisões tecnológicas ou arquiteturais prescritas foram às vezes vistas como problemáticas (S4, S9, S13)
- **Mitigação em S4**: C2 criou "many guidelines and rules for service creation" (muitas diretrizes e regras para criação de serviço)

#### Sexto Desafio: Requisitos Voláteis (3 menções)

- Mudanças políticas ou políticas motivadas criaram frequentemente mudanças não previsíveis
- P11: "Politically motivated changes are always difficult, because an organization changes quicker than the software." (Mudanças politicamente motivadas são sempre difíceis, porque uma organização muda mais rápido que o software)
- Levou a missing high-level scope e instruções incoerentes

#### Modelos de Processo Adotados

De acordo com Table II:
- **Scrum**: Implementado pela grande maioria (dominante)
- **Evolução**: P16 foi convencido que would likely evoluir para ex. Kanban, se Scrum retrospectives fossem levadas a sério
- P8 experimentou movimento similar towards o pull principle
- Vários times moveram-se para **Kanban** ou adaptaram to suas próprias necessidades

#### Filosofia de Colocar Pessoas Acima de Processos

- P7, P8, P11 enfatizou a importância
- P8: "Be it Scrum, Kanban, or even Waterfall: the process doesn't matter with the right people and teams" (Seja Scrum, Kanban, ou até Waterfall: o processo não importa com as pessoas e times certos)
- P7 apreciou uma cultura onde a ability to experiment and fail era valorizada

#### Mitigação de Desafios Organizacionais: Coaching Externo

- C6, C8 e C10 viram grande necessidade de workshops, coaching e retrospectives para ganhar trust das pessoas
- P14: "A single person can be easily convinced, but a group develops its own dynamics" (Uma pessoa individual pode ser fácil convencida, mas um grupo desenvolve suas próprias dinâmicas)
- P14: Viu uma grande ameaça em tomar processos e mudanças organizacionais levemente nessa transição onde "teams were often left alone" (times eram frequentemente deixados sozinhos)
- Resultado: Cultura changed towards uma manipulação mais aberta e sem constraints, com práticas de DevOps fortalecendo espírito de time

#### Transição de Modelo de Desenvolvimento: Driven de Projeto para Driven de Produto

- P14 enfatizou que movimento de projeto-driven para product-driven mode era especialmente troublesome
- P16 experimentou isso e foi ajudado pelo framework Scrum dando orientação a times e management

## Avaliação / Resultados

### Dados Demográficos dos Participantes e Empresas

**Empresas Investigadas (C1-C10)**:
- **C1**: Financial Services, 1-25 employees
- **C2**: Software & IT Services, >100,000 employees
- **C3**: Software & IT Services, 26-100 employees
- **C4**: Software & IT Services, 101-1,000 employees
- **C5**: Software & IT Services, >100,000 employees
- **C6**: Tourism & Travel, 1,001-5,000 employees
- **C7**: Logistics & Public Transport, 101-1,000 employees
- **C8**: Retail, 5,001-10,000 employees
- **C9**: Software & IT Services, 101-1,000 employees
- **C10**: Retail, 1,001-5,000 employees

**Participantes (P1-P16)**:
- **P1**: Desenvolvedor, 6 anos de experiência - C1
- **P2**: Lead Architect, 30 anos de experiência - C2
- **P3**: Architect, 24 anos de experiência - C2
- **P4**: Architect, 30 anos de experiência - C2
- **P5**: Architect, 20 anos de experiência - C3
- **P6**: Lead Developer, 8 anos de experiência - C3
- **P7**: Architect, 9 anos de experiência - C4
- **P8**: Architect, 17 anos de experiência - C4
- **P9**: Lead Developer, 7 anos de experiência - C5
- **P10**: Developer, 9 anos de experiência - C6
- **P11**: Data Engineer, 7 anos de experiência - C6
- **P12**: Architect, 12 anos de experiência - C6
- **P13**: DevOps Engineer, 5 anos de experiência - C7
- **P14**: Lead Architect, 9 anos de experiência - C8
- **P15**: Architect, 18 anos de experiência - C9
- **P16**: Architect, 22 anos de experiência - C10

### Sumário Agregado de Resultados por Questão de Pesquisa

**Table III - Resumo Abrangente de Intenções, Estratégias e Desafios por Sistema**:

**Intenções** (por ordem de frequência):
1. Maintainability: 10 menções
2. Scalability: 7 menções
3. Functional Requirements: 5 menções
4. Operability: 5 menções
5. Company Strategy: 4 menções
6. Team Scalability: 4 menções
7. Time to Market: 4 menções
8. Interoperability: 2 menções
9. Reliability: 2 menções

**Estratégias de Processo** (por ordem de frequência):
1. Rewrite: 9 menções
2. Strangler Pattern: 7 menções
3. Extension: 7 menções
4. Parallel Operation: 5 menções
5. Greenfield: 4 menções
6. COTS Replacement: 3 menções
7. Continuous Evolution: 2 menções

**Abordagens de Decomposição** (por ordem de frequência):
1. Other (or non-systematic): 9 menções
2. Functional Decomposition: 7 menções
3. Existing System's Structure: 5 menções
4. Domain-Driven Design: 3 menções

**Desafios Técnicos** (por ordem de frequência):
1. Decomposition: 8 menções
2. Lack of Expertise: 8 menções
3. DevOps and Automation: 6 menções
4. Integration of Services: 4 menções
5. Legacy System: 4 menções
6. Security: 4 menções
7. Fault Tolerance: 2 menções

**Desafios Organizacionais** (por ordem de frequência):
1. Mindset Change: 9 menções
2. Collaboration between Teams: 7 menções
3. Justification to Mgmt./Cust.: 6 menções
4. Recruiting Personnel: 6 menções
5. Central Governance: 3 menções
6. Volatile Requirements: 3 menções

### Descobertas Específicas por Categoria

**Relação entre Tamanho de Sistema Legado e Decisão de Migração**:
- Sistemas muito grandes e complexos (S4, S6) frequentemente levaram à decisão de reescrever em vez de decompor
- P2: Dividir um sistema complexo é frequentemente muito difícil
- P7: Um grande sistema é muito grandes para exploração completa mesmo por consultores

**Padrões de Operação e Sucesso**:
- Sistemas que operaram antigos e novos em paralelo conseguiram migrações mais graduais (S3, S9, S12, S13, S14)
- O padrão Strangler foi bem-sucedido em 7 casos, permitindo substituição gradual
- Greenfield developments foram bem-sucedidos quando aplicáveis (S5, S7, S12, S14), mas apenas possível em 4 dos 14 casos

**Impacto de Documentação e Conhecimento**:
- S6: Documentação muito extensiva do legacy system foi crucial
- P12: Aprendizado com criadores originais foi positivo em várias ocasiões
- C5, C8 e C10: Consultores externos foram valiosos para identificar melhores práticas

**Resultados Mensuráveis Reportados**:
- **P1** (S1): Redução significativa de time to market para novas features
- **P4** (S4): Número decrescente de defects encontrados via testes manuais após período de settling-in de um ano adicional
- **P4** (S4): Aumento de eficiência observado
- **P7** (S6): Tremendas melhorias em time to market após "bumpy start at day one"
- **P16** (S14): Eficiência dos times e qualidade da solution melhoraram dramaticamente com ciclos de release muito mais curtos
- **C6** (S9): Flexibilidade alcançada com regards a splitting e merging de serviços
- **C8** (S12): Improved time to market compensou por synergies baixas entre times e operação custosa

**Tecnologias Principais Mencionadas**:
- Spring Cloud, Eureka (S1)
- Kubernetes (S8, S9, S13)
- Docker/containers (S6, S9)
- gRPC (S9)
- 12-factor-app principles (S9)
- Cloud Foundry (S13)
- Self-Contained Systems paradigm (S10, S14)
- Stream-based architecture (S9)

## Trabalhos Relacionados Discutidos

O artigo cita e compara com os seguintes trabalhos relacionados na seção II (Related Work):

1. **Balalaie et al.** - Extraíram padrões comuns de três projetos de migração industrial
2. **Di Francesco et al.** - Consultaram 18 profissionais em atividades e desafios de migração por fase
3. **Taibi et al.** - Derivaram um framework de processo a partir de 21 entrevistas, identificando mantibilidade e escalabilidade como drivers principais
4. **Knoche et al.** - Pesquisa entre 71 participantes, analisando resultados por setor industrial
5. **Ghofrani e Lübke** - Focaram em desafios durante migração
6. **Lewis e Fowler** - Definição fundacional de Microservices (2014)
7. **Viggiato et al.** - Survey de Microservices na prática (2018)
8. **Luz et al.** - Relatório de experiência sobre adoção de microservices em três instituições governamentais brasileiras
9. **Rademacher et al.** - Desafios do design de microservices guiado por Domain-Driven Design
10. **Taibi, Lenarduzzi e Pahl** - Padrões arquiteturais para Microservices em estudo de mapeamento sistemático

Trabalhos Futuros Mencionados na Literatura:
- **Mazlami et al.** - Extração de Microservices de arquiteturas monolíticas (baseado em análise estática de código)
- **Taibi e Systä** - Framework de decomposição baseado em process mining
- **Jin et al.** - Identificação de candidatos de serviço de monólitos baseado em execution traces

## Limitações

O artigo identifica e discute as seguintes limitações:

### 1. Limitações de Amostragem

- **Método de Seleção**: Amostragem por conveniência via consultas a empresas e contatos existentes
- **Variância Temática**: Esforço foi feito para alcançar variance em ramos de indústria bem como tamanho de empresa e sistema
- **Nível de Envolvimento**: Nem todo entrevistado tinha o mesmo nível de envolvimento em todas as áreas analisadas
- **Viés de Resposta**: Embora participantes não tivessem medo de falar sobre aspectos negativos, em alguns casos podem não ter revelado sua opinião verdadeira
- **Mitigação**: Confidencialidade e anonimato garantidos

### 2. Limitações de Memória e Compreensão

- Entrevistados podem não ter se lembrado de todos detalhes
- Entrevistados podem ter mal-entendido questões
- **Mitigação**: Transcritos foram enviados aos participantes para revisão para que corrigissem suas respostas

### 3. Viés de Pesquisador

- Potencial viés de interpretação
- **Mitigação**: Todos os interviews foram moderados pelos dois primeiros autores, que também revisaram cada transcript; progresso de pesquisa foi discutido em reuniões regularmente; objetividade foi perseguida no reporting

### 4. Limitações de Generalizabilidade

- Não é possível extrapolar de 14 casos para padrões comuns (ex: uso de abordagens de decomposição)
- **Natureza do Estudo**: Como um estudo qualitativo, o foco é nas rationales dos participantes e relações dentro de casos individuais
- **Localização Geográfica**: Participantes baseados apenas na Alemanha
- **Composição de Amostra**: Maioria dos participantes trabalham para empresas de software e IT services
- **Positivo**: Todas essas empresas migraram sistemas para diferentes clientes externos, fornecendo ainda uma amostra diversa em termos de tamanhos, domínios e culturas

## Trabalhos Futuros

O artigo propõe as seguintes direções para pesquisa futura:

1. **Análise Mais Profunda de Estratégias de Migração Descobertas**
   - Pesquisa futura poderia realizar análise mais profunda das estratégias de migração descobertas para facilitar a migração de sistemas legacy monolíticos para Microservices

2. **Desenvolvimento de Métodos Focados na Indústria**
   - Pesquisadores criando métodos focados na indústria devem levar em conta os insights sobre desafios organizacionais identificados

3. **Evolução de Sistemas de Software**
   - Pesquisa futura em evolução de sistemas de software pode particularmente se beneficiar dos casos individuais apresentados

4. **Exploração de Decisões Politicamente Motivadas**
   - Investigação adicional sobre por que decisões são frequentemente politicamente motivadas em migrações de larga escala

5. **Integração com Ferramentas Acadêmicas**
   - Investigação de por que profissionais não usam ou não estão cientes de ferramentas de decomposição específicas de Microservices propostas pela academia

## Referências Principais Citadas

As 15 referências mais importantes citadas no artigo são:

1. **Sneed, H. M. and Seidl, R.** - "Softwareevolution: Erhaltung und Fortschreibung bestehender Softwaresysteme" (dpunkt.verlag, 2013) - sobre evolução de software

2. **Viggiato, M. et al.** - "Microservices in Practice: A Survey Study" (CoRR, 2018)

3. **Luz, W. et al.** - "An experience report on the adoption of microservices in three Brazilian government institutions" (SBES '18, 2018)

4. **Rademacher, F. et al.** - "Challenges of domain-driven microservice design: A model-driven perspective" (IEEE Software, vol. 35, no. 3, 2018)

5. **Taibi, D., Lenarduzzi, V., and Pahl, C.** - "Architectural Patterns for Microservices: A Systematic Mapping Study" (8th International Conference on Cloud Computing and Services Science, 2018)

6. **Soldani, J. et al.** - "The pains and gains of microservices: A Systematic grey literature review" (Journal of Systems and Software, vol. 146, 2018)

7. **Pahl, C. and Jamshidi, P.** - "Microservices: A Systematic Mapping Study" (6th International Conference on Cloud Computing and Services Science, 2016)

8. **Vural, H., Koyuncu, M., and Guney, S.** - "A Systematic Literature Review on Microservices" (ICCSA 2017, 2017)

9. **Jamshidi, P. et al.** - "Microservices: The journey so far and challenges ahead" (IEEE Software, vol. 35, no. 3, 2018)

10. **Di Francesco, P., Lago, P., and Malavolta, I.** - "Architecting with microservices: A systematic mapping study" (Journal of Systems and Software, vol. 150, 2019)

11. **Bogner, J., Fritzsch, J., Wagner, S., and Zimmermann, A.** - "Microservices in Industry: Insights into Technologies, Characteristics, and Software Quality" (ICSA-C, 2019)

12. **Beck, K. et al.** - "Manifesto for Agile Software Development" (2001)

13. **Wiggins, A.** - "The Twelve-Factor App" (2017) - princípios de design para aplicações modernas

14. **Lewis, J. and Fowler, M.** - "Microservices - a definition of this new architectural term" (2014)

15. **Mazlami, G., Cito, J., and Leitner, P.** - "Extraction of Microservices from Monolithic Software Architectures" (ICWS 2017, 2017)

## Sobre os Autores

### Jonas Fritzsch
- Afiliação: University of Stuttgart & University of Applied Sciences Reutlingen
- Email: jonas.fritzsch@informatik.uni-stuttgart.de
- Papel no estudo: Um dos dois moderadores principais das entrevistas

### Justus Bogner
- Afiliação: University of Stuttgart & University of Applied Sciences Reutlingen
- Email: justus.bogner@reutlingen-university.de
- Papel no estudo: Um dos dois moderadores principais das entrevistas

### Stefan Wagner
- Afiliação: University of Stuttgart
- Email: stefan.wagner@informatik.uni-stuttgart.de
- Expertise: Software engineering, pesquisa empírica

### Alfred Zimmermann
- Afiliação: University of Applied Sciences Reutlingen
- Email: alfred.zimmermann@reutlingen-university.de
- Expertise: Service-oriented computing, enterprise architecture

**Financiamento**: A pesquisa foi parcialmente financiada pelo Ministério de Ciência de Baden-Württemberg, Alemanha, para o Programa Doutoral "Services Computing" (http://www.services-computing.de/?lang=en)

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### Contribuição para a Área de Modernização de Sistemas Legados

Este trabalho faz contribuições significativas para a área de modernização de sistemas legados através de:

1. **Empirismo Focado na Indústria**: Enquanto a maioria dos trabalhos acadêmicos em Microservices permanece teórica, este estudo fornece evidência empírica real de 14 projetos industriais, criando uma ponte entre teoria e prática.

2. **Visão Holística**: O trabalho não se limita a aspectos técnicos, mas também aborda desafios organizacionais igualmente importantes (9 casos reportaram mudança de mentalidade como desafio principal), oferecendo uma visão mais completa do processo de migração.

3. **Destaque de Desafios Críticos Omitidos na Literatura**: 
   - A falta de expertise com tecnologias Microservices (8 casos) é um desafio subestimado na literatura
   - Desafios organizacionais (mudança de mentalidade, colaboração entre times) são frequentemente negligenciados por pesquisadores
   - Justamente 6 casos reportaram dificuldades em recrutar pessoal qualificado

4. **Padrões de Sucesso e Fracasso**:
   - Identifica que 9 dos 14 casos usaram reescrita em vez de decomposição, indicando que esse é o caminho preferido na prática
   - Documenta casos de falha (Wrong Cuts anti-pattern em 4 casos) e suas consequências
   - Mostra que apenas 3 dos 14 casos usaram Domain-Driven Design, desafiando a crença comum de que DDD é a abordagem padrão

### Relevância Específica para Mainframes

Embora o artigo não aborde mainframes explicitamente, oferece insights altamente relevantes:

1. **Sistemas de Larga Escala e Complexidade**:
   - S4 (P4): ~100 Microservices em 15 domínios, 300 desenvolvedores em 30 times - complexidade similar a mainframes
   - S6 (P7): Descrito como "huge" (enorme), business-critical, com componentes proprietários - similar a muitos mainframes
   - A estratégia em dois passos de P7 (primeiro extrair leitura, depois operações críticas) é altamente aplicável a mainframes

2. **Decomposição de Sistemas Monolíticos Complexos**:
   - P7's regra "per microservice a 4-developers team and 3 months to production" previne serviços muito fine-grained
   - A documentação extensiva foi crucial (S6) - mainframes frequentemente têm documentação similar
   - Aprendendo com criadores originais é especialmente relevante para mainframes

3. **Gerenciamento de Dados e Transações**:
   - P2's preocupação em "replace transactions by eventual consistency" é crítica para mainframes
   - S6's desafio de "providing 15 TB of data to all consumers in a timely manner" é similar aos desafios de mainframe
   - Familiarizar stakeholders com eventual consistency é um barrier significativo

4. **Migração Gradual e Operação Paralela**:
   - 5 casos implementaram operação paralela (S3, S9, S12, S13, S14)
   - Padrão Strangler foi bem-sucedido em 7 casos - altamente aplicável a mainframes
   - Permite minimizar risco de reescrita completa

### Ponte para Abordagens Modernas com IA

Este trabalho fornece uma ponte crítica para abordagens modernos com IA de várias maneiras:

1. **Identificação de Oportunidades para Automação com IA**:
   - **Problema Não Resolvido**: Nenhum dos 14 participantes estava ciente ou usado ferramentas automatizadas de refatoramento específicas de Microservices
   - **Oportunidade de IA**: Abordagens baseadas em large language models poderiam:
     - Analisar código legado para sugerir limites de serviço
     - Gerar candidatos de serviço baseado em análise de padrões
     - Auxiliar na documentação de funcionalidades para informar decomposição (como fez em S6)

2. **Tradução de Código e Compreensão Semântica**:
   - Falta de expertise foi barrier em 8 casos - LLMs poderiam gerar código Microservices a partir de monólitos
   - P3's nota sobre "vast amount of new technologies that had to be mastered" - LLMs poderiam ser tutores nessas tecnologias

3. **Análise de Dependências e Decomposição Automática**:
   - Encontrar o corte de serviço foi challenging em 8 casos
   - Abordagens com IA combinadas com process mining ou execution traces poderiam:
     - Analisar dependências de código
     - Sugerir bounded contexts automáticamente
     - Validar propostas de decomposição contra padrões conhecidos

4. **Recuperação de Conhecimento e Documentação**:
   - Documentação extensiva foi crucial em S6 - IA poderia:
     - Extrair padrões de código antigo
     - Gerar documentação automática de funcionalidades
     - Criar mappings entre código antigo e novo

5. **Mitigação de Desafios Organizacionais**:
   - Mudança de mentalidade foi o desafio principal (9 casos)
   - IA poderia suportar:
     - Geração automática de testes (mitigando medo)
     - Coach virtual para práticas de Microservices
     - Simulação de impactos de mudanças arquiteturais

6. **Insight Crítico - Ninguém Estava Usando Ferramentas Acadêmicas**:
   - Participantes não estavam cientes de abordagens acadêmicas baseadas em análise estática, process mining ou execution traces
   - **Oportunidade para LLMs**: Poderiam tornar esses métodos mais acessíveis através de interfaces naturais
   - Poderiam integrar múltiplas abordagens (análise estática + process mining + execution traces) em um único tool inteligente

## Citações-Chave

1. **Sobre o Desafio Principal de Decomposição**:
   > "Most productive and successful Microservices projects that I know are greenfield developments." (P2)
   
   Demonstra que a prática preferida quando viável é começar do zero, não decompor sistemas existentes.

2. **Sobre o Tamanho e Complexidade dos Sistemas Legados**:
   > "The best consultant on earth can't grasp what they have built over 10 years." (P7)
   
   Ilustra por que grandes sistemas legados são frequentemente reescritos em vez de decompostos - a complexidade é simplesmente muito grande.

3. **Insight Crítico sobre o Desafio Mais Importante**:
   > "From 30 years of work experience, I can assure that you get the technology right, but you have to bring the people on board" (P4)
   
   Resume o insight mais importante do estudo - desafios técnicos são menos críticos que desafios organizacionais e humanos.

4. **Sobre Mudança Organizacional e Estrutura**:
   > "People who realize that their constructed systems and achievements will become obsolete, fear to lose their position in the new world [...] the most difficult thing is to take along everybody and convince them of the new strategy." (P7)
   
   Captura a resistência humana inerente à modernização de sistemas, um fator crítico frequentemente negligenciado.

5. **Sobre a Necessidade de Colocar Pessoas Antes de Processos**:
   > "Be it Scrum, Kanban, or even Waterfall: the process doesn't matter with the right people and teams" (P8)
   
   Enfatiza que a escolha de processo ágil é menos importante que ter as pessoas certas e conseguir que trabalhem bem juntas.

---

**Conclusão Final**: Este artigo é essencial para qualquer pessoa envolvida em modernização de sistemas legados, particularmente mainframes, pois fornece uma visão baseada em experiência real sobre o que funciona, o que não funciona, e os verdadeiros barriers que as organizações enfrentam - muito além do meramente técnico. Para esforços com IA, identifica claramente as oportunidades onde machine learning e large language models poderiam agregar valor significativo, especialmente na decomposição automática, tradução de código, e na mitigação de barreiras de conhecimento e expertise.