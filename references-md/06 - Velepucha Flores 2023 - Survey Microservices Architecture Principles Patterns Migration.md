# A Survey on Microservices Architecture: Principles, Patterns and Migration Challenges

## Metadados

| Campo | Informação |
|-------|-----------|
| **Autores** | Victor Velepucha, Pamela Flores |
| **Ano de Publicação** | 2023 |
| **Tipo** | Artigo de Periódico (ART) |
| **Periódico** | IEEE Access |
| **Volume/Número** | Vol. 11, 2023 |
| **DOI** | 10.1109/ACCESS.2023.3305687 |
| **Data de Recepção** | 14 de julho de 2023 |
| **Data de Aceitação** | 3 de agosto de 2023 |
| **Data de Publicação** | 15 de agosto de 2023 |
| **Páginas** | 20 páginas |
| **Instituições** | Departamento de Informática y Ciencias de la Computación, Escola Politécnica Nacional (EPN), Quito, Equador |

## Palavras-chave

Microserviços, monolítico, decomposição, princípios, padrões, migração.

## Resumo

Este artigo apresenta um levantamento abrangente sobre arquitetura de microserviços, abordando princípios fundamentais, padrões de design e desafios de migração. O trabalho explora a relação entre a abordagem orientada a objetos e arquiteturas monolíticas versus arquiteturas de microserviços. Os autores realizam uma análise comparativa dos princípios propostos por especialistas em microserviços como Martin Fowler (9 princípios) e Sam Newman (7 princípios), contrastando-os com o Princípio de Ocultação de Informação de David Parnas (1972), que trata da decomposição de sistemas em módulos. O levantamento identifica um conjunto de padrões utilizados em arquitetura de microserviços, incluindo Domain-Driven Design, Service Discovery, Data-Driven Design, Backend for Frontend, Adapter Microservices, Strangler Application, Shared Data Microservice e Aggregator Microservice. Os autores documentam as vantagens e desvantagens de ambas as arquiteturas (monolítica e microserviços), apresentam estudos de caso bem-sucedidos de implementação (Amazon, Netflix, Spotify, SoundCloud, LinkedIn), analisam desafios de migração e exploram tendências futuras incluindo micro frontends, containerização, computação serverless, IoT/Edge Computing e microserviços habilitados por IA.

## Contexto e Motivação

A modernização de aplicações legadas é uma preocupação crítica para as organizações. Muitas organizações estão adotando arquitetura de microserviços como estratégia para modernizar suas aplicações monolíticas, buscando maior escalabilidade, flexibilidade e facilidade de manutenção. Segundo estudo citado (Ponce et al., 2019), **90% das aplicações monolíticas sendo migradas para microserviços foram historicamente desenvolvidas usando linguagens de programação orientadas a objetos**. 

Enquanto há trabalhos relacionados ao processo de migração, existe uma lacuna no conhecimento sobre os **princípios fundamentais que devem ser adotados na implementação de uma arquitetura de microserviços**. O artigo identifica que, até a data de publicação, não há consenso sobre como conduzir com sucesso este processo de migração. Alguns trabalhos recomendam migrar apenas se a aplicação monolítica possui muitos módulos e arquitetura complexa, enquanto outros recomendam reorganizar aplicações monolíticas pequenas em componentes sem necessidade de completa migração para microserviços. O trabalho nota que poucos estudos realizam migrações baseadas em diretrizes teóricas que guiem especificamente para arquitetura de microserviços.

## Fundamentação Teórica / Background

### Engenharia de Software
A Engenharia de Software é descrita como o estudo de metodologias e princípios usados para o desenvolvimento de sistemas computacionais. É uma disciplina formada por um conjunto de métodos, técnicas e ferramentas que inclui: elicitação de requisitos, análise, design, construção, testes funcionais e não-funcionais, deploy e manutenção.

### Fundações da Abordagem Orientada a Objetos

O artigo dedica uma seção significativa aos conceitos fundamentais que guiam a abordagem orientada a objetos:

**1. Decomposição**
- Decomposição Funcional (ou Estruturada): criar funções e subfunções que reduzem a complexidade do software através de refinamento progressivo. Baseado no princípio de "dividir para conquistar".
- Decomposição Orientada a Objetos: decompor baseado no domínio do problema identificando objetos e suas relações (mensagens). Cada objeto tem comportamentos únicos e pode resolver um problema específico.
- Constatação: em sistemas complexos, a decomposição orientada a objetos possui vantagens sobre a funcional, pois reduz complexidade e permite que um objeto seja definido através de seus atributos e comportamento, facilitando evolução.

**2. Abstração**
- Mecanismo que permite representar uma realidade complexa em termos de um modelo simplificado, suprimindo detalhes irrelevantes ou secundários.
- Em Design de Software, abstração foca na visão externa de um objeto, concentrando-se em similaridades e descartando diferenças.
- Benefício: separa o comportamento essencial de um objeto de sua implementação.

**3. Herança**
- Quando um objeto ou classe é baseado em outro objeto ou classe pai, utilizando a mesma implementação ou comportamento, alcançando reutilizabilidade e extensibilidade.
- Permite que subclasses herdem todos os comportamentos (métodos) e atributos (variáveis) da classe pai.
- Validação: Princípio de Liskov - se uma classe é estendida, qualquer classe filha deve poder ser usada sem alterar o comportamento correto do programa.

**4. Polimorfismo**
- Possibilidade de definir diferentes classes com métodos identicamente nomeados, mas que se comportam diferentemente durante execução.
- Permite enviar as mesmas mensagens sintaticamente a objetos de diferentes tipos, obtendo resultados diferentes.
- Implementado via interfaces: dois objetos que implementam a mesma interface podem ser tratados de forma idêntica.

**5. Ocultação de Informação**
- Princípio introduzido por David Parnas em 1972.
- Consiste em dois pilares:
  - a) "Permitir que módulos sejam montados novamente e substituídos sem remontagem de todo o sistema" - criar pequenos módulos exibidos independentemente como caixas pretas, sem necessidade de conhecer linguagem ou tecnologia de criação.
  - b) "Permitir que um módulo seja escrito com pouco conhecimento" - permitir mudanças internas em cada módulo sem o usuário do módulo se preocupar com implementação interna.
- Benefícios da decomposição em módulos quase-decompostos:
  - Tempos curtos de desenvolvimento
  - Flexibilidade no desenvolvimento de um sistema
  - Compreensibilidade de um sistema (entender um módulo sem entender todo o sistema)

**6. Encapsulamento**
- Mecanismo de ocultação de dados de implementação de um objeto, restringindo acesso através de métodos públicos.
- Em OOP, variáveis de instância são mantidas privadas e métodos de acesso são públicos.
- Benefício: implementação pode mudar a qualquer momento sem afetar outras partes do programa.

### Arquitetura Monolítica

Uma aplicação monolítica é aquela que possui um único executável, embora possa ser composta de um ou mais módulos, com a restrição de que estes módulos não podem ser executados independentemente. Tipicamente organizada em camadas lógicas (ex.: padrão 3-camadas com Apresentação, Negócio e Acesso a Dados), com deployment de todas as camadas feito conjuntamente como um único bloco.

**Contexto histórico**: Desenvolvidas em paradigmas estruturados ou orientado a objetos, com uso de arquitetura SOA (Arquitetura Orientada a Serviços), as aplicações monolíticas foram a alternativa principal seguida por maioria das organizações. Conforme complexidade aumenta com funcionalidades de negócio, manutenção torna-se insustentável, tornando difícil incorporar novas tecnologias em arquitetura muito rígida e padronizada.

**Características principais**:
- Base de código única implementando todos os serviços/funcionalidades
- Difícil identificar erro em aplicação monolítica grande e complexa
- Qualquer mudança pequena requer restart completo da aplicação
- Scaling apenas para toda aplicação, não para partes específicas
- Monitoramento simplificado quando pequena, mas torna-se complexo em aplicações grandes

### Arquitetura de Microserviços

Microserviço é um elemento de aplicação que pode ser executado independentemente, desenvolvido para cumprir funcionalidade de negócio específica. Não é desenvolvido baseado em camadas lógicas, possui acoplamento flexível e coesão funcional alta. Microserviços podem interagir através de sistema de mensagens.

**Termo**: Mencionado em 2014 por Martin Fowler. Interesse crescente confirmado por gráfico mostrando tendência de busca por "microservice" ao longo do tempo, com aumento significativo após 2014.

**Características principais**:
- Aplicação distribuída onde todos os módulos/elementos são microserviços executáveis independentemente
- Arquitetura de referência típica com múltiplos microserviços, mensageria e banco de dados distribuído
- Populares devido à facilidade de desenvolvimento (cada microserviço funcionalidade específica), comfort de scaling baseado em containers, facilidade de deployment em cloud computing
- Desafios: gerenciamento e monitoramento destes microserviços

**Tendências**: Foco em migração de aplicações monolíticas para microserviços e deployment em cloud computing. Trabalhos sobre automação em compilação e deployment usando ferramentas DevOps. Número de propostas para adoção de arquitetura de microserviços aumentando ao longo dos anos. Segurança em microserviços é aspecto crucial, com uso de MTLS (Mutual Transport Layer Security). Serverless e Function-as-a-Service (FaaS) são conceitos trendy. Permitem desenvolvimento de funções stateless facilmente deployáveis em cloud que escalam automaticamente baseado em demanda.

## Metodologia

O artigo não descreve uma metodologia de pesquisa formal como um estudo empírico com busca sistemática em bases de dados. Em vez disso, é caracterizado como um **levantamento baseado em revisão de literatura** (literatura review).

**Abordagem do estudo**:
- Pesquisa baseada em literatura existente para explorar fundamentos e princípios
- Análise comparativa de princípios propostos por diferentes autores (Parnas, Fowler, Newman)
- Investigação de padrões de design e princípios utilizados em microserviços
- Revisão de vantagens e desvantagens de ambas arquiteturas
- Análise de estudos de caso e histórias de sucesso relatadas na literatura por autores da academia e indústria

**Questões de pesquisa**:
- RQ1: Existem princípios que suportem a decomposição de aplicações monolíticas em direção a microserviços?
- RQ2: Quais são as vantagens e desvantagens de arquiteturas monolíticas e de microserviços?

**Estrutura de análise**: O artigo estrutura a resposta às questões de pesquisa correlacionando princípios propostos por Martin Fowler e Sam Newman (especialistas em microserviços) com o Princípio de Ocultação de Informação de David Parnas (1972).

## Principais Contribuições

### 1. Padrões de Arquitetura para Microserviços

O artigo apresenta um conjunto de padrões de design utilizados especialmente na migração de aplicações monolíticas para microserviços:

**Domain-Driven Design (DDD)**
- Conjunto de ferramentas para design e implementação de software de qualidade e alto valor tanto em parte estratégica quanto tática
- Ajuda no design de software e integração com negócio
- Desenvolve visão do sistema gerando modelo de domínio de negócio, extraindo conhecimento de funcionalidades
- Gera "casos inteligentes" (smart cases)
- Constrói linguagem comum entre desenvolvedores, arquitetos e especialistas de domínio
- Benefícios: identificação de subdomínios, identificação de funcionalidades relacionadas, identificação de funcionalidades prioritárias, dependências entre funcionalidades, chamadas a sistemas externos ou serviços third-party
- Com suporte de DDD na decomposição em pequenos microserviços que executam funcionalidade única de negócio, é possível obter microserviços com alta coesão

**Service Discovery Pattern**
- Quando microserviços são criados, geralmente uma API oferece serviços necessários para interação
- Microserviços precisam saber onde estão hospedados
- Serviços são registrados em entidade chamada Service Registry quando iniciados
- Service Registry controla todos os serviços ativos
- Para consumir serviço, busca-se instâncias disponíveis em Service Registry
- Cada serviço, ao iniciar, indica seu nome e local onde está hospedado
- Serviços enviam "sinais de vida" periodicamente (heartbeat) para Service Registry conhecer disponibilidade
- Se serviço não reporta, Service Registry assume não disponível e redireciona requisições para outras instâncias
- Padrão permite executar serviço específico sem conhecer endereço físico, usando load balancer que se baseia em Service Registry

**Data-Driven Design (D-DD)**
- Designs criados usando dados coletados de analytics de aplicação
- Permite descobrir informações importantes/relevantes de usuários
- Repensar design visual para facilitar usabilidade e acessibilidade
- Reordenar e adaptar conteúdo às necessidades do usuário
- Se aplicação foi feita com D-DD, há maior transparência ao migrar para microserviços
- Funcionalidades de negócio já separadas, há acoplamento frouxo
- Alinha com DDD em definir contexto delimitado para problema de negócio específico
- Corresponde ao princípio de single responsibility usado na criação de microserviços

**Backend for Frontend (BFF) Pattern**
- Padrão arquitetural que melhora modo como dados são obtidos entre clientes (navegador, aplicação móvel, dispositivo internet) e servidores on-premises ou Cloud
- Objetivo: desacoplar aplicações frontend da arquitetura backend
- Novo serviço adicionado não requer mudanças entre frontend e backend, apenas adaptar chamadas ao serviço BFF
- Benefício principal: isolar backend do frontend
- Vantagem: código reutilizável - todos os clientes acessam mesmo servidor BFF, menos complexidade
- Três tipos de clientes: aplicação web, aplicação móvel, aplicação externa third-party
- Possibilidade de criar um ou três API Gateways diferentes

**Adapter Microservices Pattern**
- Adapta entre API orientada a negócio usando técnicas de mensaging light ou RESTful com técnicas domain-driven como microserviço tradicional, e API legada ou serviço tradicional baseado em SOAP
- Necessário quando time de desenvolvimento não tem controle descentralizado sobre fonte de dados da aplicação
- Microserviço adapter encapsula e traduz serviços existentes em interface REST baseada em entidade
- Trata cada nova interface de entidade como microserviço
- Converte interface baseada em função (ex.: SOAP) em interface baseada em conceito de negócio
- Mudança de abordagem baseada em verbo (funcional) para abordagem baseada em substantivo (entidade)

**Strangler Application Pattern**
- Ajuda a gerenciar refactoring de aplicação monolítica em estágios
- Usa estrutura de aplicação web construída a partir de URIs (Uniform Resource Identifiers) funcionalmente atribuídas a diferentes aspectos de domínio de negócio
- Divide aplicação em diferentes domínios funcionais e substitui aqueles domínios com nova implementação baseada em microserviços, um domínio por vez
- Duas aplicações separadas que vivem juntas em mesmo espaço URI
- Novo aplicativo refatorado gradualmente substitui aplicativo original até poder desligar aplicação monolítica
- Três etapas:
  - Transform: criar novo site paralelo transformando incrementalmente
  - Coexist: dois sites, original e migrado, onde gradualmente redireciona do existente para novo site com funcionalidade implementada
  - Remove: remover funcionalidade antiga do site existente, redirecionar tráfego para longe daquela parte
- Melhor forma aplicar padrão: criar abordagem incremental para adoção de microserviços onde, se método não funciona no ambiente, há forma simples de mudar direção se necessário
- Duas formas aplicar: Refactoring backend para design de microserviços (parte interna) ou Refactoring frontend para acomodar microserviços e fazer mudanças de funcionalidade (parte externa)

**Shared Data Microservice Design Pattern**
- Padrão indica que em processo de migração de aplicação legada para microserviços, na fase de transição, considerar usar temporariamente mesmo repositório de banco de dados para migração mais suave
- Limites de funcionalidade de negócio devem ter sido claramente definidos previamente
- Apoiar-se em DDD para criar microserviços com acoplamento frouxo e coesão alta
- Importante notar que se no fim do processo de migração único repositório de banco de dados mantido, compartilhar dados em único repositório pode ser considerado anti-padrão

**Aggregator Microservice Design Pattern**
- Uma entidade é objeto distinguido primariamente por sua identidade
- Entidades são objetos em processo de modelagem com identificadores únicos
- Objetos entidade precisam ciclos bem-definidos e boa definição de relacionamento de raiz de identidade
- Bom modelo entity-relationship tem entidades bem-definidas, cada entidade conhecida com identificador específico, mas podem nunca viver independentemente
- Combinação de entidades é um agregado
- Quando grupo de entidades deve manter consistência, pode referir-se como entidades dependentes
- Deve-se saber qual é raiz do agregado pois raiz define ciclo de vida de entidades dependentes
- Para times de desenvolvimento, padrões entity e aggregate são úteis identificar conceitos específicos de negócio mapeados diretamente em microserviços
- Executar funções de negócio end-to-end
- Microserviços de negócio tendem ser stateful e tendem ter seu próprio dado em banco de dados gerenciado

**Resumo de Metodologias e Padrões**
Tabela 1 resume diferentes metodologias e padrões segundo seu propósito, cenários de uso e benefícios-chave.

### 2. Princípios Fundamentais para Criação de Microserviços

O artigo apresenta análise comparativa de princípios propostos por três autoridades:

**Princípios de Martin Fowler (9 princípios)**:
1. **Componentização via Serviços** - Criar microserviços como unidades de componente independentes deployáveis expostas como caixas pretas
2. **Organizado ao Redor de Capacidades de Negócio** - Divisão modular baseada em capacidades de negócio, não camadas técnicas
3. **Governança Descentralizada** - Microserviços autônomos com times trabalho autônomos, cada time responsável por grupo de microserviços
4. **Automação de Infraestrutura** - Usar ferramentas DevOps para automatizar merge de código-fonte (CI), deployment contínuo
5. **Design para Falha** - Quando falha ocorre, apenas este microserviço não fica disponível, resto continua operável (tolerância a falhas)
6. **Produtos não Projetos** - Criar times multifuncionais (full-stack developers) com ampla faixa de skills que não apenas construem, mas também testam, deployam, monitoram, resolvem issues em produção
7. **Smart Endpoints and Dumb Pipes** - Evitar criar microserviços muito pesados, recomendação usar mecanismos de comunicação light com HTTP messaging com REST
8. **Decentralized Data Management** - Cada microserviço gerencia/administra seu próprio dado - conecta-se a sua própria database ou storage
9. **Evolutionary Design** - Microserviço autônomo/independente pode evoluir independentemente ou ser substituído por nova implementação sem afetar serviço a consumidores

**Princípios de Sam Newman (7 princípios)**:
1. **Model Around Business Concepts** - Modelar ao redor de conceitos de negócio (similar a capacidades de negócio de Fowler)
2. **Adopt a Culture of Automation** - Adotar cultura de automação (similar a infraestrutura automação de Fowler)
3. **Hide Internal Implementation Details** - Ocultar detalhes internos de implementação
4. **Decentralize All the Things** - Descentralizar todas as coisas (mais radical que governança descentralizada de Fowler)
5. **Independently Deployable** - Independentemente deployável
6. **Isolate Failure** - Isolar falha (similar a design para falha de Fowler)
7. **Highly Observable** - Altamente observável - arquitetura de referência indica que há ferramentas monitoramento, então deve-se decidir quais ferramentas usar; várias ferramentas existem como Prometheus, Spigo, Heapster, Grafana, Trace, Sensu

**Princípios de David Parnas (2 princípios - 1972)**:
1. "Permitir que módulos sejam montados novamente e substituídos sem remontagem de todo sistema"
2. "Permitir que um módulo seja escrito com pouco conhecimento"

**Correlações entre Princípios**:
- Princípio de Parnas "Permitir montagem sem remontagem" correlaciona com "Componentização via Serviços" de Fowler e "Hide Internal Implementation Details" de Newman
- Princípio de Parnas "Permitir escrita com pouco conhecimento" correlaciona com "Organized around Business Capabilities" de Fowler e "Model Around Business Concepts" de Newman
- Fowler propõe "Governança Descentralizada" enquanto Newman é mais radical "Decentralize All the Things"
- Fowler propõe "Automação de Infraestrutura" enquanto Newman propõe "Adopt a Culture of Automation"
- Fowler propõe "Design para Falha" enquanto Newman propõe "Isolate Failure"

**Princípio Adicionalmente Mencionado**:
10. **Independently Deployable** - Devido a qualquer mudança por manutenção código ou evolução de microserviço, este é capaz de ser deployed independentemente sem afetar outros microserviços e toda aplicação. Mecanismos como Docker Swarm permitem criar novas versões como instâncias enquanto versões antigas vivem até terminar requisições.

11. **Highly Observable** - Deve-se haver ferramentas monitoramento na arquitetura de referência

**Outros Especialistas Mencionados**:
- Chris Richardson - Autor de "Microservices Patterns", guia prático para design, implementação e deployment de sistemas baseados em microserviços
- Adrian Cockcroft - Figura proeminente conhecida por advocacy e promoção de arquitetura de microserviços; papel significativo em popularizar adoção; durante tenure em Netflix foi instrumental em transformar arquitetura monolítica em altamente escalável e resiliente baseada em microserviços; enfatiza importância de construir serviços loosely coupled e independentemente deployáveis alinhados com domínios de negócio organizacionais
- Eberhard Wolff - Autor de "Microservices: Flexible Software Architecture" que fornece insights valiosos e orientação prática; introduz fundamentais arquitetura de microserviços explicando motivações; enfatiza benefícios scalabilidade, flexibilidade e autonomia que microserviços oferecem comparado a arquiteturas monolíticas tradicionais

### 3. Benefícios da Aplicação de Princípios

Tabela 3 resume benefícios dos princípios por autores:

**Strong Module Boundaries**:
- Fowler indica que microserviços reforçam trabalho modular, essencial com large development teams
- Newman enfatiza pequenos times desenvolvimento que trabalham em microserviços específicos tendem ser mais produtivos, melhor alinhamento com necessidades organizacionais, minimiza número de pessoas trabalhando em código particular, atinge "sweet spot" de tamanho time e produtividade
- Parnas refere-se poder gerenciar times desenvolvimento que trabalham em módulos específicos independentemente, desenvolvedores adquirem expertise e tornam-se mais autônomos

**Technology Diversity**:
- Fowler: cada microserviço é unidade independentemente deployável, liberdade de codificar microserviço em diferentes linguagens ou usar qualquer databases, time desenvolvedor escolhe ferramenta, linguagem e bibliotecas mais adequadas
- Newman: sistema composto múltiplas microserviços colaborativas permite flexibilidade de usar diferentes tecnologias para cada uma, em vez de abordagem mais padronizada
- Exemplo: aplicação tipo social network, interações usuários podem ser armazenadas em graph-oriented database refletindo natureza altamente interconectada social graph, publicações usuários armazenadas em document-oriented data warehouse resultando em arquitetura heterogênea
- Parnas: benefício comprender system modulo por modulo sem entender system inteiro desde início, pode ser tarefa complexa; time desenvolvimento pode especializar-se manter e adicionar funcionalidade nova em módulo específico; entender cada módulo criar microserviço para cada lógica negócio em qualquer linguagem programação

**Independent Deployment**:
- Fowler: microserviços sendo modulares e simples são mais fáceis implementar, sendo autônomos menos provável causar falhas system-wide; deployment feito de forma ágil confiando em continuous delivery reduciendo tempo entre ciclo entre ideia e software running, organizações podem responder rapidamente mudanças mercado introduzir features novas mais rápido que competitorores
- Newman: mudança em linha código em aplicação monolítica necessariamente implica relatório nova versão completa aplicação, alto impacto e risco; com microserviços, mudança pode ser feita em serviço único e deployed independentemente resto sistema, se problema ocorre, este serviço individual pode ser rapidamente isolado, rollback rápido fácil realizar; nova funcionalidade pode ser entregue clientes mais rápido, razão pela qual organizações como Amazon e Netflix escolheram usar estas arquiteturas

**Resilience**:
- Configurando ferramentas monitoramento, se uma microserviço falha, resto sistema pode continuar funcionar
- Em sistema monolítico, se um serviço falha, tudo para
- Identificar microserviços reutilizáveis permite reutilização por diferentes consumers (aplicações web, desktop, móvel)

**Scalability**:
- Microserviços sendo pequenos permite scaling apenas aqueles serviços mais em-demanda, otimizando uso hardware
- Parnas: refere-se ter flexibilidade fazer mudanças em módulo específico sem causar afetar outros módulos

**Cost Reduction**:
- Como microserviços são pequenos, custo substituição com implementação melhor ou eliminá-los é muito mais fácil
- Times desenvolvimento usando abordagens microserviços mais confortáveis completely reescrevendo microserviço ou simplesmente removê-lo quando não mais necessário, custo substituição bem pequeno

### 4. Vantagens da Arquitetura Monolítica

**Application as a Single Block**:
- Quando aplicação monolítica é pequena, desenvolvimento e deployment são mais simples por ser tratada como único bloco
- Desenvolvedor pode rastrear código-fonte end-to-end mais rapidamente, útil trabalhando em pequenos times desenvolvimento
- Monitoramento tarefa mais simples

**Ease of Code Reuse**:
- Possibilidade reutilizar parte específica código; apenas porção copiada dentro aplicação monolítica, controle sobre mudanças feitas, mais simples que fazendo mudanças em sistemas distribuídos onde poderia afetar outros consumers

### 5. Vantagens da Arquitetura de Microserviços

**Always Online**:
- Ao liberar novas versões microserviços, não necessário desativar todo sistema ou reiniciar serviço
- Com boa arquitetura microserviços, deployado em containers usando DevOps com CI/CD pode-se realizar hot deployment
- Novas requisições de novos clientes automaticamente chamam novos microserviços, enquanto microserviços existentes running quando requisições terminam ou chegam a zero desaparecem (shutdown)
- Casos falhas, apenas microserviço específica afetada, não todo sistema, resto módulos pode continuar trabalhando sem problema
- Containers têm vantagens: novo instâncias aplicação monolítica criadas questão segundos; natureza container (imutável, isolado, não depende configuração SO); provisioning segundos, serviço monitoramento automatizado e restauração, atualizações versão segundos usando container management tools
- Desafio: treinar empregados para automatizar maioria processos com ferramentas DevOps realizando CI, CD, encurtando desenvolvimento, testes e tempos entrega diferentes ambientes

**Changes Without Affecting Other Components**:
- Microserviço sendo pequeno componente que pode executar independentemente, fácil manter
- Caso bug, mais fácil navegar através código-fonte, encontrar bug e corrigir, facilitando manutenibilidade, facilidade liberar novas versões

**Audit and Monitoring**:
- Ter microserviços individuais permite colocar segurança em microserviços específicos para auditoria/monitoramento
- Mudanças em microserviços específicos incorporar mecanismos segurança possibilita otimizar custos

**Ease of Functional Testing and Error Identification**:
- Microserviços sendo independentes não impactam quando construídos com boa arquitetura microserviços
- Se uma parte falha, toda aplicação não desaba
- Usando práticas DevOps, focaram melhorar resiliência através testes automatizados
- Fazer testes parte processo build, testes constantemente rodados contra código uploaded repositório, aumentando chances encontrar e corrigir bugs código
- Tentativas melhorar resiliência: deploy novas versões pequeno grupo usuários, se tudo bem por período, nova versão deployda todos usuários; senão, retorna versão anterior até problemas resolvidos

**Self-Managed Teams**:
- Separar aplicação monolítica em microserviços traz vantagens criar times trabalho que pegam um ou mais microserviços e responsabilizam-se completamente (full ownership)
- Benefícios: modificações evolução microserviços independentemente e autonomamente; times trabalho podem estar diferentes locais geográficos trabalhar independentemente
- Times pequenos ao invés grandes traz vantagens tempos desenvolvimento entrega mais rápidos/frequentes porque times especializam-se conhecendo em detalhe funcionalidade negócio específica implementando em microserviços; cada iteração desenvolvimento, aprofundam conhecimento; experiência adquirida, pequenos times pode dar estimates desenvolvimento mais acurados; além poder fazer developments mais rápido
- Ferramentas continuous integration trazem vantagens: obter métricas qualidade código, encurtar tempos entrega, mesclar código rest time desenvolvimento de forma controlada, ter version control, traceabilidade artefatos entregues
- Microserviço independente, time desenvolvimento software pode desenvolver microserviço específica em linguagem programação diferente aproveitar algorithms bibliotecas incorporadas, tendo outras alternativas inovar, otimizar custos tempos desenvolvimento

### 6. Desvantagens da Arquitetura Monolítica

**High Maintenance Cost**:
- Problema aplicações monolíticas é custo excessivo manutenção código-fonte, especialmente quando aplicação grande e complexa
- Em sistemas monolíticos, dado seu design, pode ser desafiador manter
- Difícil identificar erro aplicações monolítica, corrigi-lo e publicar solução em ambiente teste e produção
- Sendo único bloco, se componente interno modificado e falha ocorre processo manutenção, aplicação monolítica inteira pode falhar
- Problema introduzir funcionalidade nova ao mesmo tempo pode incorporar novos erros (bugs), ao mesmo tempo suprimento testar todas funcionalidade aplicação novamente
- Qualquer mudança módulo aplicação monolítica requer restart completo aplicação, requerendo tempo realizar deployment versão atualizada

**Scalability**:
- Desvantagem escalabilidade aplicação monolítica é, enquanto pode ser escalada através servidores virtuais e load balancer, isto demanda mais recursos hardware e software, custos licensing e tempo
- Alternativa usando containers com microserviços é boa alternativa
- Desvantagem aplicação monolítica é, por exemplo, se módulo é mais usado, não possível scaling apenas este módulo mas monolítica inteira deve-se escalar, consequentemente aumentando custos
- Escalabilidade em aplicações nível servidor físico/virtual com tecnologia pode-se fazer duas formas:
  - Via WebGarden: em aplicações web com tecnologias Microsoft deployed em Internet Information Server (IIS), servidor web e seus arquivos configuração aplicação podem ser configurados para criar vários processos mesma aplicação - scaling horizontal
  - Via WebFarm: deployar aplicação web em farm servidor virtual/físico; para alta disponibilidade, load balancer pode ser configurado aplicação sempre disponível - scaling vertical
  - Tendência atual: scalabilidade usando containers com tecnologia Docker, novos instâncias aplicação monolítica criadas questão segundos; vantagens: aplicação em container, natureza container (imutável, isolado, não depende configuração SO), múltiplas vantagens como provisioning segundos, serviço monitoramento automatizado restauração, atualizações versão segundos usando container management tools

**Lock-In Language**:
- Aplicações monolíticas geralmente locked (lock-in) ser programadas com única linguagem programação
- Flexibilidade microserviços é cada microserviço pode ser programado linguagem programação diferente
- Porém large software factories, apesar flexibilidade cada microserviço, seja programada qualquer linguagem, devido padronização, treinamento programmers, learning curve, facilidade manutenção corrigir erros ou adicionar funcionalidade nova, recomenda-se padronizar usar única linguagem programação desenvolvimento softwares grandes complexos

### 7. Desvantagens da Arquitetura de Microserviços

**High Learning Curve**:
- Desvantagem criar aplicação sob arquitetura microserviços é alta learning curve desta nova arquitetura
- Vai mão mão com mudança organizacional formar times autônomos que criem novos microserviços, possivelmente em linguagem programação nova, enquanto usando novas ferramentas automatizar compilação, deployment e monitoramento
- Alta possibilidade que treinamento será necessário entender como deployar containerizados microserviços cloud computing
- Porém uma vez esta learning curve é superada, desenvolver microserviços será bem mais rápido que trabalhando em aplicação monolítica

**Lack of Experience from the Development Team**:
- Desvantagem é organização quando começa incorporação nova arquitetura, como microserviços, não sabe se serão bem-sucedidos devido fatores como experiência limitada time desenvolvimento trabalhando com esta nova arquitetura
- Buchgeher et al. (2010) em Case Study indica migração projeto levou oito meses superar learning curve trabalhar com microserviços
- Para pequena empresa é mais fácil organizar e formar times trabalho baseado em produtos, não roles, enquanto em large organizations devido tamanho time desenvolvimento silos formados entre áreas e billing scheme para serviços fornecidos mudança organizacional é mais complexa

**Network Overhead**:
- Microserviços caracterizadas fazer mais chamadas funções implementadas, causando delays comunicação entre microserviços e network overheads
- Necessário analisar arquitetura rede e possivelmente implementar mudanças nível arquitetura
- Otimizações devem ser consideradas nível programação poder fazer chamadas assíncronas, parallel processing balancear network overheads
- Aumento microserviços, embora em containers, pode levar aumento infraestrutura dado subida número microserviços, custoso manter
- Em processo migração monolítica para SOA arquitetura depois microserviços, desafios principais decomposição monolítica para pequenas e independentes módulos foi grande descoberta desafio

**Data Duplication**:
- Como arquitetura microserviços recomenda cada microserviço ter sua própria database, será necessário duplicar dados nos diferentes novos databases criados
- Vai requerer mecanismos programação adicionais garantir consistência dados, aumentando complexidade devido alguins serviços serão mais difíceis orquestrar, dado aumento número microserviços
- Novas serviços devem ser desenvolvidas como mecanismos compensatórios (reversos) uso sistema transação distribuída não recomendado
- Como cada microserviço isola funcionalidade única negócio, testar aplicação inteira aumenta complexidade vai levar mais tempo encontrar e corrigir bugs com nova arquitetura microserviços
- Trabalhar com microserviços sem automação seria erro grave, então usar ferramentas DevOps automatizar integração código, compilação e deployments é obrigatório

**Increase in Complexity**:
- Ter muitos microserviços consumindo-os from Front End quando tentando identificar erro através traceabilidade pode ser complexo requer muitas horas procurando bug, razão qual pode também ser caro

## Avaliação / Resultados

### Resposta às Questões de Pesquisa

**RQ1: Existem princípios que suportem a decomposição de aplicações monolíticas em direção a microserviços?**

Com resposta confirmativa, o artigo demonstra que há três conjuntos de princípios:
1. **David Parnas (1972)**: "Permitir que módulos sejam montados novamente e substituídos..." e "Permitir que um módulo seja escrito com pouco conhecimento"
2. **Martin Fowler**: 9 princípios incluindo Componentização via Serviços, Organizado ao Redor de Capacidades de Negócio, Produtos não Projetos, Smart endpoints and dumb pipes, Governança Descentralizada, Decentralized Data Management, Infraestrutura Automação, Design para Falha, Evolutionary Design
3. **Sam Newman**: 7 princípios incluindo Model Around Business Concepts, Adopt a Culture of Automation, Hide Internal Implementation Details, Decentralize All the Things, Independently Deployable, Isolate Failure, Highly Observable

O artigo demonstra correlações entre principles de todos os três autores.

**RQ2: Quais são as vantagens e desvantagens de arquiteturas monolíticas e de microserviços?**

Tabela 4 apresenta análise comparativa com múltiplas vantagens e desvantagens para ambas arquiteturas.

**Conclusão das Análises**:
- Arquitetura monolítica não é escolha ruim quando aplicação é pequena
- Se aplicação cresceu em complexidade ao longo anos e time desenvolvimento passa mais tempo corrigindo bugs que incorporando funcionalidade negócio nova, é necessário fazer mudança em direção arquitetura microserviços
- Mudança arquitetura envolve não apenas quebrar aplicação em pequenos componentes mas sim contar com princípios engenharia software e princípios e padrões relacionados microserviços realizar boa decomposição aplicação monolítica em direção arquitetura microserviços
- Evoluindo para esta arquitetura trará vantagens curto e longo prazo: poder usar tecnologia estado-da-arte, fazer uso cloud computing com custos otimizados, fazer entregas tempos curtos, evolução e substituição microserviços com impacto mínimo aplicação completa

### Pesquisa Acadêmica vs Indústria

O artigo cita estudo de Francesco et al. que mostra:
- 2015: **23 publicações** relacionadas microserviços identificadas
- 2016: número **dobrou para 41** publicações
- Momento da pesquisa: número continua aumentar
- **estudos acadêmicos representam quatro vezes mais que estudos conduzidos pela indústria**

Enquanto organizações aumentaram experiências migrações para microserviços, espera-se ter mais informações referência sobre como realizar processo com sucesso, pois ainda há muitos desafios a enderece

### Tendências de Microserviços Hoje

**Menção Explícita da Empresa Spotify (2005)**: Em conferência 2005, Spotify indicou como criam microserviços demostrando benefícios usar microserviços ao invés aplicações monolíticas. Com estilo arquitetura microserviços, conseguiram ter menos dependências entre componentes produto. Mencionam que em organizações formaram vários times autônomos que são livres criar manter microserviços; cada time é dono da microserviço.

## Trabalhos Relacionados Discutidos

O artigo discute múltiplos trabalhos relacionados apresentando histórias sucesso migração e estudos de caso:

### Histórias de Sucesso de Implementação

**Netflix**
- Inicialmente aplicação monolítica para aluguel filme DVD
- Reinventou-se formando pequenos times trabalho responsáveis criando microserviços específicas
- Enquanto Netflix engineers transformavam aplicação monolítica em arquitetura microserviços, estabeleceram várias best practices:
  - Cada serviço deve ter seu próprio repositório database (denormalizaram sua database)
  - Se microserviço era muito grande, tinha ser dividida em vários microserviços
  - Usar containers
  - Liberaram muitas ferramentas criadas para criar microserviços como Open Source Software

**Amazon**
- 2002: reinventou-se porque por mandato, todos times trabalho tinham expor seus dados e funcionalidade negócio através serviços, sendo esta única forma comunicação
- Atingiu arquitetura SOA
- Deu liberdade ferramentas com qual criavam serviços
- Later estas serviços continuaram sua evolução em direção microserviços
- Transformação Amazon: o que era plataforma vender e enviar livros tornar-se uma primeiras plataformas venda qualquer artigo internet, além oferecendo infraestrutura completa cloud que qualquer empresa pode reutilizar sua infraestrutura deployar microserviços Amazon cloud

**LinkedIn**
- Sucesso microserviços (mencionado mas sem detalhe específico)

**SoundCloud**
- Produto que artistas podem compartilhar trabalho, colaborar criação tracks ser descoberto pela indústria
- Começou com Monolithic architecture
- Descobriram desvantagens como problemas escalabilidade passava muito tempo solving errors ao invés incorporando funcionalidade nova
- Decidiram adotar arquitetura microserviços seguindo processo transformação incremental
- Conforme necessário refactor ou adicionar nova funcionalidade, ao invés fazendo em monolith system, criavam novo microserviço, assim incrementalmente eliminavam funções from main monolith application
- Benefício principal perceberam usando arquitetura microserviços é conseguiram criar e liberar Nova funcionalidade em short cycles

### Estudos de Caso de Migração

**Buchgeher et al. (Small Software Development Company)**
- Estudo de caso em pequena empresa desenvolvimento software
- Migração monolítica sample analysis application de labs para arquitetura microserviços
- Relevante porque realizaram migração baseada lista princípios microserviços relataram experiência
- Para sucesso nesta migração, tiveram fazer adaptações estrutura organizacional asumir custos iniciais altos pessoa-hora criando primeiros microserviços devido learning desta nova arquitetura microserviços, além aprender incorporar novas tecnologias como uso ferramentas automação DevOps ferramentas monitoramento microserviços
- Pequena organização com arquitetura monolítica style seria reestruturada em direção microserviços conforme Figura 14

**Balalaie et al. (SSaaS Application)**
- Relataram experiência migração aplicação monolítica chamada SSaaS em direção arquitetura microserviços seu deployment em cloud computing
- Motivador realizar migração: tentaram incorporar novo módulo chat aplicação realizaram que este serviço tinha ser reutilizável, com automated deployment e com scalability capabilities
- Realizaram que refactoring sua aplicação current em arquitetura microserviços poderia atender este requerimento
- Como relatório experiência, destacam que aconselhável realizar migração incremental, contar com mecanismos automatizar processo entrega usando continuous integration usar Containers deployment
- Além disso indicam migração arquitetura monolítica para A microserviços arquitectura acarreta complexidades novas como handling nova tecnologia, padronizando uso diferentes linguagens programação, reutilizando componentes como Netflix OSS (Open-Source Software) que já existem para não começar do zero

**Bucciarone et al. (Banking Application)**
- Relatou experiência migração aplicação banking que tinha arquitetura monolítica em direção arquitetura microserviços
- Indicam que processo migração fizeram implementando uma funcionalidade por vez
- Identificação funcionalidades negócio foi realizado através conversas com especialistas negócio; desta forma funcionalidades negócio que deveriam ser isoladas em cada serviço foram facilmente identificadas
- Embora no início alguns microserviços criados tinham mais de uma funcionalidade, porém conforme mais conhecimento negócio era adquirido conseguiram dividir e isolar cada funcionalidade negócio em cada microserviço
- Nesta experiência, também menciona uso tecnologias recentes como uso containers, ferramentas automação integração contínua deployment
- Quando há número maior microserviços, tempo leva compilar é transparente mais rápido
- Relataram que ter aplicação monolítica com componentes grandes, difícil separar em pequenos módulos devido acoplamento alto entre componentes e responsabilidades sobrepostas
- Realizaram primeiros microserviços foram bem definidos quando realizaram que tinham loose coupling
- Resultado migração revelou que arquitetura foi simplificada como cada componente teve responsabilidade clara bem-definida

**Luz et al. (3 Public Institutions - Brazil)**
- Outro relatório experiência migração aplicações monolíticas para microserviços realizada 3 instituições públicas
- Relatório indica benefícios migração aplicação monolítica para microserviços
- Motivadores levaram migração para microserviços incluem falta liberdade times desenvolvimento quando incorporando novas tecnologias, duplicação código copiando componentes rígidos
- Para realizar este processo primeiro realizaram auto-observation depois survey com questões fechadas cujo propósito era entender consequências migração para microserviços
- Entre vantagens obtidas, times desenvolvimento agora adotaram DevOps para continuous delivery realizando vários deployments um dia do que previamente realizavam uma deployment por semana
- Outra vantagem obtida foi melhoria em motivação times desenvolvimento pois com esta adoção microserviços, times desenvolvimento poderiam agora organizar-se em grupos fazer desenvolvimento independente grupos microserviços, ter liberdade usar novas ferramentas tecnologias
- Deployment também poderia-se fazer independentemente para cada microserviço
- Scalability on demand independentemente foi outro benefício
- Finalmente, outro benefício foi poder implementar entregar pequenas peças software (microserviços) em short periods of time

## Limitações

O artigo não apresenta uma seção explícita de limitações. Porém, análise implícita sugere:

1. **Escopo de estudos de caso**: Os estudos casos apresentados são principalmente de grandes empresas (Amazon, Netflix, Spotify) e poucas de pequenas organizações
2. **Foco em revisão de literatura**: Não é estudo empírico formal com coleta sistemática dados de processo migração, portanto baseado primariamente em relatórios existentes
3. **Foco em princípios e padrões**: Enquanto artigo apresenta padrões de design mencionados literatura, não discute profundamente todas ferramentas e frameworks disponíveis para suportar migração
4. **Não há discussão de segurança em profundidade**: Embora mencionem MTLS e autenticação, segurança microserviços não é foco principal do artigo
5. **Aspectos financeiros limitados**: Discussão de custo-benefício migração é superficial; impacto financeiro real não é quantificado detalhadamente

## Trabalhos Futuros

O artigo propõe como trabalho futuro:

1. **Experimentar com migração prática**: Experimentação com migração aplicação monolítica real em direção arquitetura microserviços aplicando princípios e padrões identificados neste artigo

Além disso, artigo identifica várias direções futuras para o campo microscervices:

### Direções Futuras Identificadas no Campo

**Micro Frontends**
- Representam futuro desenvolvimento frontend, nos próximos anos mais desenvolvedores usarão micro frontends
- Mais mais empresas adotando esta arquitetura pois conforme arquiteturas microserviços tornam-se mais complexas, micro frontends podem ajudar melhorar manutenibilidade escalabilidade destas aplicações
- Dividindo large-scale web applications em menores, independentes frontends agora chamado micro frontends
- Cada micro frontend, que pode ser designed e deployed independentemente, é responsável aspecto certo interface usuários
- Como micro frontends individuais podem ser mudados sem afetar aplicação completa, torna mais simples gerenciar e expandir large-scale online applications, obtendo mesmos benefícios microserviços como escalabilidade melhorada, manutenibilidade, flexibilidade
- Micro frontends podem ser integrados com outras tecnologias, como microserviços, serverless computing e artificial intelligence; isto permitirá desenvolvedores construir aplicações ainda mais poderosas sofisticadas

**Containerization Evolution**
- Microserviços podem rodar em lightweight, isolated environments graças containers
- Soluções container orchestration como Kubernetes aumentaram considerável popularidade
- Deployment manutenção microserviços deve tornar-se mais fácil future due developments tecnologia containerização e ferramentas orchestration

**Serverless Computing and Cloud-Native Architecture**
- Serverless computing microserviços provavelmente progressivamente integrados, abrindo porta deployment approaches mais eficientes escaláveis
- Desenvolvedores podem concentrar-se completamente em construir código microserviços individuais graças arquiteturas serverless que abstraem preocupações relacionadas infraestrutura
- Future microserviços com cloud-native architecture parecem ter promissor future altamente
- Ambos microserviços cloud-native architecture crescendo em popularidade, oferecem variedade vantagens que podem ajudar organizações construir aplicações mais escaláveis, flexíveis manuteníveis

**IoT and Edge Computing**
- IoT e microserviços ambos têm bright future
- Microserviços tornarão mais crucial architectural pattern desenvolvendo aplicações IoT conforme IoT expande
- Escaláveis, adaptáveis, secure IoT applications podem ser criadas usando microserviços
- Edge computing será essencial processando dados mais perto source conforme IoT dispositivos continuarem multiplicando
- Deployando microserviços em edge, é possível fornecer distributed processing lower latency
- Com esta strategy, reliance em centralized cloud resources pode ser reduzida reaction times aumentadas

**AI-Enabled Microservices**
- Future microserviços em relação IA (Artificial Intelligence) hold potencial significativo
- Microserviços que são AI-enabled podem usar capacidades IA melhorar sua funcionalidade
- AI algorithms podem ser integrados em microserviços para enable intelligent decision-making, predictive analytics, natural language processing, computer vision outras AI-driven tasks
- Microserviços podem ter acesso cutting-edge capabilities através desta integracao, enabling-os oferecer services inteligentes adaptáveis

## Referências Principais Citadas (15 principais)

1. Dragoni, N., Giallorenzo, S., Lafuente, A. L., et al. (2017). "Microservices: Yesterday, today, and tomorrow," in Present and Ulterior Software Engineering. Springer.

2. Lewis, J.; Fowler, M. (2014). "Microservices: A definition of this new architectural term," MartinFowler.com.

3. Thönes, J. (2015). "Microservices," IEEE Software.

4. Villamizar, M., Garcés, O., Castro, H., et al. (2015). "Evaluating the monolithic and the microservice architecture pattern to deploy web applications in the cloud," in Proc. 10th Colombian Computing Conference (CCC).

5. Kalske, M., Mäkitalo, N.; Mikkonen, T. (2017). "Challenges when moving from monolith to microservice architecture," in Proc. Int. Conference Web Engineering.

6. Taibi, D.; Lenarduzzi, V.; Pahl, C. (2017). "Processes, motivations, and issues for migrating to microservices architectures: An empirical investigation," IEEE Cloud Computing.

7. Furda, A., Fidge, C., Zimmermann, O., et al. (2018). "Migrating enterprise legacy source code to microservices: On multitenancy, statefulness, and data consistency," IEEE Software.

8. Balalaie, A.; Heydarnoori, A.; Jamshidi, P. (2015). "Migrating to cloud-native architectures using microservices: An experience report," in Proc. European Conference Service-Oriented Cloud Computing.

9. Buchgeher, G., Winterer, M., Weinreich, R., et al. (2017). "Microservices in a small development organization," in Proc. European Conference Software Architecture.

10. Parnas, D. L. (1972). "On the criteria to be used in decomposing systems into modules," Communications of the ACM.

11. Booch, G.; Maksimchuk, R. A.; Engle, M. W. (2008). "Object-oriented analysis and design with applications," ACM SIGSOFT Software Engineering Notes.

12. Newman, S. (2015). "Building Microservices: Designing Fine-Grained Systems," O'Reilly Media.

13. Richardson, C. (2019). "Microservices Patterns: With Examples in Java," Manning Publications.

14. Taibi, D.; Systä, K. (2019). "A decomposition and metric-based evaluation framework for microservices," arXiv.

15. Francesco, P. D.; Malavolta, I.; Lago, P. (2017). "Research on architecting microservices: Trends, focus, and potential for industrial adoption," in Proc. IEEE International Conference Software Architecture (ICSA).

## Sobre os Autores

### Victor Velepucha

- **Nascimento**: Equador, 1976
- **Formação Educacional**:
  - Grau em Sistemas de Computação: Escola Politécnica Nacional (EPN), Quito, Equador, 2003
  - Mestrado em Gestão de Projetos: Universidad de las Fuerzas Armadas (ESPE), 2012
  - Doutorado em Andamento: Sistemas Informáticos
- **Experiência Profissional**: Desde 2003 trabalhando área engenharia sistemas como:
  - Programador
  - Arquiteto de software
  - Gerente de projetos
  - Principalmente em empresas setor bancário e finanças
- **Interesses de Pesquisa**:
  - Desenvolvimento software com diferentes tecnologias
  - Estudo sobre diferentes estilos arquiteturas
  - Cloud computing
  - Continuous delivery
  - DevOps
  - Microserviços

### Pamela Flores

- **Formação Educacional**:
  - Grau em Engenharia de Sistemas Computacionais: Escola Politécnica Nacional (EPN), 2005
  - Mestrado em Tecnologias da Informação: Universidad Politécnica de Madrid (UPM), 2011
  - Doutorado em Software e Sistemas: Universidad Politécnica de Madrid (UPM), 2016
- **Posição Atual**: Professora na Escola Politécnica Nacional (EPN)
- **Responsabilidades Administrativas**:
  - Coordenou Programa Doutorado em Informática durante três anos
  - Coordena o Mestrado em Software na EPN
- **Área de Pesquisa**:
  - Abordagem orientada a objetos
  - Pesquisa qualitativa em ciência computação

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### Contribuição do Artigo

Este artigo contribui significativamente para campo moderação de sistemas legados ao fornecer:

1. **Framework Teórico Sólido**: Apresenta correlação entre princípios fundamentais decomposição de módulos (Parnas, 1972) com modern microservices principles (Fowler, Newman), fornecendo base teórica robusta para guiar migrações de sistemas legados

2. **Padrões de Design Aplicáveis**: Documenta 8 padrões específicos (DDD, Service Discovery, BFF, etc.) que podem ser diretamente aplicados em migração de sistemas legados para arquiteturas modernizadas

3. **Análise Comparativa Detalhada**: Oferece análise profunda vantagens/desvantagens entre arquiteturas monolíticas e microserviços, ajudando organizações tomar decisões informadas sobre estratégias modernização

4. **Estudos de Caso Documentados**: Apresenta múltiplos exemplos implementação sucesso (Netflix, Amazon, Spotify, LinkedIn) e estudos caso de migração que servem como referências práticas

5. **Identificação de Desafios Reais**: Documenta especificamente desafios encontrados em migrações reais como falta experiência desenvolvimento, overhead rede, duplicação dados, aumento complexidade

### Relevância para Mainframes

A relevância especializada para modernização de mainframes/sistemas legados é particularmente forte em vários aspectos:

**1. Decomposição de Sistemas Rígidos**
- Mainframes tipicamente implementam aplicações monolíticas altamente acopladas
- Princípios de Parnas sobre decomposição modular e ocultação informação são diretamente aplicáveis à tarefa quebrar sistemas mainframe em componentes independentes reutilizáveis
- DDD mencionado no artigo é particularmente relevante para identificar beneficiários de negócio em aplicações mainframe legacy

**2. Migração Incremental (Strangler Pattern)**
- Padrão Strangler Application descrito é especialmente apropriado sistemas legacy implementados mainframe
- Permite refactoring gradual mantendo system rodando enquanto novo system substitui funcionalidades antigo
- Abordagem incremental reduz risco falha completa system durante migração

**3. Preservação de Data em Contexto Legacy**
- Shared Data Microservice Design Pattern descrito é crítico para migrações mainframe
- Mainframes frequentemente gerenciam bases dados extremamente complexas decades-old
- Padrão permite manter base dados legada während gradualmente migrando services nova arquitetura

**4. Escalabilidade sob Demanda**
- Um dos principais problemas sistemas mainframe é dificuldade escalar funcionalidades específicas
- Migrando para microserviços permite scaling apenas serviços mais demandados
- Isto pode resultar em redução significativa custos operacionais

**5. Resolução do "Big Bang" Problem**
- Arquitetura monolítica mainframe tipicamente tem "big bang" deployment problem
- Padrões mencionados (especialmente BFF e Service Discovery) permitem deployment independente, habilitando continuous delivery que não possível em mainframes tradicionais

### Ponte para IA (Futuro)

O artigo estabelece ponte importante em direção integração IA em sistemas modernizados:

**1. Arquitetura Pronta para IA**
- Direções futuras mencionadas especificamente "AI-Enabled Microservices"
- Microserviços decompostos segundo princípios este artigo são arquitetura ideal para integração serviços IA
- Cada microserviço pode consumir APIs IA (NLP, ML, computer vision) sem afetar outras partes sistema

**2. Integração de Capacidades Analíticas**
- Systems modernizados baseados microserviços podem integrar engines IA/ML para:
  - Decisões inteligentes automatizadas
  - Análise preditiva
  - Processamento linguagem natural (para sistemas mainframe com interfaces legadas)
  - Visão computador (para digitalizando processos legados)

**3. Preparação para Edge Computing e IoT**
- Artigo identifica IoT e Edge Computing como futuro arquiteturas microserviços
- Sistemas legados desconectados de IoT/edge landscape
- Modernização via microserviços prepara sistemas integração futura com ecosistemas IoT

**4. Continuous Learning e Adaptation**
- IA-enabled microservices podem fornecer capacidades de aprendizado contínuo aplicações
- Systems mainframe legacy caracterizadas por atualizações infrequentes
- Arquitetura microservices descrita permite deploy frequente novos modelos IA melhorias

**5. Automação Inteligente de Migrações**
- LLMs (Large Language Models) mencionados como ferramentas análise e aplicação em engenharia reversa de software
- Padrões decomposição descrito neste artigo podem ser automatizados por ferramentas IA para:
  - Análise automática código legacy
  - Sugestões decomposição automática
  - Geração code novo serviços
  - Tradução código legacy para novas linguagens/plataformas via IA

## Citações-Chave

1. **Sobre Microserviços como Tendência**:
   "Microservices architecture is a new trend embraced by many organizations as a way to modernize their legacy applications."
   
2. **Sobre Lacuna de Conhecimento**:
   "Although there is work related to the migration process, there is a gap in the body of knowledge related to the principles they should adopt when implementing a microservices architecture."

3. **Sobre Decomposição como Fundamento**:
   "Decomposition in software consists of dividing a complex system into parts that are easier to understand, program, and maintain over time."

4. **Sobre Princípio de Parnas (Fundamental)**:
   "The principle of Information Hiding consists of: a) 'Allow modules to be reassembled and replaced without reassembly of the whole system', which refers to create small modules and that by design, they are displayed and exposed independently in such a way that they are like a black box, without having to know what language or technology they are created with."

5. **Sobre Relevância Atual**:
   "The current trends are focused on the migration of monolithic applications to microservices and their deployment in cloud computing."

---

**Data da Resumo**: 23 de março de 2026
**Versão**: 1.0 (Completa conforme solicitado com detalhe máximo)