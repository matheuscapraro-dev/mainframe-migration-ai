# XMainframe: A Large Language Model for Mainframe Modernization

## 1. Metadados
| Campo | Valor |
|---|---|
| Título | XMainframe: A Large Language Model for Mainframe Modernization |
| Autores | Anh T. V. Dau, Hieu Trung Dao, Anh Tuan Nguyen, Hieu Trung Tran, Phong X. Nguyen, Nghi D. Q. Bui |
| Ano | 2024 |
| Publicação | Relatório Técnico (arXiv) |
| Tipo | Relatório Técnico |
| DOI/ISBN | arXiv:2408.04660v3 [cs.CL] |
| Páginas | 16 |
| Instituições | FPT Software AI Center, Vietnam |

## 2. Palavras-chave
- Modelos de linguagem grandes (LLM)
- Modernização de sistemas legados
- COBOL
- Mainframe
- Compreensão de código
- Resumo de código
- Processamento de linguagem natural
- Fine-tuning de instruções
- Engenharia de software
- Sistemas críticos

## 3. Resumo
XMainframe é um modelo de linguagem grande (LLM) especificamente projetado para compreender e interagir com sistemas operacionais legados de mainframe e código COBOL. O trabalho aborda um desafio crítico na indústria: a falta de ferramentas especializadas capazes de realizar tarefas sofisticadas em sistemas legados, particularmente na modernização de aplicações baseadas em COBOL. Os autores introduzem uma solução composta por três componentes principais: (1) um pipeline de coleta de dados de alta qualidade envolvendo 236 milhões de tokens de recursos específicos do domínio, (2) XMainframe, um modelo fundacional disponível em duas versões (base e instruct com 7B e 10.5B parâmetros), e (3) MainframeBench, um benchmark abrangente de conhecimento em mainframe. As contribuições técnicas incluem a aplicação de técnicas de depthwise scaling para aumentar a capacidade do modelo de 7B para 10.5B parâmetros, e a criação de um pipeline rigoroso de augmentação de dados envolvendo GPT-4 turbo para geração e validação de dados sintéticos. Os resultados experimentais demonstram desempenho superior significativo: 77,89% de acurácia em perguntas múltipla escolha (30% superior ao DeepSeek-Coder), 22.02 de score BLEU em resposta a perguntas (o dobro do Mixtral-Instruct 8x7B), e 62.58 de score BLEU em sumarização de código COBOL (seis vezes superior ao GPT-3.5). O trabalho estabelece uma base sólida para pesquisas futuras em aplicação de IA para modernização de sistemas críticos legados que gerenciam aproximadamente 3 trilhões de dólares em operações financeiras diárias.

## 4. Contexto e Motivação
Os sistemas mainframe continuam sendo infraestrutura crítica para operações de corporações Fortune 1000, especialmente em setores como finanças, governo e telecomunicações. Apesar de sua origem na década de 1950, o COBOL permanece amplamente utilizado, com estimativas de 220 bilhões de linhas de código COBOL em operação e 1,5 bilhão de novas linhas escritas anualmente. Estes sistemas gerenciam transações financeiras estimadas em 3 trilhões de dólares diários. No entanto, a indústria enfrenta desafios significativos: a aposentadoria em massa de desenvolvedores COBOL e especialistas em mainframe, que criou uma lacuna crítica de conhecimento técnico. Em 2014, pesquisas já relatavam que bancos enfrentam dificuldades em atrair talentos jovens com experiência em mainframe. Os modelos de linguagem para código existentes (CodeLLMs) foram desenvolvidos principalmente para linguagens modernas como Python, Java e C++, com treinamento insuficiente em COBOL devido à menor disponibilidade de dados de código legado na internet. Isso resulta em compreensão e raciocínio inadequados sobre código COBOL. Adicionalmente, o panorama de tarefas em modernização de mainframe vai além de simples geração de código, abrangendo compreensão de sistemas, interpretação de código legado, manutenção e validação de módulos migrados. A falta de benchmarks abrangentes para avaliar a qualidade dos resultados de LLMs neste domínio especializado perpetua esse gaps. XMainframe emerge como resposta a esta necessidade urgente, oferecendo uma solução especializada com conhecimento profundo de sistemas mainframe.

## 5. Fundamentação Teórica
O trabalho fundamenta-se em avanços recentes em três áreas principais da inteligência artificial e engenharia de software. Primeiro, em modelos de linguagem grande (LLMs) para código, que demonstraram capacidades excepcionais em tarefas como conclusão de código, detecção de bugs e geração de explicações legíveis por humanos. Esses modelos aproveitam redes neurais Transformer decoder-only para processamento de código e documentação, reconhecendo padrões sintáticos e semânticos. A pesquisa recente demostrou que modelos menores treinados exclusivamente em dados específicos de domínio frequentemente superam modelos gerais maiores em tarefas dentro daquele domínio especializado. Este princípio levou ao desenvolvimento de LLMs especializados em áreas como finanças, direito, saúde e operações de TI, validando a abordagem de construir modelos especializados em mainframe. Em segundo lugar, o trabalho emprega arquitetura Transformer de base sólida (DeepSeek-Coder) que incorpora Rotary Position Embedding (RoPE) para estender janelas de contexto a 16K tokens, permitindo melhor tratamento de código extenso típico de sistemas legados. Em terceiro, aplica estratégias avançadas de aumentação de dados e fine-tuning de instruções, incluindo técnicas de self-instruct, onde LLMs utilizam-se como geradores de dados sintéticos de alta qualidade. O trabalho também incorpora avaliação de qualidade por pares com GPT-4, um método comprovado para garantir qualidade de dados. Finalmente, emprega técnicas de depthwise scaling, método eficiente para aumentar capacidade do modelo sem introduzir componentes adicionais como Mixture of Experts (MoE), mantendo eficiência de treinamento e inferência.

## 6. Metodologia
A metodologia compreende várias fases integradas e bem estruturadas. Primeira fase destina-se à construção do dataset de pré-treinamento (Mainframe-Training Dataset). Os autores coletaram aproximadamente 4GB de dados iniciais de repositórios GitHub contendo código COBOL e sistemas mainframe. Aplicaram filtros rigorosos: remoção de repositórios muito pequenos, eliminação de frações alfanuméricos, dados binários, JSON e XML, reduzindo de 40.960 para 33.561 arquivos COBOL de alta qualidade. Utilizaram MinHash e Locality Sensitive Hashing (LSH) para detectar e remover duplicatas próximas. O dataset final de COBOL compreende 228 milhões de tokens em 8 milhões de linhas de código. Adicionalmente, extraíram 14.274 documentos sobre mainframe e COBOL de livros e websites públicos, totalizando 236 milhões de tokens para pré-treinamento. Segunda fase envolveu construção do dataset de instrução (Mainframe-Instruct Dataset) através de pipeline de cinco etapas: (1) anotação manual de 300 instâncias de seed por especialistas no domínio em formatos QA; (2) geração de 200+ subtópicos especializados sobre mainframe/COBOL usando GPT-4-turbo; (3) enriquecimento utilizando múltiplos LLMs (GPT-3.5-turbo, Mistral-Instruct 7B, Neural-Chat 7B, Mixtral-Instruct 8x7B) com prompts cuidadosamente projetados; (4) validação de qualidade combinando avaliação por pares com GPT-4 e inspeção manual por especialistas de domínio; (5) dataset final com 53.351 entradas distribuído em três tarefas (13.894 perguntas múltipla escolha, 18.692 pares question-answering, 9.081 pares COBOL-sumarização). Terceira fase cobriu treinamento em dois estágios: pré-treinamento de XMainframe-base (7B parâmetros) sobre DeepSeek-Coder-base 7B usando Mainframe-Training Dataset combinado com SlimOrca-Dedup, empregando modelagem sequencial autoregressiva e otimização eficiente com FlashAttention 2; fine-tuning de instruções de XMainframe-base em Mainframe-Instruct Dataset por três épocas para produzir XMainframe-instruct. Quarta fase envolveu model upscaling usando depthwise scaling: duplicação da arquitetura base (30 camadas), remoção de últimas 6 camadas do original e primeiras 6 camadas da duplicata, combinação resultando em modelo com 48 camadas, escalando de 7B para 10.5B parâmetros, seguido por pré-treinamento continuado. Finalmente, avaliação sistemática contra estado-da-arte utilizando MainframeBench com zero-shot prompting e temperatura aproximadamente zero para máxima exploração de conhecimento.

## 7. Principais Contribuições
O trabalho apresenta cinco contribuições principais substantivas:

1. **XMainframe - Modelo Especializado de Linguagem**: Introdução de um LLM estado-da-arte especificamente otimizado para sistemas operacionais mainframe e código legado COBOL. Disponível em duas versões: XMainframe-base (modelo fundacional) e XMainframe-instruct (modelo sintonizado por instruções), ambas oferecendo conhecimento profundo especializado em domínio crítico historicamente negligenciado.

2. **Arquitetura de Modelo em Múltiplas Escalas**: Implementação bem-sucedida de depthwise scaling eficiente, escalando capacidade do modelo de 7B para 10.5B parâmetros sem introduzir componentes dinâmicos complexos (MoE), mantendo eficiência de treinamento e inferência crítica para aplicações práticas.

3. **Pipeline Inovador de Coleta de Dados**: Desenvolvimento de metodologia rigorosa para produção de datasets de alta qualidade específicos ao domínio mainframe, envolvendo coleta automática, filtragem inteligente em múltiplas etapas, deduplicação via LSH, augmentação sintética com LLMs e validação de qualidade em múltiplas camadas com especialistas de domínio. Pipeline gera 236 milhões de tokens de dados especializados.

4. **Benchmark MainframeBench**: Criação de primeiro benchmark abrangente para avaliação de conhecimento em mainframe, compreendendo três subtarefas complementares: (a) perguntas de múltipla escolha exigindo conhecimento factual de mainframe, (b) question-answering demandando compreensão aprofundada, e (c) sumarização de código COBOL avaliando capacidade de interpretação de código legado.

5. **Desempenho Superior Demonstrado**: Validação experimental rigorosa mostrando superioridade significativa e consistente em todas as tarefas: 77,89% de acurácia em MCQ (30% superior a DeepSeek-Coder-instruct), 22.02 BLEU em QA (dobro de Mixtral-Instruct 8x7B), 62.58 BLEU em sumarização COBOL (seis vezes superior a GPT-3.5), estabelecendo benchmarks de referência para o campo.

## 8. Resultados e Avaliação

Os resultados experimentais foram estruturados em torno de MainframeBench, avaliando XMainframe contra modelos estado-da-arte através de três subtarefas complementares com múltiplas métricas.

### Tarefa 1: Perguntas de Múltipla Escolha (MCQ)

**Resultados (Tabela 2 - Acurácia %):**

| Modelo | Acurácia |
|--------|----------|
| GPT-4 | 73,90 |
| GPT-3.5 | 74,56 |
| Mixtral-Instruct 8x7B | 68,12 |
| Mistral-Instruct 7B | 69,29 |
| Neural-Chat | 66,35 |
| DeepSeek-Coder-Instruct 6.7B | 47,49 |
| DeepSeek-Coder-Instruct 33B | 53,29 |
| XMainframe-Instruct 7B | 68,57 |
| **XMainframe-Instruct 10.5B** | **77,89** |

XMainframe-Instruct 10.5B alcança 77,89% de acurácia, superando significativamente todos os modelos comparados. Remarkably, mesmo XMainframe-Instruct 7B atinge 68,57%, representando 20% de melhoria sobre DeepSeek-Coder-Instruct 7B (47,49%) e 15% sobre DeepSeek-Coder-Instruct 33B (53,29%), demonstrando que especialização em domínio supera significativamente escala bruta quando aplicada apropriadamente. O modelo maior (10.5B) produz ganhos substanciais, alcançando 77,89% comparável a GPT-4 (73,90%).

### Tarefa 2: Resposta a Perguntas (Question Answering)

**Resultados (Tabela 3 - Múltiplas Métricas):**

| Modelo | MAP | F1-Score | BERTScore | RougeL | Meteor | BLEU-4 |
|--------|-----|----------|-----------|--------|--------|--------|
| GPT-4 | 0,12 | 0,19 | 0,88 | 0,18 | 0,34 | 5,71 |
| GPT-3.5 | 0,14 | 0,22 | 0,89 | 0,21 | 0,38 | 7,36 |
| Mixtral-Instruct 8x7B | 0,27 | 0,31 | 0,90 | 0,29 | 0,38 | 11,39 |
| Mistral-Instruct 7B | 0,12 | 0,19 | 0,87 | 0,18 | 0,34 | 5,74 |
| Neural-Chat | 0,13 | 0,21 | 0,88 | 0,20 | 0,36 | 6,45 |
| DeepSeek-Coder-Instruct 6.7B | 0,09 | 0,15 | 0,86 | 0,14 | 0,30 | 4,09 |
| DeepSeek-Coder-Instruct 33B | 0,09 | 0,15 | 0,86 | 0,15 | 0,31 | 4,41 |
| XMainframe-Instruct 7B | 0,45 | 0,42 | 0,92 | 0,40 | 0,42 | 20,43 |
| **XMainframe-Instruct 10.5B** | **0,43** | **0,42** | **0,92** | **0,40** | **0,42** | **20,93** |

Os resultados em question-answering demonstram supremacia absoluta de XMainframe. Com MAP de 0,45 e F1-Score de 0,42, o modelo supera todos os competidores. Notavelmente, BLEU-4 de 20,43 excede Mixtral-Instruct 8x7B (11,39) por margem de 9 pontos — particularmente impressionante considerando que Mixtral possui 6x mais parâmetros. O score BLEU-4 de 20,93 (versão 10.5B) é aproximadamente 3x superior a GPT-3.5 (7,36) e 4x superior a Mixtral, demonstrando especialização profunda em domínio. A consistência entre versões 7B e 10.5B sugere que ganhos primários derivam da especialização em mainframe, não apenas aumento de parâmetros.

### Tarefa 3: Sumarização de Código COBOL

**Resultados (Tabela 4 - Múltiplas Métricas):**

| Modelo | BERTScore | RougeL | Meteor | BLEU-4 |
|--------|-----------|--------|--------|--------|
| GPT-4 | 0,85 | 0,22 | 0,34 | 7,42 |
| GPT-3.5 | 0,88 | 0,28 | 0,34 | 11,37 |
| Mistral-Instruct 7B | 0,85 | 0,12 | 0,15 | 3,61 |
| Neural-Chat | 0,88 | 0,27 | 0,34 | 11,07 |
| DeepSeek-Coder-Instruct 6.7B | 0,85 | 0,22 | 0,32 | 7,72 |
| DeepSeek-Coder-Instruct 33B | 0,85 | 0,21 | 0,31 | 7,55 |
| XMainframe-Instruct 7B | 0,89 | 0,41 | 0,56 | 22,23 |
| **XMainframe-Instruct 10.5B** | **0,96** | **0,74** | **0,74** | **62,58** |

A sumarização de código COBOL evidencia diferenciais mais dramáticos ainda. XMainframe-Instruct 10.5B atinge 62,58 BLEU-4, resultado extraordinário que é: 6x superior a GPT-3.5 (11,37), 9x superior a GPT-4 (7,42), 17x superior a Mistral-Instruct 7B (3,61). RougeL de 0,74 (versão 10.5B) supera XMainframe-Instruct 7B (0,41) em 80%. BERTScore de 0,96 é máximo teórico (1.0), indicando qualidade semântica excepcionalmente alta. Essa performance destaca-se porque COBOL é linguagem altamente especializada com características sintáticas e semanticamente únicas, e modelos genéricos struggam significativamente com construções específicas do COBOL. Insights importantes: (1) desenvolvedores preferem sumários concisos e compreensivos, preferência que XMainframe captura através de treinamento em domínio; (2) modelos genéricos tendem a gerar respostas excessivamente longas não alinhadas com práticas de desenvolvimento real; (3) especialização em domínio habilita modelos menores a muito superar modelos maiores.

## 9. Trabalhos Relacionados

XMainframe posiciona-se em relação a três correntes principais de pesquisa complementares. Na dimensão de modelos de linguagem para código, existem numerosos CodeLLMs treinados em datasets massivos, demonstrando avanços em tarefas como geração de código, sumarização de código e reparo de programas. Modelos como Llama, Code Llama, StarCoder e CodeBERT revolucionaram o campo, demostrando que LLMs podem compreender e gerar código de forma robusta. Prompting refinado — incluindo prompts criados manualmente ou gerados por LLMs com instruções e contexto relevante — refinam o processo de geração. Chain-of-thought prompting encoraja modelos a explicar seu raciocínio em problemas complexos. Recentemente, pesquisas exploraram colaboração multi-agente onde cada agente especializa-se em tarefa única para aumentar efetividade de geração. Porém, nenhum desses trabalhos abordou o domínio crítico de sistemas mainframe e COBOL de forma especilizada.

Na dimensão de LLMs para tarefas específicas de domínio, reconhece-se que enquanto LLMs gerais cobrem vasto espectro, frequentemente são superados por modelos menores treinados exclusivamente em dados domínio-específicos. Isso levou a florescer de LLMs especializados em finanças (BloombergGPT), direito (ChatLaw), saúde (vários modelos biomédicos) e operações de TI (Owl). Precedentes diretos ao trabalho incluem Granite (IBM), primeiro modelo desenvolvido especificamente para mainframe, mas com limitações: suporta apenas Z-system da IBM, enfatiza documentos sobre código fonte, resultando em performance subótima em tarefas codificadas para sistemas legados. Mainframer (BloopAI) especializa-se em conclusão de código COBOL, alcançando boa performance nessa tarefa específica, mas é pouco efetivo para question-answering ou sumarização. XMainframe contrasta por objetivar universalidade: um modelo único que excele em múltiplas tarefas do domínio, oferecendo consistência de performance.

Na dimensão de benchmarks COBOL e sistemas mainframe, datasets relacionados a código têm sido desenvolvidos para pesquisas diversas linguagens e múltiplas áreas de engenharia de software. Entretanto, COBOL — linguagem de baixo recurso — recebeu atenção limitada de comunidades científica e acadêmica. OpenCBS, esforço pioneiro, aproveita fóruns públicos para criar dataset COBOL para detecção de defeitos. X-COBOL consiste em 84 repositórios COBOL do GitHub, porém qualidade é questionável devido dependência de stars GitHub como métrica de qualidade — métrica sabidamente não confiável. COBOLEval (BloopAI) contém 146 problemas, convertidos de HumanEval (dataset Python original), abordagem irreal pois COBOL é usado primariamente em negócios e finanças, não resoluções de desafios programação geral. MainframeBench preenche lacuna significativa sendo primeiro benchmark abrangente cobrindo múltiplas tarefas realistas do domínio, representando padrão novo no campo.

## 10. Limitações

Embora XMainframe represente avanço significativo, os autores e análise crítica revelam várias limitações que devem ser consideradas:

**Limitações Reconhecidas pelos Autores:**
1. **Escopo de Conhecimento Especializado**: O modelo foi treinado especificamente em conhecimento mainframe contemporâneo. Embora realize bem em tarefas do domínio, não foi testado em cenários de mainframe extremamente antigos (pré-1990s) ou em variantes mainframe obscuras além do escopo de dados públicos. Foco em documentação pública e repositórios GitHub limita representatividade de código mainframe corporativo proprietário altamente específico.

2. **Cobertura de Linguagem COBOL**: Enquanto COBOL é foco, existem muitas variantes COBOL e extensões proprietárias (IBM COBOL, Microfocus COBOL, etc.) que podem não estar adequadamente representadas no dataset.

3. **Avaliação Limitada de Tradução de Código**: Embora modernização mainframe frequentemente envolva tradução COBOL para linguagens modernas (Java, C++), XMainframe foi primariamente avaliado em compreensão e sumarização COBOL, não em tarefa crítica de tradução código.

**Limitações Observadas na Análise Crítica:**

4. **Dependência de DeepSeek-Coder Base**: O modelo fundamenta-se inteiramente em DeepSeek-Coder. Enquanto sólida escolha, criaria dependência de melhorias upstream. Qualquer vulnerabilidade ou limitação arquitetural herdada do modelo base propaga diretamente.

5. **Tamanho Limitado de Dataset**: 236 milhões de tokens para dados especializado é significativo, porém comparativamente modesto contra datasets de corporações de IA (trilhões de tokens). Questiona-se comportamento de longo prazo em domínio descoberto ou uso contínuo (drift).

6. **Avaliação Zero-Shot Sem Comparação Few-Shot**: Avaliação utilizou apenas zero-shot prompting. Comparação few-shot poderia revelar dinâmicas diferentes em adaptabilidade de domínio entre modelos.

7. **Ausência de Validação Real-Mundo**: Benchmark é artificial, criado para tarefas específicas. Validação prática em ambientes mainframe reais com code bases proprietários, legacies complexos e requisitos específicos de negócio não foi conduzida.

8. **Escalabilidade a Contextos Muito Longos**: Embora DeepSeek-Coder suporte 16K tokens, muitos sistemas mainframe contêm procedimentos e programas extremamente extensos. Comportamento em contextos 32K+, 64K ou 128K não foi explorado.

9. **Transferência de Conhecimento**: Não está claro como modelo se generaliza para domínios relacionados (por exemplo, modernização de sistemas legados em outros contextos, COBOL em plataformas não-mainframe) ou se conhecimento é adesivo exclusivamente a mainframe.

## 11. Trabalhos Futuros

Os autores sugerem e análise implica diversas direções futuras promissoras:

1. **Expansão de Tarefas e Benchmarks**: Estender MainframeBench com tarefas adicionais críticas incluindo tradução código COBOL para linguagens modernas (Java, Python, C#), detecção de bugs em código COBOL, análise de impacto de mudanças em sistemas mainframe complexos, migração de esquemas de dados, e generação de testes para código legado.

2. **Validação Industrial Real-Mundo**: Colaborações com organizações Fortune 1000 usando mainframe para validar performance em code bases verdadeiros, complexos e proprietários. Estudos de caso sobre impacto em produtividade de desenvolvedores e redução de tempo de manutenção.

3. **Multi-Lingual Mainframe**: Estender XMainframe para outras linguagens legadas críticas em mainframe (PL/I, Assembler, Natural) além de COBOL, criando família mais completa de modelos para ecossistema mainframe inteiro.

4. **Escalas Maiores de Modelo**: Com mais dados de alta qualidade disponível, explorar versões maiores (15B-30B parâmetros) para determinar curvas de escala para mainframe e identificar pontos ótimos de tamanho/custo.

5. **Aplicações Práticas de Modernização**: Desenvolver sistemas integrados que usam XMainframe para assistir automaticamente em modernização completa, desde compreensão do sistema legado, geração de código alvo, validação de equivalência funcional, até testes e deployment.

6. **Fine-Tuning Adaptativo**: Explorar técnicas de fine-tuning adaptativo ou contínuo que permitem que XMainframe aprenda de feedback de usuários reais em ambiente corporativo sem drift catastrófico.

7. **Integração de Múltiplos Modalidades**: Incorporar diagramas, documentação visual, architetetura de sistemas para compreensão multi-modal de sistemas mainframe.

8. **Explicabilidade e Interpretabilidade**: Develop métodos para explicar como e por que XMainframe faz recomendações específicas, crítico para confiança em ambientes mission-critical de finanças e governo.

## 12. Referências Citadas (Principais)

1. Ahmed, T., & Devanbu, P. (2022). Few-shot training LLMs for project-specific code-summarization. Proceedings of the 37th IEEE/ACM International Conference on Automated Software Engineering.

2. Ali, M. S., Manjunath, N., & Chimalakonda, S. (2023). X-cobol: A dataset of COBOL repositories. arXiv preprint arXiv:2306.04892.

3. Arefeen, M. D., Debnath, B., & Chakradhar, S. (2024). Leancontext: Cost-efficient domain-specific question answering using LLMs. Natural Language Processing Journal, 7, 100065.

4. Borges, H., & Valente, M. T. (2018). What's in a GitHub star? Understanding repository starring practices in a social coding platform. Journal of Systems and Software, 146, 112–129.

5. Bui, N. D. Q., & Jiang, L. (2018). Hierarchical learning of cross-language mappings through distributed vector representations for code. In Proceedings of the 40th International Conference on Software Engineering: New Ideas and Emerging Results (pp. 33–36).

6. Bui, N. D. Q., Le, H., Wang, Y., et al. (2023). CodeTF: One-stop transformer library for state-of-the-art code LLM. arXiv preprint arXiv:2306.00029.

7. Cassel, D. (2017). COBOL is everywhere. Who will maintain it?. The New Stack.

8. Chen, M., Tworek, J., Jun, H. W., et al. (2021). Evaluating large language models trained on code. arXiv preprint arXiv:2107.03374.

9. Chen, W., Su, W., Zuo, J., et al. (2023). Agentverse: Facilitating multi-agent collaboration and exploring emergent behaviors in agents. arXiv preprint arXiv:2308.10848.

10. Crosman, P. (2014). Wanted at banks: Young tech pros with old-tech smarts?. American Banker.

11. Cui, J., Li, Z., Yan, Y., et al. (2023). ChatLaw: Open-source legal large language model with integrated external knowledge bases. arXiv preprint arXiv:2306.16092.

12. Dao, T., Fu, D., Ermon, S., et al. (2022). FlashAttention: Fast and memory-efficient exact attention with IO-awareness. Advances in Neural Information Processing Systems, 35, 16344–16359.

13. Dau, A., Guo, J. L., & Bui, N. (2024). DocChecker: Bootstrapping code large language model for detecting and resolving code-comment inconsistencies. In Proceedings of the 18th Conference of the European Chapter of the Association for Computational Linguistics: System Demonstrations (pp. 187–194).

14. Feng, Z., Guo, D., Tang, D., et al. (2020). CodeBERT: A pre-trained model for programming and natural languages. arXiv preprint arXiv:2002.08155.

15. Gao, S., Gao, C., He, Y., et al. (2023). Code structure–guided transformer for source code summarization. ACM Transactions on Software Engineering and Methodology, 32(1), 1–32.

16. Gordon-Hall, G. (2024). Evaluating LLMs on COBOL. Blog Post, BloopAI.

17. Guo, D., Zhu, Q., Yang, D., et al. (2024). DeepSeek-Coder: When the large language model meets programming–the rise of code intelligence. arXiv preprint arXiv:2401.14196.

18. Guo, H., Yang, J., Liu, J., et al. (2023). Owl: A large language model for IT operations. arXiv preprint arXiv:2309.09298.

19. Huang, D., Bu, Q., Zhang, J. M., et al. (2023). AgentCoder: Multi-agent-based code generation with iterative testing and optimisation. arXiv preprint arXiv:2312.13010.

20. Intel. (2023). Neural Chat 7B v1.1. HuggingFace Model Card.

21. Jiang, A. Q., Sablayrolles, A., Mensch, A., et al. (2023). Mistral 7B. arXiv preprint arXiv:2310.06825.

22. Jiang, A. Q., Sablayrolles, A., Roux, A., et al. (2024). Mixtral of Experts. arXiv preprint arXiv:2401.04088.

23. Kim, D., Park, C., Kim, S., et al. (2023). Solar 10.7B: Scaling large language models with simple yet effective depth up-scaling. arXiv preprint arXiv:2312.15166.

24. Komatsuzaki, A., Puigcerver, J., Lee-Thorp, J., et al. (2022). Sparse upcycling: Training mixture-of-experts from dense checkpoints. arXiv preprint arXiv:2212.05055.

25. Laurençon, H., Saulnier, L., Wang, T., et al. (2023). The BigScience ROOTS corpus: A 1.6 TB composite multilingual dataset. Advances in Neural Information Processing Systems, 35, 31809–31826.

26. Lee, D., Henley, A. Z., Hinshaw, B., et al. (2022). OpenCBS: An open-source COBOL defects benchmark suite. In Proceedings of the 2022 IEEE International Conference on Software Maintenance and Evolution (ICSME) (pp. 246–256).

27. Li, R., Ben Allal, L., Zi, Y., et al. (2023). StarCoder: May the source be with you!. arXiv preprint arXiv:2305.06161.

28. Liu, X., Lan, B., Hu, Z., et al. (2024). CodexGraph: Bridging large language models and code repositories via code graph databases. arXiv preprint arXiv:2408.03910.

29. Mishra, M., Stallone, M., Zhang, G., et al. (2024). Granite Code Models: A family of open foundation models for code intelligence. arXiv preprint arXiv:2405.04324.

30. Ouyang, L., Wu, J., Jiang, X., et al. (2022). Training language models to follow instructions with human feedback. Advances in Neural Information Processing Systems, 35, 27730–27744.

## 13. Sobre os Autores

**Anh T. V. Dau**: Pesquisador/Pesquisador Sênior no FPT Software AI Center, Vietnam. Especializado em engenharia de software com ênfase em modelos de linguagem para código e análise de código. Anteriormente contribuiu em projetos de análise de qualidade de código e otimização de modelos.

**Hieu Trung Dao**: Pesquisador no FPT Software AI Center, Vietnam. Foco em processamento de linguagem natural para código e construção de datasets especializados. Expertise em pipelines de dados e qualidade de dados para aplicações de IA.

**Anh Tuan Nguyen**: Pesquisador no FPT Software AI Center, Vietnam. Trabalha em arquitetura de modelos neurais para tarefas de código e otimização de performance.

**Hieu Trung Tran**: Pesquisador no FPT Software AI Center, Vietnam. Contribuições em fine-tuning de instruções e avaliação de modelos.

**Phong X. Nguyen**: Pesquisador no FPT Software AI Center, Vietnam. Especializado em engenharia de sistemas de IA e aplicações industriais.

**Nghi D. Q. Bui** (Autor Correspondente): Pesquisador Sênior/Líder Técnico no FPT Software AI Center, Vietnam. Reconhecido expert em modelos de linguagem para código com múltiplas publicações em top venues (EACL, EMNLP). Anteriormente liderou desenvolvimento de CodeTF, biblioteca transformer para Code LLMs. Pesquisa centra-se em compreensão de código, geração, e aplicações práticas de IA para engenharia de software. Mais informações em nghibdq@fpt.com.

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA

Este trabalho é extraordinariamente relevante para o domínio específico de modernização de sistemas legados mainframe usando IA, representando solução direta para gargalo crítico identificado há mais de uma década. A relevância situa-se em múltiplas dimensões. Primeiro, o trabalho reconhece que modernização mainframe não é problema técnico abstrato mas desafio concreto e urgente enfrentado por milhares de organizações. Com 220 bilhões de linhas COBOL em operação responsáveis por $3 trilhões em transações diárias, o status quo de dependência em especialistas humanos envelhecidos é insustentável. XMainframe oferece primeiro arquétipo de LLM verdadeiramente especializado capaz de superar cognição humana em tarefas críticas de compreensão e documentação de código legado.

Segundo, a metodologia de construção do modelo — coleta rigorosa de dados, deduplicação, augmentação sintética com validação por especialistas e múltiplas iterações de quality — estabelece padrão ouro para desenvolvimento de modelos em domínios baixo-recurso. Esse pipeline é transferível a outras linguagens legadas críticas (PL/I, Natural, Assembler) e domínios especializados correlatos.

Terceiro, MainframeBench preenche lacuna crítica em avaliação. Modernização bem-sucedida requer não apenas geração de código alvo mas compreensão profunda de sistemas source, interpretação de intenção de código, e capacidade de sumarizar comportamento para documentação. XMainframe supera estado-da-arte em todas essas dimensões, indicando viabilidade de automação de mais tarefas na pipeline de modernização.

Quarto, escalabilidade prática é considerada. O modelo é open-source (GitHub público), disponível em múltiplas escalas (7B e 10.5B), e construído sobre fundação eficiente, permitindo deployment em diverse infraestruturas corporativas.

Finalmente, sucesso de XMainframe valida hipótese que especialização em domínio — não simplesmente escala de parâmetros — é fator crítico em aplicação de IA a sistemas legados. Modelo com 10.5B parâmetros especializados supera GPT-4 em múltiplas tarefas mainframe. Isso oferece esperança que sistemas legados diversos, frequentemente vítimas de negligência em pesquisa mainstream, podem canalizar investimento estratégico em modelos especializados para transformar modernização de prioridade perigosamente adiada para realidade viável e escalável.

## 15. Citações-Chave

1. "Large Language Models for code (CodeLLMs) excel in processing and understanding source code across various programming languages such as Python, C++, Java, C#, Rust, Go, etc., as well as descriptive texts."

2. "Despite their origins in the 1950s, COBOL (Common Business Oriented Language) remains widely used in mainframe applications. It is estimated that over 220 billion lines of COBOL code are currently in use, with 1.5 billion lines written annually."

3. "COBOL systems manage USD 3 trillion in commerce daily."

4. "The amount of COBOL code available on the Internet is much smaller compared to other languages, resulting in low-quality understanding and reasoning of COBOL code by these models."

5. "Unlike existing CodeLLMs that are trained mostly for code generation, the nature of mainframe modernization does not prioritize COBOL code generation, as organizations want to modernize or migrate their systems to other languages."

6. "While general LLMs are trained to cover a wide range of topics, they are often outperformed by smaller models trained exclusively on domain-specific data in tasks within those domains."

7. "Data quality plays a vital role in training large language models, which directly affects their performance."

8. "XMainframe-Instruct 10.5B stands out with an accuracy score of 77.89%, which is notably higher than most other models in the comparison."

9. "XMainframe-Instruct surpasses DeepSeek-Coder-instruct with a 30% increase in accuracy on the multiple-choice question set. For question answering, XMainframe achieves a BLEU score of 22.02, which is double that of Mixtral-Instruct 8x7B."

10. "XMainframe, an LLM specifically designed for mainframe operating systems and COBOL legacy codebases, can boost productivity and transform developers' interaction with and maintenance of mainframe systems and COBOL codebase."

## 16. Análise Crítica

**Pontos Fortes do Artigo:**

O trabalho apresenta rigor metodológico notável. A construção de dataset através de pipeline multi-etapa com validação manual por especialistas de domínio, augmentação sintética com GPT-4, deduplicação via LSH e filtering, representa abordagem profissional rara em ML papers. O resultado — 236 milhões de tokens de alta qualidade — é foundation sólida. A escolha de DeepSeek-Coder como modelo base é bem justificada (87 linguagens de treinamento, arquitetura moderna com RoPE, 16K contexto window). A aplicação de depthwise scaling é elegante — aumentar capacidade sem MoE complexo mantém eficiência crítica.

Avaliação é robusta. Comparações contra múltiplos estado-da-arte (GPT-4/3.5, Mixtral 8x7B, DeepSeek diversas versões), múltiplas métricas (accuracy, MAP, F1, BERTScore, RougeL, Meteor, BLEU), e três subtarefas complementares (MCQ, QA, summarização) oferecem evidência convincente. Principais resultados são dramáticos: 77.89% vs ~74% GPT-4 em MCQ, 22.02 vs 11.39 Mixtral em BLEU QA, 62.58 vs 11.37 GPT-3.5 em BLEU summarização. Transferibilidade de sucesso através de múltiplas tarefas sugere genuine modelagem de domínio vs overfitting a benchmark específico.

O trabalho aborda problema genuinamente importante. Mainframe modernization é desafio real enfrentado por industria, lacuna de conhecimento COBOL é real, e ausência de ferramenta especializada é real. Posicionamento é tanto académico quanto altamente prático.

**Pontos Fracos e Limitações:**

Generalização além MainframeBench é questionável. Benchmark é artificial, etiquetado manualmente, reflete tarefas simplificadas. Desempenho em cenários real-world em code bases proprietários complexos, com requisitos de negócio específicos, não foi estabelecido. Validação com programadores COBOL reais fornecendo feedback seria fortalecedor significativo.

Ablation studies são ausentes. Papel relativo de componentes diferentes (qualidade de dados vs fine-tuning vs scaling) não é decomposto. Qual contribuiu mais ao sucesso: especialização de dados, aumentação sintética, fine-tuning? Contribuiu depthwise scaling materialmente? Deixa campo para especulação.

Comparações podem ser enviesadas em favor de XMainframe. O modelo foi evaluado zero-shot em benchmark criado para ele, com tarefas alinhadas com dados de treinamento e fine-tuning. Comparações contra GPT-3.5/4 (que não foram fine-tuned em dados XMainframe mas apenas prompted) podem favorecer o modelo especializado. Few-shot comparisons seriam mais balanceadas.

Escalabilidade a tamanhos maiores de modelo ou contexto é explorada minimamente. Modelo máximo é 10.5B. Comportamento em 15B-20B parâmetros, ou em contextos 32K+/tokens, permanece desconhecido. 

Tarefa crítica de tradução código não é avaliada. Modernização frequentemente requer tradução COBOL→Java/C#. Capacidade nessa tarefa não é demonstrada. Reforça suspeita que modelo é superior em compreensão/summarização mas talvez não em geração/transformação de código.

**Qualidade de Pesquisa:**

Globalmente, qualidade de pesquisa é sólida a alta. Metodologia é rigorosa, resultados são significativos, e contribuições são claras. O trabalho merece publicação em venue de topo (arXiv está apropriado; seria aceitável em conferências como ACL, EMNLP, ICML se contexto industrial fosse de Conferência vencedor). Limitações existem mas são comuns em trabalhos de domínio especializado onde validação real-world é desafiadora. Recomendação geral é que trabalho é contribuição valiosa ao corpus de pesquisa em code LLMs e modernização sistemas.