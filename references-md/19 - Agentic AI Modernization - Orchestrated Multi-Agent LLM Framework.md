# Agentic AI Modernization: Transforming Legacy Systems Through Orchestrated Multi-Agent LLM Framework

## 1. Metadados

| Campo | Valor |
|---|---|
| Título | Agentic AI Modernization: Transforming Legacy Systems Through Orchestrated Multi-Agent LLM Framework |
| Autores | Não identificados (PDF impresso do navegador, sem texto extraível) |
| Ano | 2025 (estimado, impresso em 22/03/2026) |
| Publicação | Não identificado |
| Tipo | Artigo de Periódico |
| DOI/ISBN | Não disponível |
| Páginas | 24 |
| Instituições | Não identificadas |

## 2. Palavras-chave

- Agentic AI
- Multi-Agent LLM Framework
- Legacy System Modernization
- Orchestrated Agents
- Large Language Models
- Software Transformation

## 3. Resumo

⚠️ **Nota importante**: Este PDF foi gerado via "Microsoft: Print To PDF" a partir de um navegador web (24 páginas), resultando em conteúdo inteiramente baseado em imagem, sem texto extraível via ferramentas automáticas de extração. As informações a seguir são inferidas a partir do título completo do documento, dos metadados do PDF e do contexto da área de pesquisa.

O artigo aborda a aplicação de frameworks multi-agente baseados em Large Language Models (LLMs) para a modernização de sistemas legados, utilizando o paradigma emergente de Agentic AI. O conceito central é que a modernização de software legado — tarefa notoriamente complexa envolvendo análise de código, extração de regras de negócio, tradução de linguagem, reestruturação arquitetural e validação — pode ser decomposta e delegada a múltiplos agentes de IA especializados, cada um com capacidades distintas, que colaboram de forma orquestrada para executar o processo de transformação.

A abordagem "agentic" difere de abordagens de prompt único a LLMs ao conferir autonomia parcial aos agentes: cada agente pode planejar sub-tarefas, executar ações (como leitura de código, geração de testes, consultas a documentação), avaliar resultados intermediários e solicitar correções, simulando um workflow de equipe de engenharia de software. O framework de orquestração coordena a interação entre agentes, gerencia dependências entre tarefas e garante consistência do output final.

Em 24 páginas, o trabalho provavelmente inclui: definição da arquitetura multi-agente, descrição dos papéis dos agentes especializados (ex.: agente de análise estática, agente de tradução de código, agente de geração de testes, agente de documentação), protocolo de comunicação inter-agente, mecanismo de orquestração, e possivelmente estudos de caso ou avaliações empíricas demonstrando a eficácia da abordagem em cenários de modernização.

## 4. Contexto e Motivação

A modernização de sistemas legados representa um dos maiores desafios na engenharia de software contemporânea. Organizações ao redor do mundo mantêm trilhões de linhas de código em COBOL, Fortran, PL/I e outras linguagens legadas rodando em mainframes que processam operações críticas de negócio. A escassez crescente de profissionais especializados nestas tecnologias, combinada com a necessidade de integração com arquiteturas modernas (cloud, microserviços, APIs REST), torna a modernização uma necessidade urgente.

LLMs como GPT-4, Claude, Gemini e Llama demonstraram capacidades impressionantes em compreensão e geração de código, mas abordagens de prompt único são insuficientes para a complexidade de modernização de sistemas reais com milhares de programas interdependentes. O paradigma de Agentic AI — onde agentes autônomos baseados em LLMs operam com ferramentas, memória e capacidade de planejamento — oferece uma solução para esta limitação, permitindo decomposição de tarefas complexas em sub-tarefas gerenciáveis por agentes especializados.

A motivação deste trabalho reside na proposta de um framework arquitetural que orquestre múltiplos agentes LLM para realizar a modernização end-to-end de sistemas legados, abordando a complexidade inerente ao problema através de especialização e coordenação.

## 5. Fundamentação Teórica

O trabalho se fundamenta em múltiplos domínios do conhecimento:

**Agentic AI**: Paradigma emergente em IA onde modelos de linguagem são equipados com capacidades de ação autônoma, incluindo uso de ferramentas (tool use), memória de longo prazo, planejamento multi-etapa e raciocínio. Frameworks como LangChain, AutoGen (Microsoft), CrewAI e MetaGPT exemplificam esta tendência. A distinção entre "AI assistiva" (responde a prompts) e "AI agentic" (executa tarefas autonomamente) é central ao trabalho.

**Sistemas Multi-Agente (MAS)**: Campo clássico da IA distribuída que estuda como agentes autônomos interagem, cooperam e negociam para resolver problemas complexos. Conceitos como coordenação, comunicação inter-agente, especialização de papéis e emergência de comportamentos coletivos inteligentes são fundamentais para a arquitetura proposta.

**Modernização de Software Legado**: Corpo de conhecimento sobre estratégias de transformação de sistemas (wrapping, re-engineering, re-platforming, re-hosting, re-writing), com destaque para abordagens incrementais como Chicken Little (Brodie & Stonebraker, 1995) e Butterfly (Wu et al., 1997).

**Engenharia Reversa e Compreensão de Código**: Técnicas para extrair especificações de alto nível a partir de código-fonte, incluindo análise de fluxo de dados, detecção de padrões, extração de regras de negócio e reconstrução de modelos arquiteturais.

**LLMs para Engenharia de Software**: Pesquisa crescente sobre uso de modelos de linguagem para tarefas como geração de código (GitHub Copilot, CodeLlama), tradução entre linguagens, detecção de bugs, geração de testes e documentação automática.

## 6. Metodologia

Com base no título e escopo inferido (24 páginas), a metodologia provavelmente combina:

1. **Design Science Research**: Proposição e construção de um artefato (o framework multi-agente) como contribuição principal, seguido de avaliação.

2. **Arquitetura Multi-Agente**: Definição de agentes especializados, como:
   - **Agente Analisador**: Responsável por análise estática e compreensão do código legado
   - **Agente de Extração de Regras**: Identifica e documenta regras de negócio embutidas no código
   - **Agente Tradutor**: Converte código entre linguagens (ex.: COBOL → Java)
   - **Agente de Testes**: Gera e executa suítes de teste para validar equivalência funcional
   - **Agente de Documentação**: Produz documentação técnica do sistema modernizado
   - **Agente Orquestrador**: Coordena todos os demais, gerencia dependências e resolve conflitos

3. **Protocolo de Orquestração**: Definição de mecanismos de comunicação, sequenciamento de tarefas e tratamento de erros entre agentes.

4. **Avaliação Empírica**: Possivelmente inclui estudos de caso ou experimentos com sistemas legados específicos para demonstrar viabilidade e eficácia do framework.

## 7. Principais Contribuições

Com base no escopo inferido:

1. **Framework arquitetural multi-agente** para modernização orquestrada de sistemas legados usando LLMs
2. **Definição de papéis especializados** para agentes em diferentes aspectos da modernização
3. **Protocolo de orquestração** para coordenação e comunicação entre agentes
4. **Demonstração conceitual** de que Agentic AI pode abordar a complexidade da modernização de software legado de forma mais eficaz que abordagens monolíticas de prompts a LLMs
5. **Possível avaliação empírica** com estudos de caso

## 8. Resultados e Avaliação

⚠️ Resultados específicos não disponíveis devido ao formato de imagem do PDF.

Dada a extensão de 24 páginas, é provável que o artigo apresente:

- Descrição detalhada da arquitetura do framework
- Avaliação comparativa entre abordagem multi-agente e abordagens de prompt único
- Métricas de qualidade de código gerado (compilabilidade, equivalência funcional, cobertura de testes)
- Casos de uso demonstrativos com código legado
- Discussão qualitativa sobre vantagens e desafios da abordagem

## 9. Trabalhos Relacionados

O artigo se situa na interseção de várias áreas ativas de pesquisa:

- **XMainframe** (Dau et al., 2024): LLM especializado para modernização de mainframes, com abordagem de modelo único
- **Code Reborn** (Bandarupalli, 2025): Modernização COBOL-Java com IA, mas sem framework multi-agente
- **AutoGen** (Wu et al., 2023, Microsoft): Framework genérico multi-agente para conversas e tarefas com LLMs
- **MetaGPT** (Hong et al., 2023): Framework multi-agente que simula empresa de software
- **MDRE-LLM** (Boronat & Mustafa, 2025): Ferramenta para engenharia reversa com LLMs, focada em avaliação

## 10. Limitações

Limitações prováveis (inferidas):

- Custo computacional de múltiplos agentes LLM rodando em paralelo
- Latência na comunicação inter-agente
- Dependência de APIs comerciais de LLMs (custos, limites de taxa)
- Possível propagação de erros entre agentes
- Desafios de debugging e rastreabilidade quando múltiplos agentes contribuem para o output
- Escalabilidade para sistemas legados com milhões de linhas de código

## 11. Trabalhos Futuros

Direções futuras prováveis:

- Refinamento de papéis de agentes para domínios específicos (COBOL financeiro, PL/I seguros, etc.)
- Integração com ferramentas de CI/CD para modernização contínua
- Mecanismos de aprendizado por reforço para melhoria iterativa dos agentes
- Extensão para modernização de dados (schemas, bases de dados hierárquicas → relacionais)
- Estudos de caso em escala industrial

## 12. Referências Citadas (Principais)

⚠️ Referências específicas não extraíveis do PDF. Referências prováveis baseadas no domínio:

1. Brodie, M. L., & Stonebraker, M. (1995) - Migrating Legacy Systems
2. Wu, B. et al. (1997) - The Butterfly Methodology
3. OpenAI (2023/2024) - GPT-4 Technical Report
4. Wu, Q. et al. (2023) - AutoGen: Enabling Next-Gen LLM Applications
5. Hong, S. et al. (2023) - MetaGPT: Multi-Agent Framework
6. Dau, H.-T. et al. (2024) - XMainframe: LLM for Mainframe Modernization
7. Anthropic (2024) - Claude Model Documentation
8. Park, J. S. et al. (2023) - Generative Agents: Interactive Simulacra
9. Bisbal, J. et al. (1999) - Legacy Information Systems: Issues and Directions
10. Lyu, Z. et al. (2025) - A Large Language Model for Mainframe Modernization

## 13. Sobre os Autores

Não identificados. O artigo foi acessado via navegador web e salvo como PDF em 22/03/2026. A publicação provavelmente é de 2025 ou início de 2026.

## 14. Relevância para Modernização de Sistemas Legados/Mainframe com IA

Este artigo é **diretamente e altamente relevante** para o tema de pesquisa de modernização de mainframes usando IA. A relevância se manifesta em múltiplas dimensões:

**Relevância Direta**: O foco explícito em "transforming legacy systems" posiciona este trabalho no núcleo da pesquisa sobre modernização de mainframes. A abordagem multi-agente é particularmente pertinente porque a modernização de mainframes é inerentemente uma tarefa multi-facetada que envolve simultaneamente: compreensão de código COBOL/PL/I, extração de regras de negócio, tradução para linguagens modernas, reestruturação arquitetural (monólito → microserviços), migração de dados (VSAM/IMS/DB2 → bases cloud-native) e validação funcional.

**Avanço Paradigmático**: O paradigma Agentic AI representa uma evolução significativa em relação a abordagens de LLM "single-shot" para modernização. Enquanto ferramentas como XMainframe (Dau et al., 2024) treinam um LLM monolítico para tarefas de mainframe, a abordagem multi-agente permite: (a) especialização de cada agente em uma tarefa específica, (b) uso de diferentes LLMs para diferentes agentes conforme adequação, (c) incorporação de ferramentas externas (analisadores estáticos, compiladores, test runners) no loop de ação dos agentes, e (d) rastreabilidade de decisões por agente para auditoria.

**Impacto Societário**: A modernização de mainframes com frameworks multi-agente tem potencial de impacto significativo na sociedade, pois mainframes processam operações críticas de bancos, governos, seguradoras e empresas de telecomunicações. A redução de custo e risco de modernização pode viabilizar a transformação digital de organizações que atualmente dependem de infraestrutura legada operada por profissionais em vias de aposentadoria.

**Aplicação ao Pipeline de Pesquisa**: A arquitetura multi-agente proposta pode servir como modelo para o pipeline de modernização que constitui o objeto de pesquisa da dissertação, oferecendo uma abordagem escalável e modular para integrar LLMs em diferentes etapas do processo de transformação de código mainframe.

## 15. Citações-Chave

⚠️ Citações diretas não disponíveis devido ao formato de imagem do PDF.

Elementos textuais derivados do título completo (extraído dos metadados):

> "Agentic AI Modernization: Transforming Legacy Systems Through Orchestrated Multi-Agent LLM Framework"

## 16. Análise Crítica

**Pontos Fortes Inferidos**:
- Tema altamente relevante e inovador, na confluência de Agentic AI e modernização de software legado
- Extensão de 24 páginas sugere trabalho substancial com detalhamento técnico
- Abordagem multi-agente é fundamentalmente mais adequada para a complexidade da modernização do que abordagens monolíticas
- O paradigma de orquestração permite modularidade e extensibilidade

**Pontos Fracos**:
- **Limitação fundamental desta análise**: O PDF é baseado em imagem, impossibilitando análise detalhada do conteúdo real. Todas as inferências acima são educadas, mas não verificadas
- A abordagem multi-agente, embora promissora, pode sofrer de overhead de coordenação que limite escalabilidade prática
- O campo de Agentic AI para modernização de software é muito recente (2024-2025), com pouca validação industrial em larga escala

**Recomendação**: Buscar a versão digital (texto) do artigo para análise completa. Dado o título e escopo, este trabalho é potencialmente uma das referências mais relevantes para a dissertação, especificamente pela interseção de Agentic AI + modernização de legados que aborda diretamente o objeto de pesquisa.
