# Unified Modeling Language Code Generation from Diagram Images Using Multimodal Large Language Models

## 1. Metadados

| Campo | Valor |
|---|---|
| Título | Unified Modeling Language Code Generation from Diagram Images Using Multimodal Large Language Models |
| Autores | Averi Bates, Ryan Vavricka, Shane Carleton, Ruosi Shao, Chongle Pan |
| Ano | 2025 |
| Publicação | Machine Learning with Applications 20 (2025) 100660 |
| Tipo | Artigo de Pesquisa Científico (Peer-reviewed) |
| DOI | https://doi.org/10.1016/j.mlwa.2025.100660 |
| Páginas | 1-17 |
| Instituições | School of Computer Science, University of Oklahoma; Enterprise Architecture, MapLarge; School of Communication, Florida State University |
| Dataset | https://doi.org/10.5281/zenodo.15103682 |

## 2. Palavras-chave

- UML (Unified Modeling Language)
- Modelos de Linguagem Multimodais (MM-LLMs)
- Geração de Código
- Aprendizado de Máquina
- LLaVA (Large Language and Vision Assistant)
- Fine-tuning
- LoRA (Low-Rank Adaptation)
- Diagramas de Atividade (Activity Diagrams)
- Diagramas de Sequência (Sequence Diagrams)
- PlantUML
- Processamento de Imagens e Linguagem Natural
- Automação de Engenharia de Software

## 3. Resumo (Português Brasileiro)

Este artigo apresenta uma abordagem inovadora para automatizar a geração de código UML a partir de imagens de diagramas utilizando Modelos de Linguagem Multimodais (MM-LLMs). O estudo aborda um problema crítico na engenharia de software: muitos diagramas UML são armazenados em formatos fixos (PDFs, imagens) que não permitem automação e integração com fluxos de trabalho modernos. Em sistemas legados, essa limitação frequentemente resulta em esforço manual significativo para reconstruir designs. A pesquisa utiliza o modelo LLaVA-1.5, que integra um codificador visual baseado em CLIP com o modelo de linguagem Vicuna para processar imagens de UML e gerar código PlantUML executável. O estudo avalia deux estratégias de fine-tuning: fine-tuning completo (que atualiza todos os pesos) e LoRA (Low-Rank Adaptation), que reduz significativamente a demanda computacional ao atualizar apenas matrizes de baixo-rank. Foram criados conjuntos de dados sintéticos para diagramas de atividade e sequência, variando de pequenos (6.000 exemplos) a extra-grandes (120.000 exemplos). Os resultados demonstram que modelos maiores e conjuntos de dados maiores melhoram significativamente a precisão, com o modelo 13B LoRA alcançando scores BLEU de 0,779 e SSIM de 0,942 em diagramas de sequência. O fine-tuning elimina erros críticos como ausência de código UML e desajustes de tipo de diagrama. No entanto, a avaliação em dados reais revelou uma lacuna de generalização modesta, destacando a importância de melhorar a semântica e diversidade dos dados sintéticos. Este trabalho oferece soluções práticas para modernização de sistemas e demonstra o potencial de MM-LLMs para automação de tarefas complexas de engenharia de software.

## 4. Contexto e Motivação

A Linguagem de Modelagem Unificada (UML) é amplamente utilizada na engenharia de software para representar e documentar designs de sistemas complexos de forma visual e padronizada. Apesar de grande utilidade em todo o ciclo de vida do desenvolvimento, os diagramas UML frequentemente são armazenados em formatos não-editáveis como PDFs ou imagens estáticas. Esta limitação introduz desafios significativos: impede a automação de workflows iterativos, dificulta verificações de design e consistência, especialmente em ambientes ágeis, e em sistemas legados, frequentemente resulta em documentação inacessível ou desatualizada. Um exemplo concreto ocorre quando um banco moderniza seu sistema legado de processamento de transações e possui apenas PDFs antigos e anotações dispersas dos diagramas UML originais. Sem ferramentas para automatizar a conversão em formatos editáveis e computáveis, desenvolvedores devem reconstruir designs manualmente, introduzindo erros, vulnerabilidades de segurança e aumentando custos de manutenção. Em ambientes colaborativos, diagramas estáticos perdem relevância rapidamente enquanto as equipes evoluem. A crescente complexidade dos sistemas modernos torna ainda mais urgente a necessidade de automação para transformação de diagrama em código. Enquanto abordagens baseadas em regras (como ferramentas tradicionais) precisam de heurísticas complexas e são inflexíveis para variações, a aplicação de Modelos de Linguagem Multimodais oferece uma alternativa promissora que pode interpretar dinamicamente construções visuais e gerar código correspondente, mantendo fidelidade estrutural e semântica.

## 5. Fundamentação Teórica

Este trabalho baseia-se em múltiplas áreas de pesquisa em machine learning e engenharia de software. Primeiro, os Transformers baseados em BERT, GPT e T5 demonstraram capacidades extraordinárias em compreender e gerar texto coerente capturando relações contextuais complexas. Esses modelos revolucionaram tarefas como tradução automática, sumarização e geração de código. No entanto, LLMs tradicionais processam apenas dados textuais, limitando sua utilidade em domínios que requerem compreensão multimodal de imagens e vídeos. Para superar isso, pesquisadores desenvolveram MM-LLMs que integram múltiplas modalidades em frameworks unificados. O modelo CLIP (Contrastive Language-Image Pretraining) exemplifica essa abordagem, aprendendo semânticas visuais e textuais compartilhadas a partir de grandes conjuntos de pares imagem-texto, efetivamente conectando contexto linguístico com percepção visual. O LLaVA (Large Language and Vision Assistant), utilizado neste estudo, combina um codificador visual baseado em CLIP com o modelo de linguagem Vicuna através de um conector visão-linguagem, permitindo extração de características visuais e tradução para saídas textuais precisas. A evolução de LLaVA-1.5 introduz um perceptron multicamadas como conector mais complexo em comparação com projeção linear simples, permitindo interações mais nuançadas entre representações visuais e textuais. Na geração automatizada de código, trabalhos como pix2code demonstraram a conversão de screenshots GUI em código executável usando CNNs e redes LSTM, demonstrando viabilidade de bridging visual para code. LoRA (Low-Rank Adaptation) representa uma inovação crucial em fine-tuning eficiente, reduzindo parâmetros treináveis através de matrizes de baixo-rank, mantendo desempenho comparável ao fine-tuning completo com significativa redução de recursos computacionais. BLEU e SSIM são métricas estabelecidas: BLEU mede similaridade entre texto gerado e referência através de n-gramas (standard para avaliação de geração de código); SSIM avalia similaridade visual baseada em luminância, contraste e características estruturais, alinhando-se com percepção visual humana.

## 6. Metodologia

O estudo emprega uma abordagem sistemática dividida em várias fases. **Seleção do Modelo Base**: O LLaVA-1.5 foi escolhido como modelo fundamental, integrando CLIP para codificação visual e Vicuna para modelagem de linguagem. Este modelo foi testado em duas variantes de tamanho: 7 bilhões (7B) e 13 bilhões (13B) de parâmetros. **Estratégias de Fine-tuning**: Foram comparadas duas abordagens. Fine-tuning completo atualiza todos os pesos do modelo usando dados específicos da tarefa. LoRA (Low-Rank Adaptation) introduz matrizes treináveis de baixo-rank que reduzem carga computacional, diminuindo consumo de memória significativamente. **Geração de Dados Sintéticos**: Conjuntos de dados sintéticos foram gerados programaticamente usando PlantUML com strings aleatórias de um vocabulário de 25.286 palavras em inglês. Dois tipos de diagramas foram criados: diagramas de atividade (modelando fluxos de controle, branching e operações paralelas) e diagramas de sequência (modelando interações temporais e fluxos de mensagens). Os dados foram divididos em quatro tamanhos: pequeno (6.000 exemplos de treinamento), médio (12.000), grande (24.000) e extra-grande (120.000). **Dados Reais para Avaliação**: Um pequeno conjunto de 57 diagramas UML reais (29 de atividade, 28 de sequência) foi coletado de recursos públicos para avaliar generalização. **Infraestrutura**: Todos os experimentos foram executados em cluster HPC SLURM gerenciado da Universidade de Oklahoma utilizando GPUs NVIDIA A100 (40GB ou 80GB). Fine-tuning completo utilizou 4 GPUs, enquanto LoRA utilizou 2 GPUs. **Hiperparâmetros**: Fine-tuning completo usou learning rate 2×10⁻⁵, batch size 8 e 4 passos de acumulação de gradiente. LoRA usou learning rate 2×10⁻⁴ (higher), batch size 16, lora_r=128, lora_alpha=256. **Métricas de Avaliação**: BLEU mede precisão textual (n-gram matching); SSIM mede similaridade visual estrutural; análise de erros captura erros de sintaxe, ausência de código UML e desajustes de tipo.

## 7. Principais Contribuições

1. **Framework Escalável para Automação UML Diagram-to-Code**: O estudo apresenta o primeiro framework documentado que utiliza MM-LLMs (LLaVA-1.5) especificamente treinado para gerar código UML a partir de imagens de diagramas de atividade e sequência com foco em escalabilidade através de múltiplos tamanhos de dataset e modelo.

2. **Avaliação Dual-Métrica Robusta**: Introduz combinação de BLEU (precisão textual) e SSIM (fidelidade visual) para avaliar geração UML, criando framework mais abrangente que valida tanto acurácia textual quanto fidelidade estrutural, diferente de abordagens anteriores focadas apenas em sintaxe.

3. **Validação de LoRA para Eficiência Computacional**: Demonstra que LoRA fine-tuning produz resultados comparáveis ao fine-tuning completo enquanto reduz significativamente requisitos de memória (2 vs 4 GPUs) e carga computacional, tornando modelos avançados acessíveis a ambientes com recursos limitados.

4. **Análise Sistemática de Fatores de Desempenho**: Fornece insights detalhados sobre como tamanho de modelo, tamanho de dataset e estratégia de fine-tuning afetam precisão e eficiência, incluindo análise de erro abrangente (erros de sintaxe, ausência UML, desajustes de tipo).

5. **Dataset Sintético Rastreável e Replicável**: Cria datasets sintéticos de alta qualidade com 120.000 examples de treinamento com rastreabilidade completa (identificadores únicos, formato JSON estruturado), disponibilizados publicamente para reproducibilidade.

6. **Identificação de Lacuna de Generalização**: Destaca claramente o gap entre performance em dados sintéticos versus reais, fornecendo direções específicas para melhorar dados sintéticos através de estruturização temática e convenções de nomenclatura realistas.

## 8. Resultados e Avaliação

### Performance do Modelo

Os resultados demonstram tendências claras relacionadas ao tamanho do dataset e modelo:

**Scores BLEU**: O modelo baseline 7B não treinado alcançou apenas 0,009 no dataset pequeno de sequência, enquanto full 7B atingiu 0,113 e LoRA 7B 0,153. Padrão similar ocorreu em atividade. Conforme dataset crescia (pequeno→médio→grande→extra-grande), ambas as estratégias de fine-tuning continuavam mostrando melhorias. Resultado notável: o modelo LoRA 13B alcançou BLEU de 0,779 em sequência e 0,350 em atividade no dataset extra-grande, comparável ao full 13B (0,769 e 0,347). Sequência consistentemente superou atividade em scores BLEU, refletindo menor complexidade estrutural.

**Scores SSIM**: Padrão semelhante emergiu. No dataset pequeno de atividade, baseline 7B alcançou apenas 0,279, enquanto full e LoRA 7B excederam 0,600. No dataset extra-grande, LoRA 13B alcançou extraordinário 0,942 em sequência e 0,891 em atividade (full 13B similarmente 0,934 e 0,878). Sugerindo que datasets maiores e estratégias de fine-tuning permitem capturar detalhes estruturais mais efetivamente.

### Eficiência Computacional

**Tabelas 4-7 detalham métricas**: Para atividade 7B full, pequeno=0,161h, médio=0,323h, grande=0,658h. Para sequência 7B full, pequeño=0,121h, médio=0,240h, grande=0,483h. Atividade requires ~1,3x mais tempo computacional devido complexidade. Steps por segundo: 7B full atividade 0,081 (pequeno) vs. sequência 0,108 (pequeno). FLOS aumenta substancialmente: 7B atividade pequeno=8,721×10¹³ vs. extra-grande=4,326×10¹⁴ (49,6x).

**Evaluation Time**: Baseado no número de pares imagem-prompt. Sequência: 2,708h (pequeno) até 54,167h (extra-grande). Atividade: 6,042h até 120,833h (extra-grande). Baseline não treinado alcançou piores tempos: 183,333h (extra-grande), devido respostas verbosas e imprecisas.

### Análise de Erros

**Erros de Sintaxe em Sequência**: Baseline 7B=0,343 (pequeno), 0,522 (médio). Full 7B=0,297 (pequeno). LoRA 13B=0,006 (extra-grande). Demonstra ef efetividade de fine-tuning em reduzir sintaxe quebrada.

**Erros de Sintaxe em Atividade**: Baseline 7B=0,623 (pequeno). Full 7B=0,012 (pequeno). LoRA 13B=0,006 (extra-grande). Atividade mais complexa mas améliora dramaticamente com fine-tuning.

**UML Absence**: Baseline 7B=0,0007 em pequeno (sequência e atividade). Fine-tuned=0,0 (eliminado). Fine-tuning efetivamente elimina geração de non-UML output.

**Diagram Mismatch**: Baseline 13B=0,75 atividade (pequeno), rising to 0,7538 (grande). Baseline 7B sequência=0,3567 (pequeno). Fine-tuned=0,0. Demonstra que fine-tuning força aderência a instruções de prompt e tipo correto.

**Tabela 8** resume ausência e mismatch em todos tamanhos/configurações.

### Avaliação em Dados Reais

Resultados em dados reais foram substancialmente mais modestos que em sintéticos. Atividade: BLEU original 7B=0,012 (à improvement mínimo para 0,038 extra-grande LoRA). SSIM=0,213 (original) até 0,643 (extra-grande LoRA). Sequência mostrou padrão similar. Figs. 14-16 visualizam limitações, destacando diferenças em terminologia, formatação e estrutura sintática. Achado crítico: synthetic data lacks realism em aspectos-chave.

## 9. Trabalhos Relacionados

O campo de geração automática de código a partir representações visuais tem crescido consideravelmente. **pix2code** (Beltramelli 2018) demonstrou conversão de screenshots GUI em código executável em iOS, Android e web, usando CNNs e LSTM networks para interpretar elementos GUI diretamente de imagens, contornando heurísticas complexas. **GUICG** (Cai et al. 2023) aprimorou componente localization through CNN-based target detection, atingindo melhorias de acurácia em datasets GUI em larga escala. **Ellis et al. (2018)** exploraram code generation a partir free-hand sketches usando modelo two-stage combinando CNNs com program synthesis, identificando primitivas geométricas e construindo representações estruturadas de código.

Para domínio específico UML, **ReSECDI** (Chen et al. 2022) identifica componentes UML core (classes, relacionamentos) em variados formatos, mas não gera código executável. **Conrardy & Cabot (2024)** recentemente exploraram image-based UML diagram generation usando LLMs como GPT-4 e CogVLM, fokusing em syntactic precision e design de prompts. Seu trabalho fornece ponto comparativo importante, embora focus em precisão sintática onde nosso trabalho balanceia eficiência computacional.

Em code generation mais ampla, **CodeCompose** (Meta, Murali et al. 2024) oferece sugestões de código real-time através context-aware predictions. **OpenAI Codex** (Chen et al. 2021), fine-tuned de GPT-3 em datasets GitHub, demonstra altos success rates em coding challenges. **Plot2Code** (Shi et al. 2024) e **Design2Code** (Wu et al. 2024) exploram conversão de gráficos científicos em código usando GPT-4, revelando declínio de performance com increasing visual complexity—achado que informa nossa hypothesis que MM-LLMs tuning é crítico.

Em fine-tuning eficiente, **LoRA** (Hu et al. 2021) revolucionou adaptation de modelos grandes através low-rank matrices, mantendo performance comparable ao full fine-tuning enquanto reduzindo drasticamente consumo de memória. Este trabalho é primeiro a sistematicamente aplicar e avaliar LoRA especificamente para UML-to-code em MM-LLMs.

## 10. Limitações

1. **Lacuna de Generalização Sintético-Realístico**: O maior achado limitante é que modelos treinados em dados sintéticos mostram performance significativamente degradada em dados reais. Exemplo: BLEU em dados reais atividade=0,038 (extragrande) versus 0,350 em sintético; SSIM=0,643 versus 0,891. Isso ocorre porque dados sintéticos usa labels aleatórios e semântica nonsensical, diferente de diagramas reais que refletem processos aplicação coerente (e.g., "loginAuthentication", "databaseQuery"). Sem dados reais em magnitude suficiente para treinamento, gap persiste.

2. **Tamanho Limitado de Dataset Real**: Apenas 57 diagramas reais (29 atividade, 28 sequência) foram disponíveis para testing. Insuficiente para retraining, limita robustez de avaliação de generalização e impede identificação completa de padrões reais que modelos falham capturar.

3. **Scope Limitado de Tipos Diagrama UML**: Estudo foca apenas em activity e sequence diagrams tipo. Class diagrams, state machine diagrams, use case diagrams e outros tipos UML não foram investigados. Generalizabilidade da abordagem para toda ecologia UML permanece incerta.

4. **Trade-off Computacional LoRA Não Otimizado**: Enquanto LoRA reduz parâmetros treináveis (memory footprint), encontrou-se trade-off: treinamento LoRA era ~1,5x mais lento que full fine-tuning (9h versus 5,95h em 13B atividade extra-grande) e consumia maiores FLOS (2,772×10¹⁵ versus 2,48×10¹⁵). Devido configurações hardware (batch size global fixo forçando maiores batch sizes per-device em fewer GPUs), eficiência LoRA teórica não foi completamente realizada.

5. **Métrica BLEU Limitações**: BLEU mede n-gram matching e pode não capturar completamente fidelidade estrutural ou corretude funcional UML. CodeBLEU ofereceria insights melhores mas é designed para linguagens programação tradicionais (Python, C), não UML. Adequação de BLEU para avaliação UML é questionável.

6. **Avaliação Limitada da Semântica**: Modelo nunca foi avaliado em capacidade de capturar semântica correta (e.g., gerar diagrama que realmente representa o processo descrito) versus só reproduzir sintaxe. Modelo poderia gerar PlantUML válido but semanticamente incorreto.

7. **Falta de Comparação Abrangente**: Apenas LLaVA-1.5 foi testado extensivamente. Sem comparações com GPT-4V, Claude's vision capabilities, Deepseek-R1, CogVLM, variações de LLaVA (NeXT, OneVision), perspectiva comparativa é limitada.

## 11. Trabalhos Futuros

1. **Melhorar Fidelidade Sintética**: Estruturar datasets sintéticos em torno domínios aplicação específicos (banking, e-commerce, authentication, web development) com terminologia domain-realistic e convenções nomenclatura realistas. Este direcionamento temático alinharia dados sintéticos com use cases reais, melhorando semântica.

2. **Incorporar Avaliação de Métricas Avançadas**: Estender além BLEU/SSIM para incluir CodeBLEU adaptado para UML, pass@k (avaliando corretude múltiplas saídas), e frameworks mutation-based testing (tipo EvalPlus) que identifiquem vulnerabilidades modelo.

3. **Expandir para Tipos Diagrama Adicionais**: Estender framework a class diagrams, state machine diagrams, use cases, component diagrams, includendo multi-diagram workflows.

4. **Benchmark Modelos Multimodais Alternativos**: Investigar e comparar LLaVA-NeXT, LLaVA-OneVision (multi-resolution, advanced OCR), além de CogVLM, Claude Vision, Deepseek-R1, proporcionando visão comparativa arquitetura.

5. **Fine-tuning com Dados Reais Aumentados**: Coletar e anotar mais diagramas reais (objetivo 500+ exemplos), usar para fine-tuning ou mixing com sintéticos, avaliando impacto em generalização.

6. **Otimização de Pipeline LoRA**: Investigar configurações hardware/batch alternativas e algoritmos fine-tuning otimizados para superar trade-off computacional observado, realizando plenamente eficiência teórica LoRA.

7. **Avaliação de Corretude Semântica**: Desenvolver framework para avaliar se diagramas gerados refletem corretamente semântica do input domain, além syntactic validity.

8. **Aplicação em Reverse Engineering Legado**: Testar abordagem em bases código legada real (COBOL, Fortran) onde documentação de design original é perdida, avaliando viabilidade de recuperação design intent.

## 12. Referências Citadas - Principais

1. Beltramelli, T. (2018). "Pix2code: Generating code from a graphical user interface screenshot." In Proceedings of the ACM SIGCHI Symposium on Engineering Interactive Computing Systems (pp. 1-6).

2. Booch, G., Rumbaugh, J. E., & Jacobson, I. (1998). "The Unified Modeling Language User Guide." Journal of Database Management, 10, 51-52.

3. Cai, B., Luo, J., & Feng, Z. (2023). "A novel code generator for graphical user interfaces." Scientific Reports, 13.

4. Chen, M., Tworek, J., Jun, H., et al. (2021). "Evaluating large language models trained on code." arXiv:2107.03374.

5. Chen, F., Zhang, L., Lian, X., & Niu, N. (2022). "Automatically recognizing the semantic elements from UML class diagram images." Journal of Systems and Software, 193, 111431.

6. Chung, H. W., et al. (2022). "Scaling instruction-finetuned language models." arXiv:2210.11416v5.

7. Conrardy, A., & Cabot, J. (2024). "From image to UML: First results of image based UML diagram generation using LLMs." arXiv:2404.11376v2.

8. DeepSeek-AI et al. (2025). "DeepSeek-R1: Incentivizing reasoning capability in LLMs via reinforcement learning." arXiv:2501.12948.

9. Devlin, J., Chang, M.-W., Lee, K., & Toutanova, K. (2018). "BERT: Pre-training of deep bidirectional transformers for language understanding." arXiv:1810.04805.

10. Ellis, K., Ritchie, D., Solar-Lezama, A., & Tenenbaum, J. (2018). "Learning to infer graphics programs from hand-drawn images." Advances in Neural Information Processing Systems, 31.

11. Hu, E. J., Shen, Y., Wallis, P., et al. (2021). "LoRA: Low-rank adaptation of large language models." arXiv:2106.09685v2.

12. Koç, H., Erdoğan, A. M., Barjakly, Y., & Peker, S. (2021). "UML diagrams in software engineering research: A systematic literature review." Proceedings, 74(1).

13. Li, B., Zhang, Y., Guo, D., et al. (2024). "LLaVA-OneVision: Easy visual task transfer." arXiv:2408.03326v3.

14. Liu, H., Li, C., Li, Y., & Lee, Y. J. (2024). "Improved baselines with visual instruction tuning." In Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (pp. 26296-26306).

15. Liu, H., Li, C., Wu, Q., & Lee, Y. J. (2024). "Visual instruction tuning." Advances in Neural Information Processing Systems, 36.

16. Liu, J., Xia, C. S., Wang, Y., & Zhang, L. (2023). "Is your code generated by ChatGPT really correct? Rigorous evaluation of large language models for code generation." In Advances in Neural Information Processing Systems (pp. 21558-21572).

17. LMSYS (2023). "Vicuna: An open-source chatbot impressing GPT-4 with 90% ChatGPT quality." https://lmsys.org/blog/2023-03-30-vicuna/

18. Lu, Y., & Alexandru, C. A. (2023). "Systematic review of UML diagramming software tools for higher education software engineering courses." In Proceedings of the 2023 Conference on United Kingdom & Ireland Computing Education Research.

19. Metzner, A. (2024). "Systematic teaching of UML and behavioral diagrams." In 2024 36th International Conference on Software Engineering Education and Training (pp. 1-5). IEEE.

20. Murali, V., et al. (2024). "AI-assisted code authoring at scale: Fine-tuning, deploying, and mixed methods evaluation." Proceedings of the ACM on Software Engineering, 1(FSE).

21. Papineni, K., Roukos, S., Ward, T., & Zhu, W.-J. (2002). "BLEU: a method for automatic evaluation of machine translation." In Proceedings of the 40th Annual Meeting on Association for Computational Linguistics (pp. 311-318).

22. Radford, A., Kim, J. W., et al. (2021). "Learning transferable visual models from natural language supervision." arXiv:2103.00020.

23. Radford, A., Narasimhan, K., Salimans, T., & Sutskever, I. (2018). "Improving language understanding by generative pre-training." OpenAI.

24. Raffel, C., Shazeer, N., Roberts, A., et al. (2020). "Exploring the limits of transfer learning with a unified text-to-text transformer." Journal of Machine Learning Research, 21(140), 1-67.

25. Ren, S., Guo, D., Lu, S., et al. (2020). "CodeBLEU: a method for automatic evaluation of code synthesis." arXiv:2009.10297v2.

26. Shi, C., Yang, C., Liu, Y., et al. (2024). "ChartMimic: Evaluating LMM's cross-modal reasoning capability via chart-to-code generation." arXiv:2406.09961.

27. Wang, Z., Bovik, A., Sheikh, H., & Simoncelli, E. (2004). "Image quality assessment: from error visibility to structural similarity." IEEE Transactions on Image Processing, 13(4), 600-612.

28. Wang, W., Lv, Q., Yu, W., et al. (2024). "CogVLM: Visual expert for pretrained language models." arXiv:2311.03079v2.

29. Wu, C., Ge, Y., Guo, Q., et al. (2024). "Plot2Code: A comprehensive benchmark for evaluating multi-modal large language models in code generation from scientific plots." arXiv:2405.07990.

30. Zhang, S., Chen, Z., Shen, Y., et al. (2023). "Planning with large language models for code generation." arXiv:2303.05510.

## 13. Sobre os Autores

**Averi Bates** é doutoranda na School of Computer Science da Universidade de Oklahoma, com foco em machine learning e processamento de imagens. É pesquisadora principal do estudo, responsável por metodologia, desenvolvimento software, validação formal, análise dados, curação de dados e documentação. Possui patent relacionado ao trabalho emitida pela Universidade de Oklahoma.

**Ryan Vavricka** é aluno na Universidade de Oklahoma, contribuindo a curação de dados e desenvolvimento software. Responsável por componentes técnicos da implementação e validação experimental.

**Shane Carleton** é Enterprise Architect em MapLarge, fornecedor senior de supervisão técnica, administração de projeto e aquisição de funding. Trabalha na interseção entre pesquisa acadêmica e aplicações industry, trazendo perspectiva prática à pesquisa. Possui patent emitida pela Universidade de Oklahoma relacionado ao trabalho.

**Ruosi Shao** é pesquisador na School of Communication, Florida State University, contribuindo revisão e edição técnica do artigo, trazendo perspectiva interdisciplinar sobre comunicação de sistemas complexos.

**Chongle Pan** (correspondência: cpan@ou.edu) é professor assistente na School of Computer Science, Universidade de Oklahoma. Fornece supervisão conceitual, administração de projeto, desenvolvimento metodologia e orientação geral. Possui patent emitida pela Universidade de Oklahoma relacionado ao trabalho.

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA

Este trabalho possui profunda relevância para modernização de sistemas legados e mainframe por múltiplas razões críticas:

**Recuperação de Design Intent**: Sistemas legados frequentemente carecem de documentação UML ou design specifications digitalizadas. Muitos existem apenas em formato PDF ou papel, produto de decades de manutenção sem atualização de design. Esta abordagem oferece meio de recuperar design intent original ou atual através reverse engineering visual, automatizando um processo que seria extremamente manual e sujeito-a-erro.

**Aceleração de Refactoring e Modernização**: Para migrar código COBOL ou Fortran legado para arquiteturas modernas (microserviços, cloud), arquitetos precisam entender fluxos de controle e interações de sistema atuais. Geração automática de diagramas UML a partir código existente (ou vice-versa) comprime timeline de análise, permitindo focando recursos escassos em design de target architecture versus engenharia reversa.

**Documentação Viva e Sincronizada**: Uma vez diagramas legados são convertidos em código UML computável e versionado, podem ser mantidos sincronizado com implementação real através CI/CD pipelines, eliminando problema clássico onde documentação diverge de código—problema partic critíco em sistemas que já sofrem dessincronização décadas.

**Automação de Código-Generation para Novas Plataformas**: Com UML code generation automatizada, próxima geração de modelos pode refinar processo, potencialmente gerando templates para linguagens target (Java, Go, Rust) diretamente de diagramas existentes, acelerando conversão COBOL→Java migrations.

**Economia de Custos**: Modernização de mainframe é intensivo em trabalho manual. Reduzindo manual diagram interpretation e code generation, impacto econômico é significante. Study demonsra 13B LoRA modelo alcança 0,779 BLEU/0,942 SSIM em sequência diagrams—necessário validar em legacy artifacts, mas indica possibilidade.

**Conformidade e Auditoria**: Sistemas legados críticos para bancos, seguradoras, utilities frequentemente precisam manter documentação precisa para compliance regulatória. Automação garante documentação é atualizada sistemáticamente versus manualmente, reduzindo audit risk.

**Desafio Principal**: Generalização de dados sintéticos para reais é o limitador principal. Diagramas legados podem ter stylistic variations significativas, non-standard notations, e domínio-específicas extensions. Treinamento modelo em dados sintéticos bem-estruturado não captura esses artifacts. Futuros trabalhos devem focar em técnicas domain adaptation e active learning para superar gap.

## 15. Citações-Chave

1. "The Unified Modeling Language is a standardized visual language widely used for modeling and documenting the design of software systems. Although many tools are available that generate UML diagrams from UML code, generating executable UML code from image-based UML diagrams remains challenging."

2. "In legacy systems, UML diagrams and corresponding code may become inaccessible, leading to outdated documentation and increasing manual reconstruction efforts. For instance, a bank modernizing its legacy transaction processing system may only have outdated PDFs and scattered notes of its original UML diagrams."

3. "The multimodal approach offers significant advantages for scalability and adaptability. As UML diagrams evolve during iterative development, MM-LLMs can extract meaningful information from incomplete or partially updated diagrams, ensuring consistency across workflows like design validation, automated code generation, and documentation."

4. "By leveraging MM-LLMs' ability to interpret visual UML components and generate executable code, this work addresses the limitations of existing tools. Specifically, the study develops a scalable framework to evaluate model performance across dataset sizes and UML complexities."

5. "Larger models, particularly the 13B configurations, outperformed smaller models across most metrics, demonstrating lower syntax error rates and greater fidelity to ground truth diagrams. Sequence diagrams achieved higher BLEU scores, but their SSIM scores suffered due to syntax errors that degraded visual fidelity."

6. "Fine-tuning eliminated UML absence errors and reduced diagram mismatches, with only baseline models displaying non-zero UML absence scores. This demonstrates the effectiveness of larger datasets and fine-tuning techniques in improving UML diagram generation accuracy."

7. "While LoRA fine-tuning significantly reduces the number of trainable parameters and lowers memory consumption, our findings highlight an important trade-off: increased training time and higher total FLOPs compared to full fine-tuning."

8. "The BLEU metric, introduced by Papineni et al. (2002), is widely used for evaluating text generation tasks. It measures the similarity between generated text and a reference by comparing n-grams, offering a quantitative measure of syntactic accuracy."

9. "The discrepancy is likely due to differences in naming structure and semantic coherence, as the synthetic data was generated using randomized labels. Nonetheless, the experiment demonstrates the feasibility of using synthetic data for this task and highlights opportunities for improving generalization."

10. "Our contributions demonstrate the potential of intelligent, scalable AI systems to automate complex design tasks and bridge theoretical advances with practical applications. The framework offers software engineering solutions and broader fields requiring structured and dynamic representations, including healthcare, education, and industrial automation."

## 16. Análise Crítica

Este trabalho representa contribuição metodológica sólida ao problema de automação UML diagram-to-code através aplicação rigorosa de MM-LLMs. Strengths incluem: (1) framework dual-métrica (BLEU/SSIM) que captura tanto precisão textual quanto fidelidade visual; (2) avaliação sistemática de dois fine-tuning approaches (completo vs. LoRA), validando tradeoffs; (3) dataset sintético escalável com rastreabilidade completa; (4) análise error detalhada categorizando tipos falhas específicas.

No entanto, limitações significativas impedem esse como breakthrough prático imediato. Principal: **lacuna synthetic-to-real** é substancial. BLEU/SSIM em dados reais (0,038 BLEU atividade) são apenas 10% do desempenho sintético (0,350), sugerindo modelo aprendeu artifacts sintéticos específicos em vez de representações UML generalizada. Publicação não testa em diagramas legados reais—contexto crítico onde aplicação teria maior impacto.

Segundo, escolha de BLEU como métrica primária é questionável para UML. BLEU mede n-gram similarity, capturando syntactic accuracy mas não fidelidade estrutural ou corretude semântica. Um modelo poderia gerar PlantUML sintaticamente válido que falha capturar fluxos de controle/interações corretamente. CodeBLEU, pass@k, ou mutation-based testing ofereceriam insights superiores.

Terceiro, fine-tuning LoRA revelou trade-off computational não esperado: LoRA foi 1,5x mais lento (9h vs 5,95h) e usou maiores FLOPs (2,772×10¹⁵ vs 2,48×10¹⁵) que full fine-tuning. Embora memory-efficient, isso questiona viabilidade LoRA para deployments onde latência training importa. Configurações hardware suboptimal aparentemente prejudicaram realização do potencial teórico LoRA.

Quarto, escopo é limitado: apenas activity e sequence diagrams. Cobertura tipo diagrama completa seria necessária para system modernization real.

Apesar limitações, trabalho fornece foundation válida e demonstrates feasibility core da abordagem. Direções futuras mencionadas—estruturando dados sintéticos tematicamente, incorporando dados reais, testando modelos alternativos—são credíveis pathways para superar gaps observados. Para campo de modernização legado especificamente, aplicação prática requer validação extensiva em corpora legado real (mainframe COBOL, arquivos AS/400) que paper não fornece. Assim, contribution é teórico-metodológica mais que pragmática neste momento, mas groundwork útil para pesquisa subsequent.

---

*Sumário acadêmico em português brasileiro criado em conformidade com padrões de dissertação de mestrado, baseado em leitura integral do artigo publicado em Machine Learning with Applications 20 (2025), com foco em relevância para modernização de sistemas legados e mainframe.*