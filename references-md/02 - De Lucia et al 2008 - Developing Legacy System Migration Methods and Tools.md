# Developing Legacy System Migration Methods and Tools for Technology Transfer

## Metadados

| Campo | Valor |
|-------|-------|
| **Autores** | Andrea De Lucia, Rita Francese, Giuseppe Scanniello, Genoveffa Tortora |
| **Ano** | 2008 |
| **Tipo** | Artigo de Periódico (ART) |
| **Periódico** | Software: Practice and Experience (Wiley), vol. 38, no. 13, pp. 1333–1364 |
| **DOI** | 10.1002/spe.870 |
| **Publicado Online** | 26 de fevereiro de 2008 |
| **Instituições** | Dipartimento di Matematica e Informatica, University of Salerno, Itália; Dipartimento di Matematica e Informatica, University of Basilicata, Itália |
| **Financiamento** | Projeto METAMORPHOS (PRIN-2006-2006098097, MiUR); Projeto TOCAI (FIRB 2005) |
| **Parceiro Industrial** | MTSys s.r.l. (pequena empresa italiana de software) |

## Palavras-chave

Legacy Systems, Migration to the Web, Reengineering, Technology Transfer, COBOL, Wrapping, Middleware, MELIS, Eclipse Plug-in, ACUCOBOL-GT

## Resumo

Apresenta resultados de um projeto de transferência tecnológica em cooperação entre a Universidade de Salerno e uma pequena empresa de software italiana (MTSys s.r.l.). O objetivo é desenvolver e transferir tecnologia de migração para o parceiro industrial, habilitando-o a migrar **sistemas legados COBOL monolíticos multi-usuário** para uma **arquitetura Web multi-tier**. A avaliação dos sistemas legados revelou nível muito baixo de decomposabilidade, com código spaghetti e fluxo de controle e acessos ao banco de dados embutidos nas descrições de interface do usuário. A estratégia de migração adotada é incremental, baseada em: (1) reengenharia da interface usando tecnologia Web, (2) transformação de programas interativos em batch, e (3) wrapping dos programas legados. Um plug-in Eclipse chamado **MELIS** (Migration Environment for Legacy Information Systems) foi desenvolvido para suportar todo o processo.

## Contexto e Sistema Legado Analisado

### Perfil da Empresa Parceira
- Empresa italiana de software com **30 anos** de desenvolvimento e manutenção de pacotes de software orientados a negócios
- Evolução histórica: COBOL para minicomputadores (1970s) → Micro Focus COBOL para MS-DOS (1980s) → ACUCOBOL para MS-DOS (1990s) → ACUCOBOL-GT para Windows (final dos 1990s)
- Necessidade de migrar para Web para manter competitividade no mercado global

### Sistema Legado Principal (Payroll/RH)
- **Idade**: ~30 anos (primeira release em 1978)
- **Função**: Gestão de folha de pagamento, impostos, previdência social e relações trabalhistas
- **Linguagem**: ACUCOBOL-GT
- **Arquitetura**: Multi-usuário, two-tier client-server (apresentação + aplicação no cliente; banco centralizado VSAM no servidor)

### Estatísticas do Sistema (Tabela III)

| Métrica | Valor |
|---------|-------|
| Número de arquivos | 2.875 |
| Número de programas | 569 |
| Total LOCs | 613.081 |
| Total CALLs | 5.355 |
| Total READs | 4.755 |
| Total WRITEs | 5.082 |
| Total RE-WRITEs | 635 |
| Total GOTOs | 32.544 (>5% do total de LOCs!) |
| Programas com SCREEN SECTIONs | 376 (66%) |
| Número de SCREEN SECTIONs | 474 |
| Total DISPLAYs | 4.991 |
| Total ACCEPTs | 1.272 |
| Total BEFORE clauses | 3.416 |
| Total AFTER clauses | 6.487 |
| Variáveis globais | 110 |

### Problemas Identificados na Avaliação
1. **Nível muito baixo de decomposabilidade** — lógica de apresentação não separada da lógica de aplicação e acesso a dados
2. **Código spaghetti** — uso extensivo de GOTOs (>32.500 em todo o sistema)
3. **Controle de fluxo embutido em SCREEN SECTIONs** — cláusulas BEFORE e AFTER executam procedimentos que acessam banco de dados e alteram lógica de aplicação diretamente na camada de apresentação
4. **Documentação inexistente** — desenvolvedores originais não mais disponíveis
5. **Ferramentas de análise para ACUCOBOL-GT inexistentes** — ferramentas de mercado não suportavam o dialeto

### Classificação de Decomposabilidade (Brodie & Stonebraker)
- **Decomposável**: UI, lógica de aplicação e BD são separáveis
- **Semi-decomposável**: UI separada, mas lógica e BD acoplados
- **Não-decomposável**: Todos inseparáveis ← **caso do sistema analisado**

## Revisão da Literatura (Trabalhos Relacionados)

### Técnicas de Wrapping

**Black-box wrapping:**
- Lin et al. (2004): Reuso de software Windows como objetos CORBA — redirect de I/O e geração de interface CORBA-IDL
- Bovenzi et al. (2003): Wrapping de UIs character-based para Web usando XML/XSLT e STDs (State Transition Diagrams)
- Goedicke & Zdun: Abordagem baseada em padrões para wrapping como entidades black-box
- **Limitação**: Não suporta migração incremental — componente não pode ser personalizado ou adaptado

**White-box wrapping:**
- Sneed (2001): Automação completa do wrapping; batch programs processam XML-documents; online programs transformados em subprogramas data-driven
- Sneed (2003): Extensão para reuso de componentes legados em SOA
- Aversano et al. (2003): Integração COBOL em infraestrutura Web — sistema semi-decomposável
- Bodhuin et al. (2003): Migração de sistemas COBOL decomposáveis para arquitetura MVC usando slicing; conversão para Java via PERCobol
- Solução comercial: IBM WebSphere Studio Enterprise Developer — desenvolvimento de aplicações Struts-based que acessam programas COBOL rodando em CICS

### Diferencial do Trabalho
- Foco em sistemas **não-decomposáveis** (caso mais difícil)
- Wrapping no **nível de apresentação** (não de aplicação)
- Middleware genérico reutilizável para qualquer sistema legado
- Ferramenta integrada (MELIS) cobrindo todo o processo

## Metodologia de Migração

### Estratégia Geral
Migração incremental baseada em três pilares:
1. **Reengenharia da interface** usando tecnologia Web (JSP, Servlets, JavaBeans)
2. **Transformação de programas interativos em batch** (remoção de operações DISPLAY/ACCEPT)
3. **Wrapping dos programas legados** com middleware de comunicação

### Arquitetura Alvo (Figura 1 - Deployment Diagram)

```
[Web Browser] --HTTPS--> [GUI Deliverer (Servlets/Beans)] --> [Reengineered GUI (JSP)]
                                    |
                               [SOAP/RMI]
                                    |
                           [Middleware (DLL/Delphi)]
                                    |
                     [Wrapped Legacy System (ACUCOBOL-GT batch)]
                                    |
                           [Banco de Dados VSAM]
```

**Componentes:**
- **Reengineered GUI**: JSP pages substituindo SCREEN SECTIONs originais
- **GUI Deliverer**: Servlets e Beans para controle lógico da Web UI e acesso ao Wrapped Legacy System
- **Middleware**: DLL em Delphi; comunicação via memória compartilhada e semáforos; interface JNI para Java; SOAP para acesso remoto
- **Wrapped Legacy System**: Programas COBOL transformados em batch

### Interface do Middleware

**Interface para o programa COBOL wrappado (Tabela I):**

| Função | Descrição |
|--------|-----------|
| `Cblwait` | Suspende execução do legado até Middleware retornar valor |
| `CblClearSharedMemory` | Remove dados da memória compartilhada |
| `CblSetSharedMemory` | Escreve dados (nome da variável + valor) na memória compartilhada |
| `CblGetSharedMemory` | Lê dados da memória compartilhada vindos da Web UI |
| `displayCobol` | Simula operação DISPLAY (envia nome do programa, screen name, tipo) |
| `CblExit` | Encerra comunicação entre programa wrappado e Web UI |

**Interface para o GUI Deliverer (Tabela II):**

| Método | Descrição |
|--------|-----------|
| `startCobol(session)` | Inicia o Wrapped Legacy System |
| `Sync(session)` | Coloca UI em estado de espera até Middleware retornar controle |
| `CreateSharedMem(session)` | Cria memória compartilhada para comunicação |
| `SetSharedMem(session, content)` | Escreve dados na memória compartilhada |
| `GetSharedMem(session)` | Lê dados da memória compartilhada (pares variável-valor + nome do SCREEN SECTION) |
| `Exit(session)` | Encerra comunicação |

## O Processo de Migração (4 Fases)

### Fase 1: Pré-processamento
- Parser ACUCOBOL-GT transforma SCREEN SECTIONs em arquivo XML hierárquico
- Primeiro nível: nomes dos SCREEN SECTIONs
- Segundo nível: objetos gráficos (labels, entry fields, buttons) com cláusulas BEFORE/AFTER
- Classificação automática de cláusulas BEFORE/AFTER:
  - **Operações de verificação de formato** → podem migrar para o cliente (javascript)
  - **Acessos ao BD ou lógica de aplicação** → devem permanecer no servidor (wrappado)

### Fase 2: Wrapping
**Três passos:**
1. **Declaração de variáveis**: MELIS adiciona automaticamente à WORKING STORAGE SECTION variáveis para cada objeto gráfico
2. **Inicialização e sincronização**: MELIS insere automaticamente código COBOL para inicializar comunicação com Middleware (análise de data flow)
3. **Substituição de DISPLAY/ACCEPT**: MELIS comenta operações DISPLAY/ACCEPT e substitui por chamadas a seções COBOL que encapsulam comunicação com Middleware

**Tratamento de cláusulas BEFORE/AFTER:**
- BEFORE com acesso a BD → procedimentos executados **antes** de `displayCobol`
- AFTER sem impacto em outros campos → agrupados e processados **após** accept
- AFTER que afetam outros campos → dependências analisadas manualmente pelo engenheiro; pode requerer mudança na sequência de interação

### Fase 3: GUI-Reengineering
- MELIS gera automaticamente todos os componentes do padrão **MVC**:
  - **JSP page** (Reengineered GUI) substituindo cada SCREEN SECTION
  - **JavaBean** com campos correspondentes a todos os entry fields
  - **2 Servlets**: um para sincronização com Middleware, outro para troca de dados
  - **2 Servlets adicionais**: start do Wrapped Legacy System e seleção de UI a exibir
- CSS para look and feel customizável
- Look and feel preservado (exigência da empresa parceira para não alterar hábitos dos usuários)
- Compatível com **dispositivos móveis** (testado em iPAQ com Opera Mobile e IE Mobile)

### Fase 4: Integração e Implantação
- Recompilação do código wrappado com compilador ACUCOBOL-GT integrado ao MELIS
- Deploy dos componentes Web no servidor (Tomcat)
- Deploy do programa wrappado no nó de serviço
- Testes de regressão para equivalência funcional
- MELIS **não provê suporte automático** para derivação de casos de teste

## Ferramenta MELIS (Migration Environment for Legacy Information Systems)
- **Plataforma**: Eclipse plug-in
- **Funcionalidades**: suporte a todas as 4 fases do processo de migração
- **Parser integrado**: ACUCOBOL-GT
- **Compilador integrado**: ACUCOBOL-GT
- **Coloração de código**: background colors diferenciados para PERFORM/READ/WRITE (server-side) vs. validações (client-side)
- **Sugestão de código**: Suggestion Code window com scripts javascript padrão reutilizáveis
- **Web container**: Tomcat integrado via Eclipse Web Tool Platform
- **Extensível**: Arquitetura baseada em Eclipse permite futuras extensões pela empresa parceira

## Avaliação — Projeto Piloto

### Subsistemas Selecionados

| Subsistema | Função | LOCs | READs | WRITEs | GOTOs | CALLs | SCREEN SECTIONs | BEFOREs | AFTERs |
|------------|--------|------|-------|--------|-------|-------|-----------------|---------|--------|
| **GST000** (Gestão de Fornecedores) | Supplier management | 6.691 | 12 | 4 | 89 | 127 | 6 | 26 | 41 |
| **GST001** (Cadastro de Usuários) | User registry | 13.779 | 27 | 3 | 223 | 498 | 10 | 111 | 112 |

### Resultados de LOC (Tabela VII)

| Métrica | GST000 | GST001 |
|---------|--------|--------|
| LOCs originais | 8.268 | 18.789 |
| LOCs adicionados pelo MELIS | 1.447 | 4.601 |
| LOCs adicionados manualmente | 130 (8,2%) | 389 (7,7%) |

**Codificação manual necessária apenas** quando procedimentos de AFTER clauses afetavam valores de outros entry fields no mesmo SCREEN SECTION, e para tratamento de eventos de tabs.

### Distribuição de Esforço (Tabela X — person/hours)

| Fase | GST000 | GST001 |
|------|--------|--------|
| Compreensão + Pré-processamento | 19h | 26h |
| Wrapping | 10h | 16h |
| GUI-Reengineering | 5h | 9h |
| Integração e Deploy | 5h | 7h |
| **Total** | **39h** | **58h** |

**Observação**: A maior parte do esforço concentra-se na **compreensão do sistema legado** e no **wrapping** — as fases mais dependentes de entendimento humano.

### Migração de BEFORE/AFTER Clauses

**GST000 (Tabela VIII):** 
- BEFORE: 100% mantidos no servidor (acessos a BD)
- AFTER: 27 migrados para cliente (javascript) + 14 no servidor

**GST001 (Tabela IX):**
- BEFORE: 100% mantidos no servidor
- AFTER: 73 migrados para cliente + 39 no servidor

**Padrão**: Cláusulas BEFORE **nunca** migradas ao cliente (sempre envolvem queries ao BD); AFTER parcialmente migrável (validações de formato → cliente; lógica de negócio → servidor).

### Performance — Tempos de Resposta (segundos)

**GST000 (Tabela XI — médias):**

| Operação | Sistema Original | Sistema Migrado |
|----------|-----------------|-----------------|
| Display | 0,31s | **0,02s** |
| Accept | 0,22s | **0,08s** |

**GST001 (Tabela XII — médias):**

| Operação | Sistema Original | Sistema Migrado |
|----------|-----------------|-----------------|
| Display | 0,40s | **0,02s** |
| Accept | 0,30s | **0,09s** |

**Melhoria significativa**: Display ~15-20x mais rápido; Accept ~2,5-3x mais rápido. Motivo: engine gráfico do ACUCOBOL-GT mais lento que renderização Web.

## Lições Aprendidas e Transferência Tecnológica

1. **Equipes mistas** são essenciais: pesquisador acadêmico (expertise Web/migração) + profissional da empresa (conhecimento do negócio legado)
2. **Motivação para migrar** vem dos **usuários finais**, não da empresa de software (empresas são conservadoras — agem quando forçadas)
3. **Não tentar redesenvolver o sistema perfeito** — o objetivo é migrar para Web alterando o mínimo possível; reestruturação e migração de BD são objetivos separados e futuros
4. **Transferência em duas fases**: (1) treinamento on-the-job com projetos piloto; (2) treinamento em tecnologias do MELIS e envolvimento em sub-projetos de evolução
5. **Respeitar as tecnologias familiares** da empresa parceira (ex: Delphi para middleware, JSP para Web — exigências do parceiro)

## Trabalhos Futuros Identificados

- Técnicas de **balanceamento de carga** para distribuir entre nós computacionais
- **Migração de dados VSAM para bancos relacionais**
- Separação do código de acesso a dados da lógica de aplicação
- Melhoria do suporte para **compreensão do sistema legado** no MELIS
- Melhoria da **usabilidade** com funcionalidades de detecção e correção de bugs
- Extensão do MELIS para **outros dialetos COBOL** (relativamente simples para PCs com Windows) e **outras plataformas** (mais complexo)

## Referências Principais Citadas

1. Pigoski, T.M. *Practical Software Maintenance.* Wiley, 1997.
2. Bennett, K. et al. "Decision model for legacy systems." *IEE Proceedings Software*, 146(3), 1999.
3. De Lucia, A. et al. "A decisional framework for legacy system management." *Proc. ICSM*, 2001.
4. Sneed, H.M. "Planning the reengineering of legacy systems." *IEEE Software*, 12(1), 1995.
5. Aversano, L. et al. "Migrating legacy system to the Web: A BPR oriented approach." In *Advances in SW Maintenance*, 2003.
6. Brodie, M.L. & Stonebraker, M. *Migrating Legacy Systems.* Morgan Kaufmann, 1995.
7. Sneed, H.M. "Wrapping legacy COBOL programs behind an XML-interface." *Proc. WCRE*, 2001.
8. Bodhuin, T. et al. "Migrating COBOL systems to the Web." *Proc. CSMR*, 2003.
9. Wu, B. et al. "The Butterfly Methodology." *Proc. ICECCS '97*, 1997.
10. Canfora, G. et al. "Decomposing legacy programs: First step towards client-server." *JSS*, 2000.

## Sobre os Autores

- **Andrea De Lucia**: Professor, University of Salerno. Especialista em manutenção e evolução de software, engenharia reversa, e traceability.
- **Rita Francese**: Pesquisadora, University of Salerno. Especialista em engenharia de software Web.
- **Giuseppe Scanniello**: Professor, University of Basilicata. Especialista em compreensão de programas e engenharia de software empírica.
- **Genoveffa Tortora**: Professora, University of Salerno. Especialista em linguagens visuais e interação humano-computador.

## Relevância para Modernização de Mainframes/Sistemas Legados com IA

### Contribuição como Estudo de Caso Real
- Um dos **poucos artigos** que documentam em detalhe um projeto real de migração COBOL → Web com avaliação quantitativa
- O sistema analisado (613K LOCs, 30 anos, código spaghetti) é **representativo** de sistemas mainframe COBOL encontrados na prática
- As métricas coletadas (LOCs, esforço em horas, performance) servem como **baseline** para comparação com abordagens modernas baseadas em IA

### Problemas que IA Pode Resolver
- **Compreensão do sistema**: 49-45% do esforço total gasto em compreensão + pré-processamento — LLMs podem acelerar drasticamente
- **Classificação de BEFORE/AFTER clauses**: decisão manual sobre migrar para cliente ou servidor poderia ser automatizada com IA
- **Geração da interface Web**: a geração de JSP/Servlets/Beans já era parcialmente automatizada por MELIS — LLMs podem tornar completamente automática
- **7,7-8,2% de codificação manual**: os cenários que exigiam intervenção manual (dependências entre campos, tratamento de eventos) são candidatos ideais para assistência de LLM

### Relevância Arquitetural
- A **arquitetura middleware** proposta antecipa o padrão API Gateway de microsserviços modernos
- O conceito de **wrapping na camada de apresentação** é análogo ao que ferramentas modernas de AI fazem com screen scraping inteligente
- A estratégia de **manter o sistema legado operando** durante migração (wrapping + middleware) é consistente com a Butterfly Methodology de Bisbal et al. (1999) e com práticas atuais

### Métricas de Referência

| Insight | Valor |
|---------|-------|
| Esforço para migrar subsistema pequeno (6.7K LOC) | 39 person-hours |
| Esforço para migrar subsistema médio (13.8K LOC) | 58 person-hours |
| % de código gerado automaticamente | ~92% |
| Melhoria em tempo de display | 15-20x |
| % de BEFORE clauses migrável para cliente | 0% (sempre BD) |
| % de AFTER clauses migrável para cliente | ~55-65% |

## Citações-Chave

> "The assessment of the legacy systems revealed a very low level of decomposability, due to the fact that the presentation logic was not separated from the application logic and data access logic."

> "It is the fault of researchers that they feel tempted to change everything necessary to create the perfect system. We managed to avoid that temptation in this project and restricted ourselves to the essential."

> "It is mostly the end users who wish to introduce new technologies. The software houses themselves are more conservative. They act only when they are forced to."

> "Changing a running system is always associated with risks. Therefore, the owner of that system wishes to change as least as possible in order to reach the primary goal."
