# Legacy Information Systems: Issues and Directions

## Metadados

| Campo | Valor |
|-------|-------|
| **Autores** | Jesús Bisbal, Deirdre Lawless, Bing Wu, Jane Grimson |
| **Ano** | 1999 |
| **Tipo** | Artigo de Periódico (ART) |
| **Periódico** | IEEE Software, vol. 16, no. 5, pp. 103–111, September/October 1999 |
| **Seção** | Nuts & Bolts (editores: Karl Wiegers e Dave Card) |
| **DOI** | 10.1109/52.795108 |
| **Instituição** | Knowledge and Data Engineering Group, Department of Computer Science, Trinity College Dublin, Irlanda |
| **ISSN** | 0740-7459 |

## Palavras-chave

Legacy Information Systems, Migration, Wrapping, Redevelopment, Reengineering, Butterfly Methodology, Chicken Little Strategy, Gateway, Data Migration, Cut-over, Database Population, TempStores

## Resumo

Apresenta uma visão abrangente do problema dos Sistemas de Informação Legados (Legacy Information Systems — LIS), definidos como "qualquer sistema de informação que resiste significativamente à modificação e evolução". O artigo oferece uma taxonomia das estratégias existentes para lidar com LIS — manutenção, wrapping, migração e redesenvolvimento — e discute em profundidade as questões de migração, incluindo população de banco de dados, testes, cut-over e suporte a sistemas mission-critical. Apresenta e compara duas metodologias promissoras para migração de dados: **Chicken Little** (baseada em gateways) e **Butterfly** (gateway-free), esta última proposta pelos próprios autores.

## Contexto e Motivação

- LIS são tipicamente a **espinha dorsal do fluxo de informação** de uma organização e o principal veículo para consolidação de informações de negócios
- São **mission-critical**: sua falha pode ter impacto sério nos negócios
- Problemas recorrentes de LIS:
  - Hardware obsoleto, lento e caro de manter
  - Manutenção de software cara por falta de documentação e entendimento do sistema
  - Falta de interfaces limpas dificulta integração com outros sistemas
  - Difíceis ou impossíveis de estender
- Poucas metodologias compreensivas de migração estavam disponíveis à época
- Abordagens existentes eram muito alto nível ou nunca aplicadas na prática

## Taxonomia de Estratégias para LIS

Os autores classificam as soluções em um espectro de **evolução** a **revolução** do sistema:

### 1. Manutenção
- Parte do ciclo de vida de todo sistema
- Se o sistema pode ser mantido dentro do orçamento aceitável, geralmente não é considerado um LIS

### 2. Wrapping (Encapsulamento)
- Envolve dados, programas, aplicações e interfaces existentes com **novas interfaces**
- Componente encapsulado atua como servidor para clientes externos
- Implementação mais comum: **screen scraping** — substitui front-end de caracteres por GUI gráfica
- **Vantagens**: reutiliza componentes testados; custo relativamente baixo; alavanca investimento existente
- **Limitações**: solução de curto prazo; não resolve sobrecarregamento, funcionalidade estática, custos de manutenção; pode até **agravar** problemas de manutenção ao adicionar software funcionalmente supérfluo

### 3. Migração
- Move o LIS para um ambiente mais flexível, **retendo dados e funcionalidades** do sistema original
- **Vantagens**: maior flexibilidade, melhor compreensão do sistema, manutenção mais fácil, custos reduzidos
- **Desafios**: muito mais complexa que wrapping; busca reutilizar o máximo possível do LIS (implementação, design, especificação, requisitos)
- O sistema alvo roda em ambiente computacional diferente (linguagem diferente, arquitetura e tecnologia completamente novas)

### 4. Redesenvolvimento (Big Bang / Cold Turkey)
- Reescreve o LIS do zero com plataforma, arquitetura, ferramentas e bancos de dados modernos
- Inclui **reengenharia** (que os autores classificam como mais próxima de redesenvolvimento que de migração)
- Projetos notáveis: Renaissance (ESPRIT), framework de Tilley, abordagem de Ganti & Brayman
- **Alto risco**: tecnologia pode ficar obsoleta durante o longo processo de redesenvolvimento

### Classificação de Termos
- **Reengenharia ≠ Migração**: Os autores argumentam que reengenharia leva a reimplementação quase completa → mais próxima de redesenvolvimento
- **Migração** busca reutilizar o máximo do LIS possível, incluindo implementação, design, especificação e requisitos
- Se a maior parte do LIS deve ser descartada → é redesenvolvimento, não migração
- Reengenharia não é solução para o problema de LIS per se, mas sim uma tecnologia a ser empregada em projetos de migração ou redesenvolvimento

## Questões de Migração de LIS

### Framework Conceitual (Figura 2)
Os autores apresentam um diagrama de classificação de questões de migração organizado em:

**Lado do Sistema Legado:**
- Classificação do LIS por tipo e propriedades
- Entendimento do LIS (dados, interfaces, aplicações)
- Suporte a ferramentas para análise

**Lado do Sistema Alvo:**
- Arquitetura alvo
- Desenvolvimento do sistema
- Modelo de banco de dados (hierárquico, relacional, flat file)
- Testes

**Questões de Transição:**
- População do banco de dados (mapeamento de schema, mapeamento de dados, divisão de dados, limpeza de dados)
- Cut-over (classificação, tempo, método)
- Suporte mission-critical

### População do Banco de Dados Alvo
1. Mapeamento do esquema LIS → esquema alvo e definição das transformações
2. Mapeamento em nível de instância de dados antes da migração
3. Possibilidade de migração em etapas (fragmentos independentes de dados)
4. **Limpeza de dados** frequentemente necessária — decisão sobre método e timing (antes, durante ou após migração)

### Testes e Funcionalidade
- Até **80% do tempo** de um engenheiro de migração é gasto em testes do sistema alvo
- Dada a natureza mission-critical, saídas do sistema alvo devem ser **completamente consistentes** com as do LIS
- É desaconselhável introduzir nova funcionalidade durante o projeto de migração
- Nova funcionalidade deve ser incorporada **após** a migração inicial
- Na prática, projetos de migração frequentemente precisam adicionar funcionalidade para justificar custo e risco

### Estratégias de Cut-over
Três estratégias de transição propostas na literatura:

1. **Cut-and-run**: desliga o LIS e liga o sistema alvo → **alto risco**, sistema não testado em produção real
2. **Phased Interoperability**: cut-over em passos pequenos e incrementais; cada passo substitui alguns componentes LIS por componentes alvo → **alta complexidade**; exige modularização do LIS (difícil em sistemas monolíticos); pode aumentar risco geral por causa da complexidade inerente
3. **Parallel Operations**: LIS e sistema alvo operam simultaneamente, ambos realizando todas as operações; sistema alvo é continuamente testado; LIS aposentado quando o alvo é totalmente confiável

Na prática, a transição em um projeto específico provavelmente envolveria uma **combinação** dessas abordagens, aplicadas a diferentes componentes do LIS.

## Metodologias de Migração Detalhadas

### Chicken Little Strategy (Brodie & Stonebraker, 1995)

Interoperação entre LIS e sistema alvo via **gateway mediador** durante todo o processo de migração.

**11 passos incrementais:**
1. Analisar o LIS
2. Decompor a estrutura do LIS
3. Projetar a interface alvo
4. Projetar a aplicação alvo
5. Projetar o banco de dados alvo
6. Instalar o ambiente alvo
7. Criar e instalar gateways necessários
8. Migrar os bancos de dados legados
9. Migrar as aplicações legadas
10. Migrar as interfaces legadas
11. Cut-over para o sistema de informação alvo

**Componentes arquiteturais (Figura 4):**
- **Forward gateway**: traduz e redireciona chamadas ao serviço de banco de dados alvo; traduz resultados para uso por aplicações LIS
- **Reverse gateway**: mapeia dados alvo para o banco LIS — pode ser complexo e lento, afetando novas aplicações
- **Transaction coordinator**: intercepta requisições de atualização; identifica se referem a dados replicados em ambos os bancos; propaga atualizações via **two-phase commit protocol**
- **Mapping table**: mantém correspondências entre esquemas legado e alvo

**Vantagens:**
- Processo incremental e bem definido em etapas claras
- Permite evolução gradual do sistema

**Limitações críticas:**
- Gateways **não oferecem suporte** a gerenciamento de transações → sem garantia de consistência de dados
- Não homogeneizam diferenças estruturais e representacionais entre schemas
- Gateways são **difíceis de construir e operar**
- Resources complexos do DBMS moderno (integridade, constraints, triggers) podem não existir no BD legado
- Consistência de atualização entre sistemas de informação heterogêneos é um "desafio aberto" para pesquisadores

### Butterfly Methodology (Wu et al., 1997 — proposta dos autores)

**Premissa fundamental:** LIS deve permanecer operável durante a migração, mas **LIS e sistema alvo NÃO precisam interoperar** → elimina completamente a necessidade de gateways.

**Componentes-chave:**
- **Data Access Allocator (DAA)**: redireciona manipulações de dados do LIS; armazena resultados em data stores auxiliares (TempStores)
- **Chrysaliser**: transformador de dados que migra dados do LIS e TempStores para o sistema alvo
- **TempStores (TS1, TS2, ..., TSn+1)**: armazéns de dados auxiliares que capturam manipulações enquanto a migração está em andamento

**Processo detalhado (Figura 5):**
1. Data store do LIS é definido como **read-only** quando a migração de dados começa
2. DAA redireciona **todas** as manipulações de dados para TS1
3. Quando aplicações legadas requisitam dados, o DAA busca no data legado ou em TS1
4. Chrysaliser migra dados legados para o banco de dados alvo
5. Enquanto Chrysaliser migra TS1, manipulações são armazenadas em TS2
6. Enquanto Chrysaliser migra TS2, manipulações vão para TS3, e assim por diante
7. **Convergência**: se o Chrysaliser migra um TempStore mais rápido do que o LIS produz o próximo → tamanho dos TempStores **decresce** a cada iteração
8. Quando o último TempStore atinge um **limiar predeterminado** (tempo de migração suficientemente pequeno para não causar inconveniência) → LIS é **congelado**, último TempStore migrado, sistema alvo é ligado com consistência de dados alcançada

**Vantagens:**
- LIS acessível durante **quase toda** a migração (inativo apenas por período muito breve no final)
- **Sem gateways** → elimina toda complexidade de interoperação heterogênea
- Processo **completamente reversível** em qualquer estágio antes do cut-over — migração pode ser interrompida com segurança
- Foco centrado na migração de dados (serviço de gerenciamento de dados é identificado como chave para superar problemas de LIS)

**Limitação:**
- Desenvolvimento do sistema alvo é tratado como processo **totalmente separado** (não coberto pela metodologia)

## Comparação entre as Metodologias

| Aspecto | Chicken Little | Butterfly |
|---------|---------------|-----------|
| **Interoperação** | Sim, via gateways | Não necessária |
| **Complexidade** | Alta (gateways + coordenação) | Moderada (DAA + Chrysaliser) |
| **Consistência** | Complexa (two-phase commit) | Simples (TempStores convergentes) |
| **Disponibilidade LIS** | Contínua (via gateway) | Quase contínua (breve freeze) |
| **Reversibilidade** | Não garantida | Totalmente reversível |
| **Foco** | Sistema completo (11 passos) | Dados (migração de dados) |

## Direções Futuras Identificadas (1999)

1. **Todos os aspectos** de migração de LIS necessitam de mais estudo
2. Identificação de **diferentes tipos** de sistemas legados e desenvolvimento de processos de migração **específicos** para cada tipo
3. Desenvolvimento de **ferramentas específicas** para suportar esses processos e auxiliar engenheiros de migração em tarefas demoradas e propensas a erros
4. Necessidade de **relatos práticos** (case studies) de projetos de migração bem-sucedidos para melhor compreensão do problema legado e do processo de migração

## Referências Citadas no Artigo

1. Bennett, K. "Legacy Systems." *IEEE Software*, Jan. 1995, pp. 19–73.
2. Brodie, M. & Stonebraker, M. *Migrating Legacy Systems: Gateways, Interfaces and the Incremental Approach.* Morgan Kaufmann, 1995.
3. Tilley, S.R. & Smith, D.B. *Perspectives on Legacy System Reengineering.* SEI, Carnegie Mellon, 1996.
4. "Renaissance Project — Methods and Tools for the Evolution and Reengineering of Legacy Systems." ESPRIT Project, Lancaster University, 1997.
5. Wu, B. et al. "The Butterfly Methodology: A Gateway-Free Approach for Migrating Legacy Information Systems." *Proc. ICECCS '97*, IEEE, 1997, pp. 200–205.
6. Weiderman, N. et al. "Implications of Distributed Object Technology for Reengineering." Tech Report CMU/SEI-97-TR-005, 1997.
7. Ganti, N. & Brayman, W. *Transition of Legacy Systems to a Distributed Architecture.* Wiley, 1995.
8. Sneed, H.M. "Encapsulating Legacy Software for Use in Client/Server Systems." *Proc. 3rd WCRE*, IEEE, 1996, pp. 104–119.
9. O'Callaghan, A.J. (ed.) *Practical Experiences of Object Technology.* Stanley Thornes, 1996.
10. Aebi, D. "Data Reengineering: A Case Study." *Proc. ADBIS97*, Springer, 1997.
11. Hainaut, J.L. et al. "Database Design Recovery." *Proc. CAiSE96*, LNCS 1250, Springer, 1996, pp. 272–300.
12. Stevens, P. & Pooley, R. "Software Reengineering Patterns." *Proc. SIGSOFT'98*, ACM, 1998.
13. March, S.T. (ed.) "Special Issue on Heterogeneous Databases." *ACM Computing Surveys*, 22(3), 1990.
14. Davidson, S.B. & Kosky, A.S. "WOL: A Language for Database Transformations and Constraints." *Proc. 13th ICDE*, IEEE, 1997, pp. 55–65.
15. Kukich, K. "Techniques for Automatically Correcting Words in Text." *ACM Computer Surveys*, 24(4), 1992, pp. 377–439.
16. Beizer, B. *Software Testing Techniques.* 2nd ed., Van Nostrand Reinhold, 1990.
17. Simon, A.R. *Systems Migration — A Complete Reference.* Van Nostrand Reinhold, 1992.
18. Bell, D. & Grimson, J. *Distributed Database Systems.* Addison Wesley Longman, 1992.
19. Bisbal, J. et al. "Building Consistent Sample Databases to Support Information System Evolution and Migration." *Proc. DEXA98*, LNCS 1460, Springer, 1998, pp. 196–205.

## Sobre os Autores

- **Jesús Bisbal**: Doutorando no Dept. of Computer Science, Trinity College Dublin. Trabalhou no projeto Milestone (migração de LIS) e no projeto Synex (compartilhamento de registros de saúde da UE). Interesses: migração legada, informática em saúde, teoria de bancos de dados, data mining. BA e BAI pela Technical University of Catalonia, Espanha.
- **Deirdre Lawless**: Analista de sistemas na CIÉ (Coras Iompair Eireann — empresa estatal de transporte da Irlanda). BSc pela University College Dublin. MSc em pesquisa pelo Trinity College Dublin.
- **Bing Wu**: Lecturer no Dublin Institute of Technology. Interesses: migração legada, informática em saúde, modelagem de sistemas de informação distribuídos, bancos de dados ativos. BSc e MSc pela National University of Defence Technology (China). PhD pela University of Manchester.
- **Jane Grimson**: Professora associada e fundadora do Knowledge and Data Engineering Group, Trinity College Dublin. Co-chair do Centre for Health Informatics e Dean of Engineering and System Sciences. Fellow da Irish Computer Society, British Computer Society e Institution of Engineers of Ireland (presidenta 1999-2000). BA e BAI pelo Trinity College Dublin. MSc pela Univ. of Toronto. PhD pela Univ. of Edinburgh.

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### Contribuição Fundamental
- **Artigo seminal** na área de migração de sistemas legados — um dos mais citados da área
- Estabelece a **taxonomia canônica** (manutenção, wrapping, migração, redesenvolvimento) que permanece em uso até hoje em toda a literatura
- A definição de LIS como "sistema que resiste significativamente à modificação e evolução" é **definição de referência** amplamente adotada

### Relevância Direta para Mainframes
- Os problemas descritos (hardware obsoleto, manutenção cara, falta de interfaces limpas, falta de documentação) são **exatamente os problemas** enfrentados por sistemas mainframe COBOL/CICS/IMS/DB2
- O paper reconhece que LIS são **mission-critical** e que migração deve causar mínima disrupção — realidade central em ambientes mainframe bancários, governamentais e de seguros
- A regra de **80% do tempo em testes** é confirmada por experiências modernas de migração de mainframe
- A advertência sobre não introduzir funcionalidade nova durante migração permanece como best practice

### Ponte para Abordagens Modernas com IA
- As limitações identificadas em 1999 (falta de entendimento do sistema, necessidade de ferramentas especializadas, complexidade de mapeamento de dados) são **exatamente** os problemas que técnicas modernas de IA/LLM buscam resolver
- A **Butterfly Methodology** com sua abordagem sem gateways antecipa o paradigma moderno de migração com zero-downtime
- As estratégias de cut-over (cut-and-run, phased, parallel) continuam sendo o framework de decisão em projetos atuais de modernização de mainframe
- O gap de "ferramentas específicas para suportar migração" mencionado em 1999 está sendo preenchido por ferramentas baseadas em LLMs (XMainframe, Watsonx Code Assistant for Z, etc.)
- A necessidade de "entendimento do código legado" é agora endereçada por técnicas de engenharia reversa com IA (MDRE-LLM, análise de código com GPT)

## Citações-Chave

> "A LIS can be defined as 'any information system that significantly resists modification and evolution.'"

> "Up to 80 percent of a migration engineer's time can quite legitimately be spent testing the target system."

> "It is inadvisable to introduce new functionality to the target system during the migration project."

> "The Butterfly methodology assumes that although the LIS must remain operable throughout migration, the LIS and target system need not interoperate during the process."

> "At any stage prior to cut-over, the process is reversible and migration can be safely stopped."

> "Migration seeks to reuse as much of the LIS as possible, including implementation, design, specification, and requirements."
