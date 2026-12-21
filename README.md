# Purchase Order Board & Retail Supplier Follow-up

An Excel, Power Query, and Outlook workflow concept for organizing purchase-order status updates from fictional electronics supplier email replies and triaging delivery status. It brings follow-up work, order timelines, periodic snapshots, and AI-assisted draft summaries into a portfolio case built with synthetic examples.

## English

### Context

Purchase-order updates from fictional electronics suppliers can arrive through email conversations. This case describes an Excel and Outlook workflow that organizes those replies into follow-up records and views. It is presented as a portfolio case; this README does not assert that every described function is deployed or live.

### Problem

Status updates in separate replies can make it difficult to see the latest follow-up, the conversation history, and which orders need attention. A follow-up process also needs views for overdue orders, month and distribution-center filters, workload, and periodic changes.

### Solution

The workflow combines advanced Excel, Power Query, Outlook, and AI-assisted summaries. Its described features include a daily follow-up sheet and work queue, overdue-order tracking, month and distribution-center filters, and a workload view. Power Query consolidation retains the latest follow-up while preserving a conversation timeline per order. Periodic snapshots include per-order summaries, changes since the previous file, received-order classification, and monthly follow-up counts. AI-assisted conversation summaries are drafts for human verification.

### Data flow and architecture

1. Outlook email replies provide the purchase-order status updates being tracked.
2. Power Query consolidates the follow-up information by order, retaining its latest follow-up and conversation timeline.
3. Excel presents the daily sheet and work queue, overdue orders, month and distribution-center filters, and workload view.
4. Periodic snapshot files support per-order summaries, comparison with the previous file, received-order classification, and monthly follow-up counts.
5. AI-assisted conversation summaries are drafted for human review before use.

**Package artifacts:** [P5 case page](https://viniciusfreitas0.github.io/cases/p5-purchase-order-follow-up/) · [Workflow diagram](docs/workflow.png) · [Mermaid source](docs/workflow.mmd) · [Power Query example](power-query/latest_followup.m) · [Synthetic replies](samples/followup_replies_synthetic.csv)

### Technical decisions

- **Excel and Power Query:** Keep consolidation and work views within the stated spreadsheet workflow.
- **Latest update plus timeline:** Show the latest follow-up without discarding the order's conversation history.
- **Periodic snapshots:** Make it possible to summarize each order and identify changes relative to the previous file.
- **AI summaries as drafts:** Require human verification rather than treating generated summaries as authoritative records.

### Evidence and outcome

The deliverable described here is a workflow specification for a daily queue, consolidated order follow-ups, periodic snapshots, and draft conversation summaries. No measured operational outcome is provided.

**Measured impact:** [IMPACT TO FILL WITH VERIFIED EVIDENCE]

### Privacy, limitations, and synthetic data

All example data for this case are **100% synthetic**. No real financial numbers or messages are included. No real names, credentials, paths, or system URLs are included. AI-assisted email summaries are drafts and must be verified by a person. Implementation status and measured impact are not established by this README; the case does not claim that every described function is live.

### Reproducibility outline

A local reproducibility walkthrough can use the included synthetic Outlook-style reply examples, consolidate them by order with the Power Query example, and follow the workflow diagram. A fuller Excel implementation could add periodic snapshots, summaries, change comparisons, received-order classification, and monthly follow-up counts. Any AI-generated email summary must remain a clearly labeled draft for human verification; the package does not include a production workbook or live Outlook integration.

- [P5 case page](https://viniciusfreitas0.github.io/cases/p5-purchase-order-follow-up/)
- [Workflow diagram](docs/workflow.png) · [Mermaid source](docs/workflow.mmd)
- [Power Query example](power-query/latest_followup.m) · [Synthetic replies](samples/followup_replies_synthetic.csv)

## Português (Brasil)

### Contexto

Atualizações de pedidos de compra podem chegar por conversas de e-mail. Este caso descreve um fluxo de trabalho com Excel e Outlook que organiza essas respostas em registros e visualizações de acompanhamento. Ele é apresentado como um caso de portfólio; este README não afirma que todas as funções descritas estejam implantadas ou em operação.

### Problema

Atualizações de status em respostas separadas podem dificultar a identificação do acompanhamento mais recente, do histórico da conversa e dos pedidos que precisam de atenção. O processo também precisa de visualizações para pedidos atrasados, filtros por mês e centro de distribuição, carga de trabalho e mudanças periódicas.

### Solução

O fluxo combina Excel avançado, Power Query, Outlook e resumos assistidos por IA. As funcionalidades descritas incluem uma planilha diária e fila de trabalho, acompanhamento de pedidos atrasados, filtros por mês e centro de distribuição e uma visualização da carga de trabalho. A consolidação no Power Query mantém o acompanhamento mais recente e preserva uma linha do tempo da conversa por pedido. Os snapshots periódicos incluem resumos por pedido, mudanças desde o arquivo anterior, classificação de pedidos recebidos e contagens mensais de acompanhamentos. Os resumos de conversas assistidos por IA são rascunhos para verificação humana.

### Fluxo de dados e arquitetura

1. As respostas por e-mail no Outlook fornecem as atualizações de status dos pedidos de compra acompanhados.
2. O Power Query consolida as informações de acompanhamento por pedido, mantendo o acompanhamento mais recente e a linha do tempo da conversa.
3. O Excel apresenta a planilha diária e a fila de trabalho, os pedidos atrasados, os filtros por mês e centro de distribuição e a visualização da carga de trabalho.
4. Arquivos de snapshot periódicos apoiam resumos por pedido, comparação com o arquivo anterior, classificação de pedidos recebidos e contagens mensais de acompanhamentos.
5. Os resumos de conversas assistidos por IA são rascunhados para revisão humana antes do uso.

**Artefatos do pacote:** [Página do case P5](https://viniciusfreitas0.github.io/cases/p5-purchase-order-follow-up/) · [Diagrama do fluxo](docs/workflow.png) · [Fonte Mermaid](docs/workflow.mmd) · [Exemplo Power Query](power-query/latest_followup.m) · [Respostas sintéticas](samples/followup_replies_synthetic.csv)

### Decisões técnicas

- **Excel e Power Query:** Manter a consolidação e as visualizações de trabalho no fluxo de planilhas descrito.
- **Atualização mais recente e linha do tempo:** Exibir o acompanhamento mais recente sem descartar o histórico da conversa do pedido.
- **Snapshots periódicos:** Permitir resumir cada pedido e identificar mudanças em relação ao arquivo anterior.
- **Resumos de IA como rascunhos:** Exigir verificação humana, sem tratar resumos gerados como registros definitivos.

### Evidências e resultado

O entregável descrito é uma especificação de fluxo para fila diária, acompanhamentos consolidados de pedidos, snapshots periódicos e rascunhos de resumos de conversas. Não há resultado operacional medido informado.

**Impacto medido:** [IMPACTO A PREENCHER COM EVIDÊNCIAS VERIFICADAS]

### Privacidade, limitações e dados sintéticos

Todos os dados de exemplo deste caso são **100% sintéticos**. Não há números financeiros ou mensagens reais. Não são incluídos nomes reais, credenciais, caminhos ou URLs de sistemas. Os resumos de e-mails assistidos por IA são rascunhos e devem ser verificados por uma pessoa. Este README não estabelece o status da implementação nem o impacto medido; o caso não afirma que todas as funções descritas estejam em operação.

### Esboço de reprodutibilidade

Um roteiro local pode usar as respostas sintéticas incluídas, consolidá-las por pedido com o exemplo Power Query e acompanhar o diagrama do fluxo. Uma implementação mais completa em Excel poderia acrescentar snapshots periódicos, resumos, comparação de mudanças, classificação de pedidos recebidos e contagens mensais. Qualquer resumo de e-mail gerado deve permanecer claramente identificado como rascunho para verificação humana; o pacote não inclui pasta de trabalho de produção nem integração ativa com Outlook.

- [Página do case P5](https://viniciusfreitas0.github.io/cases/p5-purchase-order-follow-up/)
- [Diagrama do fluxo](docs/workflow.png) · [Fonte Mermaid](docs/workflow.mmd)
- [Exemplo Power Query](power-query/latest_followup.m) · [Respostas sintéticas](samples/followup_replies_synthetic.csv)

---

**Portfolio / Portfólio:** [https://viniciusfreitas0.github.io/](https://viniciusfreitas0.github.io/) · [English version](https://viniciusfreitas0.github.io/?lang=en) · **LinkedIn:** [https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/](https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/)
