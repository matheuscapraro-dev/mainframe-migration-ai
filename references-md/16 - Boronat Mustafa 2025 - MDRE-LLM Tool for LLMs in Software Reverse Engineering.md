# MDRE-LLM: A Tool for Analyzing and Applying LLMs in Software Reverse Engineering

## 1. Metadados

| Campo | Valor |
|---|---|
| Título | MDRE-LLM: A Tool for Analyzing and Applying LLMs in Software Reverse Engineering |
| Autores | Artur Boronat, Jawad Mustafa |
| Ano | 2025 |
| Publicação | 2025 IEEE International Conference on Software Analysis, Evolution and Reengineering (SANER) |
| Tipo | Artigo de Conferência (Conference Paper) |
| DOI | 10.1109/SANER64311.2025.00090 |
| ISBN | 979-8-3315-3510-0/25/$31.00 |
| Páginas | 850-854 (5 páginas) |
| Instituições | School of Computing and Mathematical Sciences, University of Leicester, Leicester, UK |
| Disponibilidade | https://zenodo.org/uploads/14072106 |

## 2. Palavras-chave

- Reverse Engineering (Engenharia Reversa)
- Domain Model Recovery (Recuperação de Modelo de Domínio)
- Large Language Models (Modelos de Linguagem Grande)
- Model-Driven Reverse Engineering (MDRE)
- Retrieval-Augmented Generation (RAG)
- Legacy Systems (Sistemas Legados)
- UML Class Diagrams (Diagramas de Classe UML)
- Software Comprehension (Compreensão de Software)
- ANTLR
- Ecore/EMF

## 3. Resumo (300-500 palavras em português)

O artigo apresenta MDRE-LLM, uma ferramenta inovadora que integra Modelos de Linguagem Grande (LLMs) com técnicas tradicionais de Model-Driven Reverse Engineering (MDRE) para automatizar e potencializar a recuperação de modelos de domínio a partir do código-fonte. A compreensão e manutenção de sistemas de software complexos frequentemente exigem a extração de abstrações de alto nível, como modelos de domínio, a partir do código-fonte, tarefa que é intensiva em recursos, especialmente em grandes bases de código em evolução.

A ferramenta aborda desafios significativos no campo da engenharia reversa, particularmente na análise de sistemas legados com documentação mínima ou insuficiente, na compreensão rápida de bases de código de grande escala e na validação do desempenho de LLMs em tarefas de engenharia reversa. MDRE-LLM implementa uma arquitetura modular composta por quatro componentes principais: Java Retrieval (para pré-processamento de projetos Java), LLM-Based Recoverer (núcleo do sistema para geração de modelos pré-domínio), Model Validator (para garantir conformidade com meta-modelo intermediário), e EMF Projector (para tradução para formato Ecore).

Um diferencial importante da ferramenta é sua implementação de três estratégias de granularidade para balancear precisão e eficiência computacional: (1) CLASS, que processa arquivos Java inteiros em uma única requisição ao LLM; (2) COARSE, que agrupa elementos como campos e assinaturas de métodos; e (3) FINE, que processa elementos individuais para maior granularidade e precisão. A integração de técnicas Retrieval-Augmented Generation (RAG) permite mapear construtos de código a modelos de domínio, recuperando contexto relevante da base de código e mitigando problemas como alucinações de dados.

A ferramenta inclui uma interface amigável implementada em Streamlit para configuração de parâmetros de extração, visualização de diagramas UML gerados e seleção de projetos. Dado que uma característica crítica é a validação de resultados, MDRE-LLM incorpora um método baseline procedural determinístico utilizando ANTLR para comparação sistemática contra os modelos gerados por LLM, permitindo avaliação empírica usando métricas como precisão, recall e Weighted Class Complexity (WCC).

Os testes realizados em 12 projetos Java diversos utilizando dois LLMs (GPT-4o-mini e Gemini 1.5-flash) demonstraram que a estratégia FINE apresentou a mais alta precisão (F1-score de 0,935, WCC de 0,929), enquanto a estratégia CLASS teve menor fidelidade em bases de código maiores e interconectadas (F1-score de 0,811, WCC de 0,803). O método baseline procedural alcançou precisão média de 94,75%, recall de 95,35%, F1-score de 94,95% e proporção WCC de 98,32% quando testado em 79 modelos Ecore diversos.

## 4. Contexto e Motivação (200-400 palavras)

A compreensão e manutenção de sistemas de software complexos representam uma das tarefas mais intensivas em recursos no ciclo de vida do software, especialmente em grandes bases de código em evolução. O desafio fundamental reside na recuperação de abstrações de alto nível, como modelos de domínio, a partir do código-fonte em baixo nível.

Sistemas legados frequentemente sofrem de documentação incompleta ou inexistente, dificultando a compreensão de sua arquitetura e design. Além disso, sistemas modernos de grande escala requerem ferramentas escaláveis para tarefas como onboarding de desenvolvedores e validação arquitetural. Ferramentas tradicionais de MDRE dependem fortemente de análise sintática estática, frequentemente falhando em capturar relacionamentos semânticos cruciais para compreensão de sistemas complexos.

A Model-Driven Reverse Engineering emergiu como um paradigma poderoso para extrair modelos conceituais como diagramas de classe UML do código-fonte existente. Contudo, métodos convencionais apresentam limitações significativas: requerem intervenção manual substancial, lutam para capturar conceitos abstratos e possuem dificuldades de escalabilidade.

Recentemente, Modelos de Linguagem Grande treinados em vastos corpora de código e texto demostraram capacidade de compreender semântica de código e geração de código. Essa capacidade apresenta oportunidades promissoras para aprimorar processos MDRE, aproveitando LLMs para realizar tarefas que tradicionalmente requerem intuição humana ou estão além do alcance de abordagens algorítmicas.

Entretanto, a aplicação de LLMs a tarefas MDRE apresenta desafios únicos. Estes modelos frequentemente produzem alucinações, combatem com abstrações arquiteturais em larga escala e requerem mecanismos efetivos para ancorar suas saídas no código de entrada. Técnicas de Retrieval-Augmented Generation (RAG) oferecem uma abordagem promissora, integrando fontes de conhecimento externo durante a geração para melhorar precisão e mitigar alucinações, justificando o desenvolvimento de MDRE-LLM como uma solução sistemática nesta convergência entre MDRE tradicional e capacidades modernas de LLM.

## 5. Fundamentação Teórica (300-500 palavras)

MDRE-LLM baseia-se em três pilares teóricos fundamentais: Model-Driven Reverse Engineering, Modelos de Linguagem Grande e Retrieval-Augmented Generation.

**Model-Driven Reverse Engineering (MDRE):** O MDRE emerge como paradigma poderoso para extrair modelos conceituais de bases de código legadas, facilitando compreensão e evolução de software. Um modelo de domínio é uma abstração de alto nível que captura as entidades-chave, relacionamentos e regras de um domínio de problema, facilitando compreensão compartilhada e guiando desenvolvimento de sistema. Essas abstrações são críticas para compreensão de programa, análise arquitetural e tarefas de evolução de software. Contudo, ferramentas MDRE tradicionais dependem de análise estática, lutam para capturar conceitos abstratos e requerem intervenção manual significativa.

**Modelos de Linguagem Grande (LLMs):** LLMs como GPT-4 e Gemini, treinados em vastos corpora de código e texto, demostraram notável capacidade de compreender semântica de código e gerar código funcional. Brown et al. (2020) demonstraram que Language Models são "Few-Shot Learners", capacitados a realizar tarefas diversas com mínimo de exemplos. Essa capacidade representa oportunidade promissora para aprimorar processos MDRE, especialmente em capturar abstração semântica que métodos estáticos não conseguem.

**Retrieval-Augmented Generation (RAG):** RAG representa abordagem que integra fontes de conhecimento externo durante o processo de geração, mitigando limitações fundamentais de LLMs. Conforme documentado na literatura, LLMs apresentam problemas críticos como alucinações (geração de informações factualmente incorretas), dificuldades com conhecimento "long-tail" e falta de ancoramento em dados de entrada específicos. RAG aborda estes desafios recuperando contexto relevante (como anotações, comentários inline, ou relacionamentos de classe) da base de código de entrada e fornecendo-o como informação adicional para o LLM, garantindo que as saídas sejam grounded em código-fonte real.

**Meta-modelagem Intermediária:** MDRE-LLM utiliza meta-modelo intermediário que unifica entradas em formato padronizado alinhado com expectativas de domínio. Este meta-modelo captura construtos de orientação a objetos-chave (classes, atributos, referências, métodos, anotações) e normaliza dados extraídos de diferentes fontes, facilitando processamento consistente.

**Estratégias de Granularidade:** Diferentemente de abordagens monolíticas, MDRE-LLM implementa três estratégias de granularidade (CLASS, COARSE, FINE) que permitem explorar trade-offs entre precisão e eficiência computacional. Esta abordagem multi-estratégia reconhece que diferentes contextos de use case requerem diferentes trade-offs: sistemas legados pequenos podem beneficiar do processamento granular fino (FINE) para máxima precisão, enquanto sistemas grandes podem requerer estratégias de granularidade grosseira (COARSE) para viabilidade computacional.

## 6. Metodologia (300-500 palavras)

MDRE-LLM implementa uma abordagem metodológica estruturada composta de cinco etapas principais: pré-processamento Java, recuperação baseada em LLM com RAG, validação de modelo, projeção EMF e comparação/avaliação.

**Etapa 1 - Java Retrieval (Pré-processamento):** O sistema emprega framework ANTLR para parsear arquivos-fonte e gerar Abstract Syntax Tree (AST). Através da traversal do AST, o sistema identifica construtos de orientação a objetos-chave: classes, atributos, referências, métodos e anotações. Estes construtos são normalizados convertendo-os para formato padronizado alinhado com meta-modelo de domínio, unificando convenções de nomenclatura, resolvendo ambiguidades e garantindo estruturas de dados consistentes para compatibilidade com prompts LLM e validação. Metadados adicionais como comentários inline e anotações são preservados para prover contexto para inferência semântica pelo LLM.

**Etapa 2 - LLM-Based Recovery com RAG:** O LLM-Based Recoverer é componente central responsável por gerar pré-modelos de domínio a partir do código Java processado. Integra recuperação de contexto com geração para garantir precisão e minimizar alucinações. Utiliza prompts tailored para construtos específicos, guiando o LLM no mapeamento de elementos de código a entidades de domínio estruturadas. RAG é integrado para mapear construtos de código a modelos de domínio, recuperando contexto relevante (documentação de classe, anotações, relacionamentos) da base de código de entrada. O sistema implementa três estratégias de granularidade: CLASS (processa arquivos Java inteiros em prompt único), COARSE (agrupa atributos e métodos para análise mais focada) e FINE (processa elementos individuais para máxima granularidade).

**Etapa 3 - Model Validator e Repair:** O pré-modelo de domínio gerado pelo LLM-Based Recoverer é validado contra meta-modelo intermediário, identificando e resolvendo inconsistências. Validação inclui detecção de classes indefinidas, classificações incorretas atributo-référencia, opostos desalinhados em associações bidirecionais e violações de restrições multiplicidade, tipos de dados e relacionamentos. Validador emprega heurísticas baseadas em regras para reparar automaticamente muitas inconsistências, como substituição de elementos indefinidos com placeholders, resolução de associações desalinhadas e conversão automática atributo-para-referência.

**Etapa 4 - EMF Projector:** Modelo validado é traduzido para formato Ecore usando EMF Projector. Ecore é standard meta-modelagem amplamente adotado no Eclipse Modeling Framework (EMF), permitindo integração seamless com tarefas downstream como transformações de modelo, validação e visualização.

**Etapa 5 - Comparison e Evaluation Framework:** Sistema avalia acurácia e confiabilidade de modelos recuperados através de validação de duas fases. Primeira, baseline procedural custom implementado usando ANTLR traverse determinístico do AST extraindo elementos estruturais como ground truth confiável. Segunda, modelos são comparados usando métricas estruturais e semânticas configuráveis (precisão, recall, F1-score, TF-IDF cosine distance, Weighted Class Complexity).

## 7. Principais Contribuições

MDRE-LLM apresenta contribuições significativas em diversas dimensões:

1. **Primeira Ferramenta MDRE Integrada com RAG-Enhanced LLMs:** Esta é a primeira ferramenta MDRE conhecida que aplica LLMs aprimorados com RAG para recuperação de modelo de domínio, oferecendo ambiente de trabalho para estudar modelos de linguagem para automatizar tarefas de engenharia reversa.

2. **Abordagem Multi-Granularidade:** Implementação de três estratégias de granularidade (CLASS, COARSE, FINE) permite exploração sistemática de trade-offs entre precisão e eficiência computacional, possibilitando adaptação a diferentes contextos de use case.

3. **Framework de Validação Determinístico:** Integração de método baseline procedural usando ANTLR fornece ground truth confiável e reproduzível, permitindo avaliação sistemática de saídas geradas por LLM.

4. **Suite Completa de Métricas de Avaliação:** Implementação de múltiplas métricas inclui precisão estrutural (precision, recall, F1-score), similaridade semântica (TF-IDF cosine distance) e complexidade (Weighted Class Complexity), fornecendo compreensão multidimensional de fidelidade de modelo.

5. **Interface Amigável e Visualização:** Interface Streamlit oferece maneira acessível de configurar processo de recuperação, visualizar comparações lado-a-lado, e interpretar resultados através de representações gráficas como diagramas Venn.

6. **Suporte para Múltiplos LLMs:** Arquitetura extensível permite suporte a diferentes provedores de LLM (GPT, Gemini) com possibilidade de extensão a novos modelos.

7. **Aplicação em Educação e Pesquisa:** Ferramenta fornece plataforma para avaliação sistemática de técnicas de engenharia reversa, promovendo experimentação estruturada e colaboração em contextos acadêmicos e de pesquisa.

## 8. Resultados e Avaliação (500+ palavras, tabelas, métricas)

### Validação do Método Baseline Procedural

A ferramenta foi inicialmente validada através de inspeção manual do método baseline procedural para garantir correção e alinhamento com expectativas de domínio. O método procedural foi testado aplicando-o a projetos Java gerados a partir de 79 modelos Ecore diversos no dataset ModelSet. Os resultados demonstram alta confiabilidade como ground truth:

| Métrica | Valor |
|---|---|
| Precisão Média | 94,75% |
| Recall Médio | 95,35% |
| F1-Score Médio | 94,95% |
| Proporção WCC | 98,32% |

Estes resultados indicam que o método baseline captura estrutura do código-fonte com alto nível de fidelidade, validando sua adequação como referência para comparação com modelos gerados por LLM.

### Testes Principales em Projetos Reais

MDRE-LLM foi testado em 12 projetos Java diversos de complexidade variada:
- Aplicação JavaFX
- Projeto API
- Aplicação Android
- E outros projetos reais

Foram comparados dois LLMs principais:
- GPT-4o-mini-2024-07-18
- Gemini-1.5-flash

### Análise de Estratégias de Granularidade

A avaliação sistemática das três estratégias de granularidade revelou patterns importantes:

**FINE Strategy (Processamento Granular Fino):**
- F1-Score: 0,935
- WCC Ratio: 0,929
- Fidelidade: Máxima
- Características: Preserva máximo detalhe estrutural e semântico; processa cada elemento código individualmente; superior em capturar nuances semânticas de atributos, referências e operações
- Trade-off: Requer maior número de requisições LLM, aumentando custos computacionais

**COARSE Strategy (Processamento Granular Médio):**
- Fidelidade: Intermediária
- Características: Agrupa elementos como campos e assinaturas de métodos; balanço entre precisão e eficiência
- Aplicabilidade: Adequado para sistemas de tamanho médio onde balance entre precisão e custo é crítico

**CLASS Strategy (Processamento Granular Grosseiro):**
- F1-Score: 0,811
- WCC Ratio: 0,803
- Fidelidade: Menor em bases de código interconectadas
- Características: Processa arquivos Java inteiros em prompt único; máxima eficiência computacional; adequado para casos simples
- Limitação: Em sistemas maiores e interconectados, tendência a overlooking de detalhes finos

### Comparação Entre Modelos de LLM

A avaliação comparativa entre GPT-4o-mini e Gemini 1.5-flash revelou:

**GPT-4o-mini-2024-07-18:**
- Precisão: Superior
- Recall: Superior
- Trade-off: Tempo de processamento mais longo
- Aplicabilidade: Sistemas onde máxima acurácia é prioritária

**Gemini-1.5-flash:**
- Precisão: Ligeiramente inferior a GPT-4o-mini
- Eficiência: Superior (tempo processamento menor)
- Aplicabilidade: Sistemas onde eficiência computacional é prioritária

### Visualizações e Artefatos de Comparação

A ferramenta gera visualizações detalhadas comparando modelos LLM-recovered versus baseline:

- **Diagramas UML lado-a-lado:** Permitindo comparação visual rápida de estruturas
- **Diagramas Venn de Diferenças:** Verde indica alucinações (elementos inferidos não presentes no código); vermelho indica omissões (elementos esperados faltantes)
- **Relatórios de Métricas:** Downloadáveis contendo detalhamento completo de comparação
- **Logs Detalhados:** Tracking de tokens entrada/saída, tempo processamento e custos associados

### Identificação de Padrões de Erro

Análise dos resultados permitiu identificação de padrões sistemáticos de erro:

**Alucinações Frequentes:**
- LLMs tendems a inferir padrões comum em bases de código similares mesmo quando não presentes no projeto específico
- Em projetos com documentação rica (comentários, anotações), tendência de alucinação aumenta

**Omissões Frequentes:**
- Elementos em linguagem não-padrão ou utilizando padrões pouco convencionais
- Métodos getter/setter gerados automaticamente ou via frameworks (como Lombok) frequentemente omitidos

**Impacto de Contexto:**
- Conforme contexto de código (comentários, anotações) aumenta, fidelidade geral melhora
- Documentação inline melhora significativamente recuperação em estratégias COARSE e FINE

## 9. Trabalhos Relacionados (200-400 palavras)

A área de Model-Driven Reverse Engineering possui história estabelecida com várias abordagens e ferramentas significativas.

**Model-Driven Reverse Engineering Tradicional:** Raibulet et al. identificam desafios-chave em ferramentas MDRE existentes, particularmente automação e escalabilidade. MoDisco, ferramenta MDRE representativa, recupera modelos estruturados e de alto nível de bases de código legadas utilizando análise estática e Knowledge Discovery Metamodel (KDM) para suportar tarefas como refactoring e documentação. Contudo, sua integração rígida com IDE Eclipse limita escalabilidade para projetos grandes e previne processamento em bulk, requerendo que projetos sejam manipulados individualmente através UI Eclipse.

**Modular Moose:** Framework meta-modeling flexível suportando múltiplas linguagens de programação e análise de código avançada. Enquanto enfatiza exploração driven por usuário e visualização de artefatos, sua dependência em meta-modeling estático limita capacidades de automação.

**Aplicações de Machine Learning em MDRE:** Hanan (2024) conductou revisão sistemática de abordagens MDRE até 2023, identificando dependência em técnicas estáticas e lacuna significativa na integração de LLMs. Essa identificação apresenta oportunidade considerable para aprimorar práticas de engenharia reversa através integração de modelos de linguagem.

**Abordagens Contemporâneas de LLMs em Engenharia de Software:** Estudos recentes demostrram capacidade de LLMs em tarefas variadas de engenharia de software, desde geração de código até documentação. Pearce et al. (2022) exploraram capacidade de LLMs em reverse engineering, estabelecendo baseline de investigação. Du et al. (2023) apresentaram ClassEval, benchmark manual-crafted para avaliar LLMs em geração de código em nível de classe, fornecendo insights valiosos sobre limitações e capacidades.

**Retrieval-Augmented Generation:** Gao et al. (2023) fornecem revisão abrangente de RAG para LLMs, documentando potencial significativo de técnicas RAG em mitigar alucinações e melhorar precisão. Esta fundamentação em RAG é diferenciador crítico de MDRE-LLM em relação a abordagens anteriores.

**Lacunas Abordadas:** MDRE-LLM diferencia-se através: (1) primeira integração conhecida de RAG com MDRE; (2) implementação de múltiplas estratégias de granularidade permitindo exploração sistemática de trade-offs; (3) suite completa de métricas de validação e comparação; (4) disponibilização como ferramenta acessível com interface amigável. Enquanto ferramentas anteriores focam em análise estática apenas ou utilizam LLMs sem grounding sistemático, MDRE-LLM oferece convergência fundamentada de técnicas tradicionais e modernas.

## 10. Limitações

MDRE-LLM apresenta várias limitações reconhecidas que delimitam seu aplicabilidade e efetividade:

1. **Limitação a Java:** Ferramenta atualmente suporta apenas projetos Java. Enquanto arquitetura é projetada para ser extensível a linguagens adicionais de orientação a objetos (como C# ou C++), suporte prático permanece limitado ao Java, restringindo aplicabilidade em ecosystems linguísticos diversos.

2. **Dependência de Qualidade de Código:** Fidelidade de recuperação depende significativamente de qualidade e consistência de código-fonte. Codebases com padrões não-convencionais, nomenclaturas não-padrão ou estruturas complexas podem resultar em menor precisão.

3. **Custo Computacional em Larga Escala:** Enquanto estratégia COARSE e CLASS reduzem custo computacional, estratégia FINE requer múltiplas requisições a LLM externo (GPT ou Gemini). Em sistemas muito grandes, custo de API pode tornar-se proibitivo.

4. **Alucinações de LLM:** Apesar de integração RAG, LLMs ainda apresentam tendência a inferir elementos não presentes em código-fonte, particularmente quando padrões similares existem em documentação ou comentários. Este problema é inerente a natureza probabilística de LLMs.

5. **Falta de Suporte a Customização Avançada:** Atualmente, ferramenta não permite customização detalhada de prompts. Futuros trabalhos planejam permitir especificação de prompts customizados para análise mais profunda de capacidades de abstração LLM.

6. **Validação Limitada a Estrutura:** Métricas de avaliação focam primariamente em estrutura de modelo (precisão, recall). Validação de correção semântica de abstrações de domínio requer inspeção manual, que não é automatizada.

7. **Tamanho de Contexto:** Estratégia CLASS é limitada pelo tamanho de contexto máximo de LLM. Arquivos muito grandes podem ser truncados ou requerem decomposição manual.

8. **Avaliação em Amostra Limitada:** Enquanto testes incluem 12 projetos Java diversos, amostra permanece relativamente pequena para generalizar amplamente about performance em diferentes domínios aplicação.

## 11. Trabalhos Futuros

Os autores identificam várias direções promissoras para trabalhos futuros:

1. **Customização de Prompts:** Expansão de capacidades da ferramenta para suportar customização de prompts, permitindo análise detalhada de habilidades de abstração de LLMs para tarefas de modelagem. Esta customização fornecerá insights mais profundos sobre como LLMs processam código e transformam em representações de alto nível, esclarecendo strengths e limitações.

2. **Extensão para Múltiplas Linguagens:** Enquanto arquitetura é designada para ser extensível, suporte prático a linguagens adicionais como C#, Python e C++ seria significativa expansão de aplicabilidade.

3. **Validação de Correção Semântica:** Desenvolvimento de métodos automatizados para validar correção semântica de abstrações de domínio recovidas, além de méricas estruturais.

4. **Aplicação em Educação:** Exploração do potencial da ferramenta em contexto educacional, fornecendo oportunidades valiosas de aprendizado hands-on para estudantes em engenharia reversa, model-driven engineering e aplicações de IA em software engineering.

5. **Integração com MDRE Tools Existentes:** Investigação de integração de MDRE-LLM com ferramentas MDRE estabelecidas como MoDisco e Modular Moose, permitindo aproveitamento de ecossistema existente.

6. **Benchmarking Extensivo:** Avaliação em conjuntos de dados maiores e mais diversos para estabelecer performance baseline across diferentes domínios e complexidades de aplicação.

7. **Fine-tuning de LLMs:** Investigação de possibilidade de fine-tuning de LLMs específicamente para tarefas de MDRE, potencialmente melhorando fidelidade de recuperação through domain-specific adaptation.

## 12. Referências Citadas - Principais (20-30 refs)

1. E. Evans, "Domain-Driven Design: Tacking Complexity In the Heart of Software," Addison-Wesley, 2003.

2. C. Raibulet, F. Arcelli Fontana, and M. Zanoni, "Model-Driven Reverse Engineering Approaches: A Systematic Literature Review," IEEE Access, vol. 5, pp. 14516–14542, 2017.

3. T. Brown et al., "Language Models are Few-Shot Learners," in Advances in Neural Information Processing Systems, vol. 33, Curran Associates Inc., 2020, pp. 1877–1901.

4. C. Raffel, N. Shazeer, A. Roberts, K. Lee, S. Narang, M. Matena, Y. Zhou, W. Li, and P. J. Liu, "Exploring the Limits of Transfer Learning with a Unified Text-to-Text Transformer," Journal of Machine Learning Research, vol. 21, no. 140, pp. 1–67, 2020.

5. H. Pearce, B. Tan, P. Krishnamurthy, F. Khorrami, R. Karri, and B. Dolan-Gavitt, "Pop Quiz! Can a Large Language Model Help With Reverse Engineering?" Feb. 2022.

6. N. Kandpal, H. Deng, A. Roberts, E. Wallace, and C. Raffel, "Large Language Models Struggle to Learn Long-Tail Knowledge," Jul. 2023.

7. Y. Gao, Y. Xiong, X. Gao, K. Jia, J. Pan, Y. Bi, Y. Dai, J. Sun, M. Wang, and H. Wang, "Retrieval-Augmented Generation for Large Language Models: A Survey," 2023.

8. X. Du, M. Liu, K. Wang, H. Wang, J. Liu, Y. Chen, J. Feng, C. Sha, X. Peng, and Y. Lou, "ClassEval: A Manually-Crafted Benchmark for Evaluating LLMs on Class-level Code Generation," Aug. 2023, arXiv:2308.01861 [cs].

9. S. Hanan, "Enhancing Model-Driven Reverse Engineering Using Machine Learning," ICSE 2024 Doctoral Symposium, 2024.

10. J. A. H. López, J. L. Cánovas Izquierdo, and J. S. Cuadrado, "ModelSet: a dataset for machine learning in model-driven engineering," Software and Systems Modeling, vol. 21, no. 3, pp. 967–986, Jun. 2022.

11. H. Brunelière, J. Cabot, G. Dupé, and F. Madiot, "MoDisco: A model driven reverse engineering framework," Information and Software Technology, vol. 56, no. 8, pp. 1012–1032, Aug. 2014.

12. N. Anquetil et al., "Modular moose: A new generation of software reverse engineering platform," in Reuse in Emerging Software Engineering Practices, Cham: Springer, 2020, pp. 119–134.

## 13. Sobre os Autores

**Artur Boronat** é pesquisador e professor na School of Computing and Mathematical Sciences da University of Leicester, Leicester, Reino Unido. Seu e-mail é artur.boronat@leicester.ac.uk. Boronat possui expertise em Model-Driven Engineering, reverse engineering e aplicações de técnicas formais em engenharia de software. Como autor principal do artigo, liderou a concepção arquitetural de MDRE-LLM e sua integração de técnicas tradicionais de MDRE com capacidades modernas de LLMs.

**Jawad Mustafa** é estudante de pós-graduação na School of Computing and Mathematical Sciences da University of Leicester. Seu e-mail é jm982@student.le.ac.uk. Mustafa contribuiu significativamente na implementação técnica de MDRE-LLM, desenvolvimento da interface Streamlit e condução dos experimentos que validaram o framework proposto.

Ambos autores trabalham na University of Leicester, uma instituição britânica de pesquisa com forte tradição em computer science e engenharia de software. Seu trabalho conjunto em MDRE-LLM representa esforço colaborativo em convergir pesquisa tradicional em reverse engineering com avanços contemporâneos em inteligência artificial.

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA (200-400 palavras - MAIS IMPORTANTE)

MDRE-LLM possui relevância particular e significativa para contexto de modernização de sistemas legados e mainframe, especialmente quando integrado com abordagens impulsionadas por IA. A modernização de sistemas legados é um dos desafios mais críticos enfrentados por organizações contemporâneas, particularmente aquelas dependentes de mainframes desenvolvidos décadas atrás.

**Recuperação de Conhecimento de Domínio Perdido:** Muitos sistemas legados, especialmente aqueles desenvolvidos em COBOL ou linguagens procedurais para mainframe, carecem de documentação moderna de modelo de domínio. MDRE-LLM endereça esta lacuna crítica através inferência de modelos de domínio estruturados a partir código-fonte existente. Para sistemas mainframe donde documentação foi frequentemente perdida ou nunca formalmente especificada, esta capacidade é potencialmente transformadora. Os modelos de domínio recuperados podem servir como fundação para modernização, permitindo stakeholders compreender abstrações de negócio capturadas indiretamente em código procedural.

**Aceleração de Compreensão em Onboarding:** A modernização de mainframe típicamente requer que novos developers e arquitetos rapidamente compreendam systems potencialmente com milhões de linhas de código. MDRE-LLM reduz significativamente curva de aprendizado através visualização automática de modelos UML derivados de código-fonte. Este é particularmente crítico em transições de conhecimento quando especialistas originais do sistema não estão mais disponíveis.

**Validação de Transformações de Código:** Durante modernização, código legado é frequentemente traduzido para linguagens contemporâneas (como Java, Python ou Kotlin). MDRE-LLM oferece mecanismo para validar que transformações preservaram estrutura semântica original. Pela aplicação procedural ANTLR baseline sobre código legado original e LLM-based recovery sobre código modernizado, organizações podem quantificar fidelidade de transformações e identificar discrepâncias que requerem investigação.

**Suporte para Arquiteturas Híbridas:** Muitas estratégias de modernização resultam em sistemas híbridos onde código legado mainframe coexiste com novos microservices ou aplicações cloud-nativas. MDRE-LLM pode mapear interfaces de integração através recuperação de modelos de domínio em ambos legados e novos sistemas, facilitando arquitetura de ponte.

**Redução de Risco em Refactoring:** Refactoring de sistemas críticos é extremamente arriscado. Compreensão clara de modelo de domínio fornecida por MDRE-LLM reduz risco através formalização de abstrações implícitas, permitindo que stakeholders validem compreensão antes refactoring iniciado.

**Sinergia com Outras Ferramentas de Modernização Baseadas em IA:** MDRE-LLM complementa outras iniciativas de IA em modernização, como ferramentas que usam LLMs para tradução de código COBOL-para-Java. Enquanto aquelas ferramentas focam em tradução de implementação, MDRE-LLM fornece compreensão arquitetural de alto nível que deve guiar estratégias de modernização.

## 15. Citações-Chave (5-10 citações diretas em inglês)

1. "Understanding and maintaining complex software systems is one of the most resource-intensive tasks in the software lifecycle, particularly in large, evolving codebases."

2. "A domain model is a high-level abstraction that captures the key entities, relationships, and rules of a problem domain to facilitate shared understanding and guide system development."

3. "Traditional MDRE tools rely on static analysis, struggle to capture abstract concepts, and require significant manual intervention."

4. "LLMs, trained on vast code and text corpora, have shown ability to understand code semantics and code generation, which can be used to generate textual class diagram representations of domain models."

5. "Retrieval-Augmented Generation (RAG) techniques offer a promising approach, integrating external knowledge sources during generation to improve accuracy and mitigate hallucinations."

6. "MDRE-LLM is a modular framework that leverages LLMs for the reverse engineering of domain models from Java codebases. It integrates semantic capabilities of LLMs with traditional reverse engineering principles to provide a structured approach for extracting, validating, and comparing domain models."

7. "The FINE strategy consistently showed the highest accuracy (F1-score 0.935, WCC ratio 0.929), preserving structural and semantic details, while the CLASS strategy had lower fidelity (F1-score 0.811, WCC 0.803) in larger, interconnected codebases."

8. "These results highlight MDRE-LLM's utility as a framework for systematically evaluating the performance of LLMs in reverse engineering tasks, providing insights into their effectiveness across diverse project complexities."

9. "The tool and a webcast are available at https://zenodo.org/uploads/14072106."

10. "To the best of our knowledge, this is the first MDRE tool that applies RAG-enhanced LLMs for domain model recovery, offering a working environment for studying language models for automating reverse engineering tasks."

## 16. Análise Crítica (200-300 palavras)

MDRE-LLM representa contribuição genuinamente significativa e bem-executada no importante problema de integrar LLMs com engenharia reversa tradicional. Seu diferenciador através integração de RAG é particularmente bem-motivado e aborda desafios reais de alucinações que plagiam aplicações naive de LLMs.

**Strengths:** A abordagem multi-granularidade (CLASS/COARSE/FINE) é elegantemente projetada e fornece flexibilidade prática. A disponibilização de baseline determinístico procedural é crítica para validação credível. A ferramenta é bem-implementada com interface acessível, democratizando acesso a técnicas avançadas. Os resultados experimentais são robustos, demostrando trade-offs claros entre estratégias.

**Limitações Substantivas:** A avaliação é limitada a 12 projetos Java e dois LLMs, amostra que enquanto razoável é pequena para afirmações amplas sobre efetividade. Restrição a Java limita impacto imediato para ecosystems modernos como Python-first data science ou TypeScript. A métrica F1-score, enquanto informativa, não captura correção semântica de abstrações recovidas - é totalmente possível que modelo gere estrutura tecnicamente correta mas semanticamente enganosa. O paper não profundamente explorado quando/why alucinações ocorrem ou como customização de prompts poderia mitigá-las.

**Contribuições Transversais:** Beyond técnica, maior valor reside na provisão de plataforma sistemática para pesquisa em LLM-enhanced reverse engineering. Este é exatamente tipo de infraestrutura que acelera progresso em campo emergente.

**Observação para Modernização Legacy:** Para contexto de mainframe, valor é tanto em capacidade técnica quanto em viabilização de mudança de mindset - demonstrar que LLMs podem informar compreensão de sistemas legados é importante psicologicamente para organizações ainda céticas sobre IA.