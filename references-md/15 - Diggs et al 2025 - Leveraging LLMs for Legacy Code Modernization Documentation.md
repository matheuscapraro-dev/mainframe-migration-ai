# Leveraging LLMs for Legacy Code Modernization: Evaluation of LLM-Generated Documentation

## 1. Metadados

| Campo | Valor |
|---|---|
| Título | Leveraging LLMs for Legacy Code Modernization: Evaluation of LLM-Generated Documentation |
| Autores | Colin Diggs, Michael Doyle, Amit Madan, Eric O. Scott, Emily Escamilla, Jacob Zimmer, Naveed Nekoo, Paul Ursino, Michael Bartholf, Zachary Robin, Anand Patel, Chris Glasz, William Macke, Paul Kirk, Jasper Phillips, Arun Sridharan, Doug Wendt, Scott Rosen, Nitin Naik, Justin F. Brunelle, Samruddhi Thaker (coordenador) |
| Ano | 2025 |
| Publicação | 2025 IEEE/ACM International Workshop on Large Language Models for Code (LLM4Code) |
| Tipo | Artigo de Conferência (Research Paper) |
| DOI | 10.1109/LLM4Code66737.2025.00027 |
| Páginas | 177-184 |
| Instituições | The MITRE Corporation, McLean, VA |

## 2. Palavras-chave

- Modelos de Linguagem de Grande Escala (LLMs)
- Modernização de Sistemas Legados
- Geração Automática de Documentação
- Comentários de Código
- Avaliação de Qualidade
- Linguagens Legadas (MUMPS, Linguagem de Montagem IBM)
- Compreensão de Código
- Métricas de Avaliação Automática
- Síntese de Código
- Manutenção de Software

## 3. Resumo (300-500 palavras)

Este artigo investigou a capacidade de Modelos de Linguagem de Grande Escala (LLMs) em gerar documentação de qualidade para código legado, abordando um problema crítico na modernização de sistemas mainframe e aplicações legadas. Os pesquisadores da MITRE Corporation avaliaram quatro LLMs populares—Claude 3.0 Sonnet, Llama 3, Mixtral e GPT-4—em dois conjuntos de dados: um sistema de registros eletrônicos de saúde (EHR) em MUMPS e uma aplicação de código aberto em IBM Assembler Language Code (ALC).

A metodologia desenvolvida apresenta uma estratégia inovadora de prompting que substituía comentários originais por identificadores de placeholder, instruindo os LLMs a gerarem comentários estruturados em formato JSON. Essa abordagem evitava modificações indesejadas de código e alucinações, um problema comum em técnicas anteriores de geração de comentários em linguagens legadas. O estudo envolveu avaliação humana por especialistas (SMEs) com experiência combinada de 16+ anos em MUMPS e conhecimento extensivo em mainframes IBM.

Os resultados revelaram achados otimistas e cautelares. Para MUMPS, os comentários gerados por LLMs foram avaliados como altamente legíveis (média >8/10) e praticamente livres de alucinações (GPT-4 Turbo atingiu 9,1/10). Os comentários foram comparáveis em qualidade aos comentários originais de desenvolvedores humanos em dimensões de completude e utilidade. Contudo, para ALC, o desempenho foi significativamente inferior, com pontuações mais baixas em todas as métricas, refletindo a complexidade estrutural e sintática do assembly legado.

Um achado crítico foi a falha de métricas automáticas (complexidade de código, custo computacional, métricas baseadas em referência como BLEU, ROUGE e CHRF) em correlacionar com avaliações humanas. Das 44 métricas testadas, apenas poucas mostraram correlações estatisticamente significativas, e nenhuma com magnitude suficiente (máximo de 0,34 para similaridade de cosseno) para predizer confiavelmentemente a qualidade da documentação. Isso evidencia uma lacuna crítica: não existem métricas automáticas robustas para avaliar documentação gerada por LLMs em sistemas legados.

A confiabilidade entre avaliadores (ICC) também variou dramaticamente: para MUMPS foi moderada a boa (0,65-0,89), mas para ALC foi pobre (0,12-0,22), sugerindo que até especialistas divergem sobre o que constitui boa documentação em linguagens assembly legadas. Os autores concluem que, embora LLMs ofereçam promessa para modernização de sistemas legados, a avaliação da qualidade de documentação em linguagens raras permanece desafiadora e requer abordagens de avaliação fundamentalmente diferentes.

## 4. Contexto e Motivação (200-400 palavras)

A modernização de sistemas legados representa uma das maiores despesas operacionais de agências governamentais e grandes organizações em todo o mundo. Sistemas críticos escritos em linguagens obsoletas como COBOL, MUMPS e assembly de mainframe encararam décadas de dificuldades de manutenção, segurança e escalabilidade. O Escritório de Prestação de Contas do Governo Americano (GAO) documentou a falta de planos abrangentes de modernização para sistemas federais críticos, resultando em custos aumentados e riscos de segurança amplificados.

Tradicionalmente, a modernização de sistemas legados envolveu abordagens complexas baseadas em regras e correspondência de padrões, técnicas caras e com escopo limitado. A ascensão dos Modelos de Linguagem de Grande Escala trouxe esperança renovada: pesquisa recente mostrou que LLMs podem gerar código de qualidade comparável (ou superior) ao de desenvolvedores humanos em linguagens modernas como Python, Java e JavaScript.

Entretanto, essa otimismo é temperado pela incerteza. Estudos sobre tradução de código direto por LLMs revelaram limitações significativas mesmo em linguagens contemporâneas. Há uma lacuna crítica na literatura sobre desempenho de LLMs em linguagens legadas—linguagens raras com comunidades pequenas e nicho, com pouco código publicamente disponível para treinamento de modelos de fundação.

A documentação surge como um caminho promissor mas pouco explorado. Ao invés de tentar traduzir código legado diretamente (uma tarefa de alto risco), documentação automática gerada por LLMs poderia acelerar a compreensão de código, facilitando subsequentemente tradução, refatoração e manutenção. Contudo, pesquisa anterior em geração de documentação concentrou-se em linguagens dominantes e programas curtos com complexidade limitada, deixando aberto o questionamento: os LLMs conseguem gerar documentação útil e precisa para código legado complexo e real?

Este trabalho foi motivado pela necessidade pragmática de agências e organizações: elas precisam de "prova sólida" antes de investir em workflows que incorporem componentes generativos de LLMs. Desenvolvedores permanecem cautelosos, aguardando evidência de maturidade tecnológica. O artigo responde a essa demanda com investigação empírica rigorosa.

## 5. Fundamentação Teórica (300-500 palavras)

A fundamentação teórica deste trabalho entrelaça três corpos de literatura: compreensão de código baseada em LLMs, geração de documentação e avaliação de qualidade de documentação.

### Compreensão de Código com LLMs

LLMs treinados em grandes corpora de código (como CodeBERT, GPT-2, GPT-3) demonstraram capacidade notável em tarefas de compreensão de programa. Estudos confirmaram que esses modelos conseguem realizar tradução de código, síntese de código, busca semântica e detecção de bugs. Contudo, revelaram-se limitações significativas mesmo em linguagens mainstream. Chen et al. (2021) encontrou que modelos treinados em código enfrentam dificuldades substanciais em maneiras que não são óbvias a partir da acurácia de teste. A preocupação intensifica-se para linguagens legadas com representação limitada em dados de treinamento públicos.

A questão teórica central é: em que medida a presença limitada de linguagens legadas (MUMPS, ALC) em corpora de treinamento compromete o desempenho? Linguagens modernas beneficiam-se de bilhões de tokens de código estruturado, documentado e bem-mantido. Linguagens legadas, por contraste, têm presença minúscula. Teoria de aprendizado de máquina sugere que essa disparidade resultaria em desempenho degradado—mas em que magnitude?

### Geração de Documentação

Literatura em geração de código de sumários (code summarization) documentou que LLMs conseguem produzir documentação comparável ou superior à criada por humanos. Khan e Uddin (2022) demonstraram que GPT-3 gera documentação mais compreensível que explicações de pares para código Python. LeClair et al. (2020) desenvolveu redes neurais de grafos para melhorar sumarizações automáticas.

Contudo, toda essa pesquisa em geração de documentação testou modelos em funções simples e linguagens modernas. Existe uma lacuna teórica: como os princípios de compreensão de código que funcionam bem em Python comportam-se quando aplicados a linguagens assembly de baixo nível com semântica radicalmente diferente?

### Avaliação de Qualidade de Documentação

A avaliação permanece um problema em aberto. Métricas automáticas tradicionais—BLEU, ROUGE, CHRF—originam-se de tradução automática e sumarização de texto. Elas medem similaridade a referências humanas, mas como mostrado por Hu et al. (2022), métricas n-gram correlacionam pobremente com avaliações humanas de qualidade de documentação. Pesquisadores reconhecem que documentação de qualidade não apenas reafirma "o que o código faz," mas explica "por que," uso pretendido e integração com outros componentes do sistema.

A avaliação humana é custosa e frequentemente usa rubrics ad-hoc. A literatura carece de consensus sobre o que constitui documentação de qualidade em linguagens legadas especificamente. Este trabalho propõe endereçar esse vazio teórico através de investigação empírica sistemática.

## 6. Metodologia (300-500 palavras)

A metodologia combina geração automática de comentários, avaliação humana especializada e análise de correlação com métricas automáticas, em duas fases distintas para dois tipos de linguagem legada.

### Estratégia de Chunking

O primeiro desafio metodológico foi particionamento (chunking): como processar arquivos de código inteiros que excedem o tamanho de janelas de contexto de LLMs? Os autores desenvolveram um algoritmo guloso que maximiza código por chunk enquanto minimiza fragmentação de estruturas lógicas. O algoritmo começa transformando cada sub-rotina em chunk, depois mescla recursivamente o menor chunk com vizinhos quando o resultado não excede a metade da janela de contexto (a outra metade reservada para salida gerada). Isso permite adaptação a diferentes tamanhos de janela de contexto entre modelos (Claude, Llama, Mixtral, GPT-4).

### Estratégia de Prompting Inovadora

Experimentação preliminar revelou que uma estratégia "ingênua" de simplesmente pedir a LLMs para adicionar comentários frequentemente resultava em modificação indesejada de código. Em MUMPS particularmente, uma única linha pode conter 5-6 declarações lógicas; LLMs frequentemente reescreviam isto em múltiplas linhas, rompendo mapeamento 1-para-1.

A solução envolveu: (1) substituir todos os comentários originais por placeholders no formato `<BLOCK_COMMENT [id]>` e `<INLINE_COMMENT [id]>` onde [id] é identificador alfanumérico único gerado aleatoriamente; (2) instruir LLMs a gerar saída estruturada em formato JSON; (3) mapear IDs gerados para comentários correspondentes. Essa abordagem reduziu alucinação, manteve integridade de código e facilitou integração downstream.

### Seleção de Modelos e Parâmetros

Quatro modelos foram testados: Claude 3.0 Sonnet, Llama 3, Mixtral e GPT-4 Turbo. Todos usaram temperatura 0.7 para comparação consistente. Hiperparâmetros não foram sintonizados além disso, garantindo representatividade.

### Conjuntos de Dados

**MUMPS Dataset**: Módulo de Rastreamento de Registros Incompletos de WorldVistA/VistA (implementação open-source de EHR). Contém 5.107 linhas de código, 235 comentários de desenvolvedor, 78 arquivos. Representa módulo médio em termos de comentários, rotinas e subroutines.

**ALC Dataset**: Repositório zFAM de Walmart (gerenciador de acesso a arquivo z/OS). Contém 13.344 linhas de código, 7.097 comentários de desenvolvedor, 12 arquivos. Representa amostra de ALC comum por complexidade e tamanho.

### Avaliação Humana

Especialistas SME (Subject Matter Experts) avaliaram comentários usando rubric de 4 dimensões com escala de 4 pontos: Alucinação (veracidade), Legibilidade (clareza), Completude (cobertura funcional), Utilidade (valor prático). MUMPS teve 4 reviewers (16+ anos experiência combinada); ALC teve 5 reviewers (experiência extensa em IBM Z-series).

### Métricas Automáticas

Testadas 44 métricas organizadas em categorias: complexidade de código (complexidade ciclomática, medidas Halstead, índice de manutenibilidade, "pain points" MUMPS), custo de execução (tempo de processamento, linhas de código), qualidade de referência (BLEU, CHRF, ROUGE, similaridade de cosseno com embeddings OpenAI), legibilidade (Flesch Reading Ease, Gunning Fog).

## 7. Principais Contribuições

1. **Primeira Avaliação Abrangente de LLMs em Linguagens Legadas de Produção**: Este trabalho constitui o primeiro estudo sistemático a avaliar qualidade de documentação gerada por LLMs em código legado real de produção (MUMPS e IBM Assembly Language), preenchendo lacuna significativa na literatura.

2. **Estratégia de Prompting Inovadora para Comentários Linha-a-Linha**: Desenvolvimento de técnica robusta usando placeholders com IDs únicos aleatoriamente gerados e saída estruturada em JSON, que previne modificações indesejadas de código e alucinação induzida por prompt em linguagens legadas.

3. **Rubric de Avaliação Validada para Documentação de Código Legado**: Criação de rubric de 4 dimensões (alucinação, legibilidade, completude, utilidade) com escalas ordinais de 4 pontos, validado com confiabilidade entre avaliadores, estabelecendo padrão para futuras pesquisas em documentação legada.

4. **Evidência Empírica Sobre Variação de Desempenho entre Linguagens Legadas**: Demonstração que desempenho de LLMs varia dramaticamente entre linguagens: MUMPS mostra resultados promissores (comentários altamente legíveis e praticamente livres de alucinação), enquanto ALC mostra desafios significativos, correlacionado com diferenças estruturais/sintáticas em relação a linguagens modernas.

5. **Análise Crítica de Quebra de Correlação entre Métricas Automáticas e Qualidade Real**: Demonstração rigorosa que 44 métricas automáticas testadas—complexity metrics, cost metrics, reference-based quality metrics (BLEU, ROUGE, CHRF)—falham em correlacionar significativamente com avaliações humanas de qualidade (máximo Pearson r=0.34), refutando suposição de que automatização de avaliação é possível com técnicas tradicionais.

6. **Identificação de Desafios de Confiabilidade entre Avaliadores em Linguagens Legadas**: Revelação que avaliadores especializados divergem substancialmente no que consideram "boa documentação" em assembly legado (ICC pobre 0.12-0.22), sugerindo necessidade de padrões comunitários ou processos de grupo review.

7. **Framework Metodológico Reutilizável para Pesquisa em Documentação de Código Legado**: Fornecimento de conjuntos de dados (MUMPS e ALC), instrumentação de avaliação, e metodologia que pode ser adaptada para outras linguagens legadas ou sistemas proprietários.

## 8. Resultados e Avaliação (500+ palavras, tabelas, métricas)

### Desempenho em Avaliação Humana

A avaliação envolveu 3.093 avaliações para MUMPS e 2.268 para ALC, com sobreposição substancial (77% todos os 4 reviewers para MUMPS; 26% para ALC). Os resultados diferiram marcadamente entre as duas linguagens:

**MUMPS - Resultados Positivos:**
- **Alucinação (Veracidade)**: GPT-4 Turbo atingiu média 9,1/10; Claude Sonnet alcançou ~8.5/10. Llama3 ~8.2/10. Comentários foram praticamente livres de informação falsa.
- **Readabilidade**: Todos os LLMs excederam significativamente comentários originais de desenvolvedores. Médias todas >8/10, com Claude Sonnet em destaque. LLMs produzem texto mais claro e bem-estruturado que comentários humanos reais (frequentemente esparsos e obscuros).
- **Completude**: Claude Sonnet e GPT-4 Turbo alcançaram >7/10. Documentação cobriu essencialmente toda funcionalidade relevante. Mixtral e Llama3 foram inferiores (~5-6/10).
- **Utilidade**: Apenas Claude Sonnet ultrapassou threshold 7/10 para utilidade. Expectativas humanas de "utilidade" são conservadoras—comentários devem explicar não apenas funcionalidade, mas contexto e integração.

**ALC - Resultados Desafiadores:**
- **Alucinação**: Apenas Llama3 alcançou ~6.5/10, próximo a comentários originais (7.3/10). Outros modelos significativamente inferiores (~4-5/10).
- **Readabilidade**: Llama3 e GPT-4 Turbo mostram leve desempenho superior (7.28/10 e 7.65/10, respectivamente), mas ainda abaixo de MUMPS. ALC é intrinsecamente mais desafiador.
- **Completude e Utilidade**: Todos os modelos abaixo de 7/10. Comentários falham em documentar funcionalidade essencial de assembly legado.

### Confiabilidade entre Avaliadores

**MUMPS** alcançou moderada a boa confiabilidade:
- ICC(2,k)=0.73 [0.63-0.8] para alucinação
- ICC(2,k)=0.65 [0.6-0.69] para readabilidade  
- ICC(2,k)=0.89 [0.87-0.91] para completude
- ICC(2,k)=0.85 [0.81-0.88] para utilidade

**ALC** mostrou pobre confiabilidade:
- ICC(2,k)=0.22 [-0.1-0.48] para alucinação
- ICC(2,k)=0.16 [0-0.31] para readabilidade
- ICC(2,k)=0.21 [-0.15-0.48] para completude
- ICC(2,k)=0.12 [0.17-0.37] para utilidade

Essas diferenças podem indicar que assembly legado não possui padrões comunitários bem estabelecidos para documentação, ao contrário de MUMPS.

### Desempenho de Métricas Automáticas

A Tabela III apresentou correlações de Pearson entre 44 métricas automáticas e avaliações humanas em ambos conjuntos de dados. Achados críticos:

**Métricas de Complexidade (Cyclomatic, Halstead, Maintainability):**
- Correlação muito fraca em ambas linguagens
- Valores de correlação tipicamente -0.10 a 0.07
- Nenhuma estatisticamente significativa em ALC
- Interpretação: complexidade de código não prediz qualidade de documentação gerada

**Métricas de Runtime (Tempo de processamento, linhas de código):**
- Tempo de processamento mostrou correlação negativa fraca com utilidade (-0.33 para MUMPS)
- Interpretação contra-intuitiva: LLMs que gastam mais tempo geram comentários menos úteis
- Sem significância estatística para outros pares para ALC

**Métricas baseadas em Referência (BLEU, ROUGE, CHRF, Cosine Similarity):**
- Similaridade de cosseno foi a métrica mais robusta (r=0.34 máximo para MUMPS utilidade)
- BLEU, ROUGE, CHRF mostraram correlações inconsistentes (<0.25 em maioria)
- Flesch e Gunning Fog novamente baixas

**Conclusão sobre Métricas**: Das 88 correlações reportadas (44 métricas × 2 dimensões de qualidade para cada dataset), apenas ~15 alcançaram significância estatística (p<0.05), e nenhuma com magnitude suficiente para predição confiável. Similaridade de cosseno foi o mais promissor (0.34), recomendando-se para pesquisa futura, mas ainda inadequada para produção.

### Tamanho de Janela de Contexto

Contintamente aos tamanhos variáveis de janela de contexto entre modelos (resultado da estratégia de chunking guloso), não foi observada relação sistemática entre tamanho de janela e desempenho comentário. Isso sugere que para tarefas de comentários linha-a-linha, contexto local é suficiente; contexto global aparenta menos crítico.

## 9. Trabalhos Relacionados (200-400 palavras)

A pesquisa conecta-se a três tradições estabelecidas em engenharia de software e IA: modernização de sistemas legados, geração de documentação baseada em LLM, e avaliação de qualidade.

### Modernização de Sistemas Legados

Pesquisa clássica em reengenharia (Sneed, Jacobson) reconheceu documentação como componente crítica. Newcomb e Couch (2010) documentaram esforços do VHA para modernizar VistA MUMPS, destacando importância de compreensão de código como precursor à tradução. Pesquisa tradicional usou abordagens baseadas em regras (regex, pattern matching), que escalam pobremente. McKay et al. (2008) propuseram abordagens de descoberta de padrão, ainda limitadas. LLMs representam paradigma novo.

### Geração Automática de Documentação com LLM

Khan e Uddin (2022) foram primeiros a demonstrar que GPT-3 gera documentação compreensível. Dvivedi et al. (2024) realizou análise comparativa de LLMs de múltiplos modelos para geração de documentação. Leinonen et al. (2023) descobriram que explicações de código geradas por LLM foram mais compreensíveis que explicações de pares para Python. Nam et al. (2024) investigou uso de LLMs para compreensão de código.

**Lacuna Crítica**: Toda essa pesquisa testou em linguagens modernas (Python, Java, JavaScript) ou funções simples. Nenhuma investigou linguagens legadas raras de produção (MUMPS, assembly legado IBM), deixando aberto o questionamento sobre generalização.

Trabalho contemporâneo em modernização COBOL com IA (IBM 2023) mostrou potencial de fine-tuning para tarefas específicas de domínio, mas carece de avaliação rigorosa.

### Avaliação de Qualidade de Documentação

Hu et al. (2022) publicaram análise crítica de correlação entre métricas automáticas (BLEU, ROUGE, METEOR) e avaliações humanas de qualidade de documentação de código, encontrando correlações pobres. Shi et al. (2022) e Stapleton et al. (2020) corroboraram achados similares: métricas n-gram de tradução automática não capuram qualidade de sumarização de código.

Uma diferença: pesquisa anterior focou em linguagens modernas. Este trabalho estende análise para linguagens legadas, onde o problema potencialmente agrava-se devido a: (1) semântica mais afastada de linguagens naturais; (2) convenções de documentação menos padronizadas entre comunidades legadas; (3) expertise SME mais rara e potencialmente mais idiossincrática.

### Desafios em Avaliação de Documentação

Tang e Nadi (2023) documentaram que avaliar qualidade de documentação de software é problema complexo. LeClair e McMillan (2019) forneceram recomendações para datasets para sumarização de código, destacando inadequação de benchmarks existentes para código complexo.

Este trabalho contribui evidência empírica que para linguagens legadas, não apenas benchmarks são inadequados, mas as próprias métricas de avaliação automática estabelecidas (BLEU, ROUGE, CHRF) falham sistematicamente, e até avaliadores humanos especializados divergem (ICC pobre para ALC), sugerindo que comunidades legadas não compartilham modelos mentais coerentes do que constitui "boa documentação."

## 10. Limitações

1. **Tamanho e Seleção de Dataset**: Ambos datasets são pequenos por padrões de aprendizado de máquina moderno (5.107 linhas MUMPS, 13.344 linhas ALC). MUMPS é módulo único de VistA; ALC é repositório único de Walmart. Resultados podem não generalizar para outras bases de código legadas com padrões, convenções ou domínios diferentes.

2. **Treinamento em Dados Públicos**: Os autores reconhecem que conjuntos de dados públicos selecionados (WorldVistA, zFAM de Walmart) presumivelmente estão contidos em dados de treinamento de LLMs. Não foi medida extensão de familiaridade do modelo com esses codebases especificamente. Generalizações para código proprietário verdadeiramente privado permanecem incertas.

3. **Confiabilidade entre Avaliadores Fraca em ALC**: ICC pobre para ALC (0.12-0.22) sugere que rubric, embora validado para MUMPS, não captura efetivamente as dimensões de qualidade que SMEs realmente usam ao avaliar assembly legado. Pode indicar falta de críério objetivo ou consenso comunal sobre qualidade em ALC.

4. **Sem Fine-tuning ou Domain Adaptation**: O estudo testou apenas modelos "out-of-the-box." Resenha de Diggs et al. não explorou impacto de fine-tuning em domínios específicos (embora IBM tenha demonstrado benefícios para COBOL). Capacidade de adaptação de modelos via tuning fino permanece desconhecida.

5. **Estratégia de Chunking Não Otimizada**: Algoritmo guloso é estratégia simples; foi não explorada otimizações como chunking baseado em semântica ou recuperação aumentada de geração (RAG). Pesquisa futura poderia demonstrar que estratégias de chunking mais sofisticadas alterariam resultados.

6. **Múltiplos Testes Sem Correção**: Análise correlacional testa 44 × várias dimensões sem correção de Bonferroni para múltiplos testes, aumentando risco de descobertas espúrias, embora teste de significância (p<0.05) e inspeção de magnitudes de correlação mitiga este risco.

7. **Modelos Específicos**: Apenas 4 modelos testados (Claude Sonnet, Llama 3, Mixtral, GPT-4 Turbo). Modelos open-source menores ou alternativas fechadas não foram avaliados. Generalizações para paisagem mais ampla de LLMs são limitadas.

8. **Falta de Análise Qualitativa Profunda**: Enquanto tabelas quantitativas foram apresentadas, análise detalhada de padrões de erro específicos, efeitos de linguagem legada particular (MUMPS versus ALC), ou exemplos de comentários bem-sucedidos versus falhados foi limitada.

## 11. Trabalhos Futuros

1. **Fine-tuning de Domínio Específico**: Investigar impacto de treinamento fino de LLMs em dados históricos reais de linguagens legadas (COBOL, MUMPS, ALC) para melhorar desempenho. Barreiras: escassez de code legado estruturado anotado disponível. Estratégias de redução de dados (few-shot learning, prompt engineering) podem ser exploradas.

2. **Expansão de Benchmarks de Linguagens Legadas**: Desenvolver e liberar conjuntos de dados mais abrangentes, diversificados e maiores para COBOL, MUMPS, Fortran legado, assembly legado, PL/I e outras linguagens críticas. Ideal: incluir código verdadeiramente proprietário (embora com questões de privacidade).

3. **Investigação de Estratégias de Chunking**: Comparar algoritmo guloso atual contra estratégias alternativas: chunking informado por semântica, recuperação aumentada de geração (RAG) para trazer contexto de arquivo inteiro, hierarchical summarization de funções de ordem superior. Hipótese: chunking mais sofisticado pode impactar qualidade, particularmente para sumarização de alto nível.

4. **Desenvolvimento de Métricas de Avaliação Melhores**: Explorar alternativas a BLEU/ROUGE que possam captucar qualidade semântica de documentação melhor. Sugestões: métricas de similaridade semântica (possivelmente baseadas em embeddings de LLM), avaliação baseada em graph de dependências de código, or "question answering" baseado em documentação (pode o leitor responder perguntas sobre comportamento de código baseado na documentação?).

5. **Processos de Group Review para Avaliação**: Implementar processos estruturados de consenso entre múltiplos SMEs (similares a clinical consensus conferences ou software engineering review boards) para melhorar confiabilidade entre avaliadores, especialmente para linguagens legadas com padrões menos estabelecidos.

6. **Impacto Downstream na Modernização Real**: Investigar se comentários gerados por LLM realmente aceleram tradução real de código e refactoring em workflows de modernização produção. Métrica: tempo gasto por engenheiros em modernização com versus sem documentação gerada por LLM.

7. **Transferência Cross-Linguagem de Legado**: Explorar se treinamento em uma linguagem legada (ex. MUMPS) melhora desempenho em outra (ex. ALC). Similitudes estruturais ou diferenças podem permanecer ocultas.

8. **Integração com Workflow de Modernização Organizacional**: Teste pragmático em organizações governamentais ou Fortune 500 com sistemas legados reais para validar achados de pesquisa e identificar desafios práticos de deployment não capturados em estudos acadêmicos.

## 12. Referências Citadas - Principais (20-30 refs)

1. Alexandrova, A., Rapanotti, L., & Horrocks, I. (2015). "The legacy problem in government agencies: An exploratory study." Proceedings of the 16th Annual International Conference on Digital Government Research.

2. Aulbach, S. (2024). "AI-powered application rewrite: Revolutionizing legacy code transformation." Deloitte Consulting.

3. Chen, M., Tworek, J., Jun, H., Yuan, Q., Pinto, H. P. d. O., et al. (2021). "Evaluating large language models trained on code." arXiv:2107.03374.

4. Cordeiro, J., Noei, S., & Zou, Y. (2024). "An empirical study on the code refactoring capability of large language models." arXiv:2411.02320.

5. Di Giudice, D. L. (2024). "The future of GenAI will rocket fuel modernisation of core legacy systems." Financial Times Adviser.

6. Dvivedi, S. S., Vijay, V., Pujari, S. L. R., Lodh, S., & Kumar, D. (2024). "A comparative analysis of large language models for code documentation generation." Proceedings of the 1st ACM International Conference on AI-Powered Software.

7. Egan, E. (2022). "Federal IT Modernization Needs a Strategy and More Money." Information Technology and Innovation Foundation.

8. Fan, A., Gokkaya, B., Harman, M., Lyubarskiy, M., Sengupta, S., Yoo, S., & Zhang, J. M. (2023). "Large language models for software engineering: Survey and open problems." 2023 IEEE/ACM International Conference on Software Engineering: Future of Software Engineering.

9. Greengard, S. (2023). "AI rewrites coding." Communications of the ACM, 66(4), 12-14.

10. Haque, S., Eberhart, Z., Bansal, A., & McMillan, C. (2022). "Semantic similarity metrics for evaluating source code summarization." 30th IEEE/ACM International Conference on Program Comprehension.

11. Hu, X., Chen, Q., Wang, H., Xia, X., Lo, D., & Zimmermann, T. (2022). "Correlating automated and human evaluation of code documentation generation quality." ACM Transactions on Software Engineering and Methodology, 31(4), 1-28.

12. Hu, X., Xia, X., Lo, D., Wan, Z., Chen, Q., & Zimmermann, T. (2022). "Practitioners' expectations on automated code comment generation." Proceedings of the 44th International Conference on Software Engineering.

13. IBM. (2023). "IBM unveils Watsonx generative AI capabilities to accelerate mainframe application modernization."

14. Jesse, K., Ahmed, T., Devanbu, P. T., & Morgan, E. (2023). "Large language models and simple, stupid bugs." 2023 IEEE/ACM 20th International Conference on Mining Software Repositories.

15. Khan, J. Y., & Uddin, G. (2022). "Automatic code documentation generation using GPT-3."

16. Koo, T. K., & Li, M. Y. (2016). "A guideline of selecting and reporting intraclass correlation coefficients for reliability research." Journal of Chiropractic Medicine, 15(2), 155-163.

17. LeClair, A., Haque, S., Wu, L., & McMillan, C. (2020). "Improved code summarization via a graph neural network." Proceedings of the 28th International Conference on Program Comprehension.

18. LeClair, A., & McMillan, C. (2019). "Recommendations for datasets for source code summarization." Proceedings of the 2019 Conference of the North American Chapter of the Association for Computational Linguistics.

19. Leinonen, J., Denny, P., MacNeil, S., Sarsa, S., Bernstein, S., Kim, J., Tran, A., & Hellas, A. (2023). "Comparing code explanations created by students and large language models." Proceedings of the 2023 Conference on Innovation and Technology in Computer Science Education.

20. Li, Z., Xu, X., Shen, T., Xu, C., Gu, J.-C., et al. (2024). "Leveraging large language models for NLG evaluation: Advances and challenges." arXiv:2401.07103.

21. Liu, M. X., Liu, F., Fiannaca, A. J., Koo, T., Dixon, L., Terry, M., & Cai, C. J. (2024). "'We Need Structured Output': Towards user-centered constraints on large language model output." Extended Abstracts of the CHI Conference on Human Factors in Computing Systems.

22. Lu, S., Guo, D., Ren, S., Huang, J., Svyatkovskiy, A., et al. (2021). "CodeXGLUE: A machine learning benchmark dataset for code understanding and generation." arXiv:2102.04664.

23. McCabe, T. (1976). "A complexity measure." IEEE Transactions on Software Engineering, 2(4), 308-320.

24. Nam, D., Macvean, A., Hellendoorn, V., Vasilescu, B., & Myers, B. (2024). "Using an LLM to help with code understanding." Proceedings of the IEEE/ACM 46th International Conference on Software Engineering.

25. Newcomb, P. H., & Couch, R. (2010). "Chapter 12 - Veterans Health Administration's VistA MUMPS modernization pilot." In W. M. Ulrich & P. H. Newcomb (Eds.), Information Systems Transformation. Morgan Kaufmann.

26. Pietrini, R., Paolanti, M., & Frontoni, E. (2024). "Bridging Eras: Transforming Fortran legacies into Python with the power of large language models." 2024 IEEE 3rd International Conference on Computing and Machine Intelligence.

27. Shi, E., Wang, Y., Du, L., Chen, J., Han, S., Zhang, H., Zhang, D., & Sun, H. (2022). "On the evaluation of neural code summarization." Proceedings of the 44th International Conference on Software Engineering.

28. Tang, H., & Nadi, S. (2023). "Evaluating software documentation quality." 2023 IEEE/ACM 20th International Conference on Mining Software Repositories.

29. Wu, Z., Qiu, L., Ross, A., Akyürek, E., Chen, B., et al. (2024). "Reasoning or reciting? Exploring the capabilities and limitations of language models through counterfactual tasks." arXiv:2307.02477.

30. Zaytsev, V. (2017). "Open challenges in incremental coverage of legacy software languages." Proceedings of the 3rd ACM SIGPLAN International Workshop on Programming Experience.

## 13. Sobre os Autores

O artigo foi desenvolvido por uma grande colaboração multidisciplinar da **MITRE Corporation** em McLean, Virginia, sob liderança de **Colin Diggs** (autor de correspondência, cdiggs@mitre.org).

Os autores representam expertise em múltiplos domínios: alguns especializados em modernização de software legado, outros em aprendizado de máquina aplicado, e ainda outros em engenharia de software empírica e avaliação. Coletivamente, possuem décadas de experiência em sistemas de dados críticos, código de herança, e infraestrutura governamental.

A MITRE Corporation é não-lucro federalmente financiada centro de pesquisa e desenvolvimento (FFRDC) focado em problemas de interesse nacional, com ênfase particular em defesa, segurança e agências governamentais federais. Uma missão constitutiva é investigar desafios técnicos persistentes em infraestrutura governamental legada, tornando-a instituição ideal para pesquisa sobre modernização legada.

O trabalho foi financiado pelo programa **MITRE Independent Research & Development (IR&D)**, designação de liberação pública: "Approved for Public Release; Distribution Unlimited. Public Release Case Number 24-3245."

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA (200-400 palavras - MAIS IMPORTANTE)

Este artigo é profundamente relevante para modernização mainframe e sistemas legados por diversas razões críticas:

### Endereçamento de Lacuna Tecnológica Crítica

Modernização mainframe com IA é paisagem em rápida evolução com muita especulação e otimismo não comprovado. Agências governamentais e grandes empresas investem bilhões em modernização, mas **carecem de evidência empírica sobre se LLMs conseguem compreender efetivamente código legado**. Este trabalho fornece essa evidência através de investigação sistemática em dois tipos distintos de linguagem legada (MUMPS dinâmica e assembly estática de baixo nível).

### Documentação como Caminho Pragmático, Não Tradução Direta

Uma observação crítica é que o trabalho não tenta tradução direta (tarefa de altíssimo risco com baixa taxa de sucesso mesmo em linguagens modernas), mas focos em **documentação como facilitador para modernização**. Isso é pragmático: código moderno requer documentação robusta para ser legível; engenheiros legados primeiro devem **compreender** sistema antes de modernizá-lo; documentação aumentada automaticamente acelera esse compreensão. Este é caminho realista.

### Revelação de Limitações Críticas em Métricas de Avaliação

Um achado que não pode ser sobre-enfatizado: **nenhuma métrica automática estabelecida (BLEU, ROUGE, CHRF, complexidade de código) consegue predizer qualidade de documentação gerada por LLM em código legado**. Isso significa que organizations não podem confiar em suites automáticas de testes ou CI/CD tradicionais para validar qualidade. **Avaliação humana especializada é necessária**, particularmente para código crítico de produção. Para mainframes governamentais (VistA médico, sistemas financeiros), isso é requisito não negligenciável.

### Variação de Desempenho entre Linguagens Legadas

O achado que MUMPS mostra desempenho bem mais forte que assembly IBM é importante para estratégia. Não é "um tamanho se encaixa para todos"—linguagens legadas com estrutura mais próxima a linguagens modernas (MUMPS) beneficiam-se mais de LLMs. Assembly legado de baixo nível é desafio fundamentalmente maior. Estratégias de modernização devem ser ajustadas por linguagem.

### Implicações Práticas para Investimento em Tooling

Encontram que LLMs **não conseguem** executar com confiança sem avaliação humana massiva levanta questão estratégica: é ainda custo-efetivo investir em geração automática de documentação de LLM, ou recursos humanos legados (SMEs raras) estão mais bem alocados na tradução manual? A resposta depende de escala (grandes codebases) e disponibilidade de SMEs. Pesquisa futura precisará balancear análise custo-benefício.

### Fundação para Pesquisa Futura em Modernização Mainframe com IA

Este trabalho estabelece baseline e metodologia para pesquisa futura em modernização legada com IA. Contribuição mais duradoura pode ser não os resultados quantitativos específicos, mas a **framework**, **datasets**, **rubric de avaliação**, e **evidência de que automatização pura é inadequada**—insights que informarão pesquisa futura em COBOL, Fortran, e sistemas proprietários por anos vindouros.

## 15. Citações-Chave (5-10 citações diretas em inglês)

1. "Legacy systems, written in outdated languages such as COBOL, MUMPS, and mainframe assembly, pose significant challenges for maintenance and modernization. These systems are critical yet difficult to update due to their complexity and the scarcity of expertise."

2. "Automatically generated documentation may accelerate code understanding to facilitate translation, refactoring, and maintenance if it can be generated consistently and accurately."

3. "While documentation generation methods have advanced greatly in recent years, they have been trained and evaluated primarily on mainstream languages like C, Python, and Java, and on relatively short programs with limited complexity."

4. "We found that providing markers allowed the LLM to more accurately identify the location of interest. Using unique, randomly generated identifiers also mitigated hallucination that might occur with an LLM creating its own unique identifiers."

5. "We find that LLM-generated comments for MUMPS and ALC are generally hallucination-free, complete, readable, and useful compared to ground-truth comments, though ALC poses challenges."

6. "No automated metrics strongly correlate with comment quality to predict or measure LLM performance. Our findings highlight the limitations of current automated measures and the need for better evaluation metrics for LLM-generated documentation in legacy systems."

7. "Only Claude Sonnet achieved greater than 7 out of 10 on usefulness ratings. The ALC dataset performed differently: only on readability do we see any LLM-generated comments rated above 7/10."

8. "The question that practitioners have, however, is how these automation techniques can be expected to perform on their proprietary code. No set of academic benchmarks can fully answer this question, and organizations will need to conduct some degree of experimentation or measurement on their own systems."

## 16. Análise Crítica (200-300 palavras)

### Pontos Fortes

O artigo oferece contribuição valiosa através de: (1) **investigação empírica rigorous** em código legado real vs. generalidades de benchmarks, (2) **desenvolvimento metodológico** de estratégia de prompting e rubric que podem ser adaptadas, (3) **refutação valiosa** de suposições sobre automatização de avaliação.

A escolha de focar em **documentação em vez de tradução direta** é pragmática e realista. Para sistemas críticos legados onde erros têm consequências (VistA médico), tradução direta é inaceitável; documentação como ponte facilitadora é mais promissora.

### Limitações Críticas

1. **Generalização Limitada**: Dois datasets pequenos (um módulo VistA, um repositório Walmart) não suportam claims amplas sobre código legado em geral. MUMPS é dominado por healthcare; ALC é específico z/OS. Resultados podem não transferir para COBOL financeiro, Fortran científico, ou código proprietário.

2. **Confundimento Potencial**: Impossibilidade de medir exposição de treinamento de LLM a codebases específicos (ambos públicos) torna impossível saber se o "desempenho" observado reflete capacidade genuína versus memorização de treinamento.

3. **Falta de Análise Qualitativa Profunda**: Enquanto statísticas agregadas são apresentadas, decupagem de quais **padrões específicos** de código causam falhas, ou qual **variedade de comentários** LLMs geram bem vs. pobremente, permanece superficial.

4. **Impossibilidade de Automatização não Comprovada**: O achado de que métricas automáticas não correlacionam é importante, mas a conclusão "avaliação humana é necessária" é insatisfatória para problemas de escala industrial. Pesquisa em métricas melhores (semânticas, baseadas em graph de dependência) seria mais construtiva que aceitância de que automatização é impossível.

### Questões Abertas

- Os resultados de fine-tuning em código legado real mudaria conclusões?
- Contexto expandido (RAG, co-inteligência com desenvolvedor) melhora desempenho?
- Qual é verdadeiro custo-benefício versus especialistas legados humanos?

Apesar das limitações, o trabalho fornece contribuição sólida e mensagens sobrias para o campo de modernização legada com IA.