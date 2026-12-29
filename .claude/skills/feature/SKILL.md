---
name: feature
description: Conduz uma feature do requisito à implementação, com entrevista, resumo confirmado e design aprovado antes do código.
argument-hint: <descrição da feature>
disable-model-invocation: true
---

# Fluxo de feature

Pedido do usuário: $ARGUMENTS

Se o pedido acima estiver vazio, peça a descrição e espere.

Siga as etapas em ordem. Não edite arquivos do projeto antes da etapa 5. As etapas 3 e 4 só terminam com a aprovação explícita do usuário: responder a uma pergunta ou pedir um ajuste não é aprovar.

## 1. Entender o contexto

Leia o código relacionado ao pedido antes de perguntar qualquer coisa.

## 2. Entrevistar

Use a skill `grill-me:grill-me` para levantar os requisitos. Se ela não estiver disponível, entreviste por conta própria: uma pergunta por vez, cada uma com a sua recomendação.

- Pergunte só o que o código não responde.
- Continue até não restar decisão em aberto que mude o comportamento.
- Cubra o que se aplicar: regras de negócio, casos de borda, dados já existentes no banco (migration) e no backup, e efeito em saldos, extrato, faturas e relatórios.

## 3. Resumir o combinado

Descreva tudo o que foi entendido:

- objetivo;
- comportamento e regras;
- casos de borda;
- impacto em dados e em outras telas;
- o que fica de fora.

Peça a confirmação. Se o usuário corrigir algo, atualize o resumo e peça de novo.

## 4. Design

Se a mudança não afeta a interface, diga isso em uma linha e siga. Se houver dúvida se precisa de design, pergunte.

Quando precisar:

- Crie as telas sempre no Figma e envie o link. Se ele não estiver disponível, avise e pergunte antes de usar outro meio.
- Parta do que já existe: componentes em `lib/shared/presentation/ui/components`, tema em `lib/shared/presentation/ui/app.dart` e telas parecidas da mesma feature.
- Mostre os estados que se aplicam (vazio, carregando, erro) e considere os temas claro e escuro.
- Ajuste até o usuário aprovar.

## 5. Desenvolver

1. Veja a branch atual. Se for a `main`, pergunte se o usuário vai criar a branch ou se você cria, sugerindo um nome curto em snake_case (ex.: `search_transactions`). Se for outra, confirme que é a desta tarefa.
2. Implemente o que foi combinado, seguindo o `CLAUDE.md`. Se surgir algo que contrarie o resumo ou o design aprovado, pare e pergunte.
3. Se mudou algum arquivo ARB, rode `flutter gen-l10n`.
4. Rode `flutter analyze` e corrija os problemas causados pela mudança. Relate os que já existiam, sem corrigi-los.

## 6. Entregar

Termine com o que mudou, o resultado da validação, o que não foi verificado e um roteiro curto para testar no app.

Commit, push e PR são do usuário: não faça nem ofereça.
