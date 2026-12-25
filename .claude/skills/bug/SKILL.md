---
name: bug
description: Conduz a correção de um bug, da causa raiz à implementação, com entrevista curta e correção confirmada antes do código.
argument-hint: <descrição do bug>
disable-model-invocation: true
---

# Fluxo de bug

Bug relatado pelo usuário: $ARGUMENTS

Se o relato acima estiver vazio, peça a descrição e espere.

Siga as etapas em ordem. Não edite arquivos do projeto antes da etapa 5. As etapas 3 e 4 só terminam com a aprovação explícita do usuário: responder a uma pergunta ou pedir um ajuste não é aprovar.

## 1. Investigar

Leia o código relacionado e procure a causa raiz antes de perguntar qualquer coisa. Verifique também:

- quem mais usa o código com defeito e se o mesmo erro existe em outros lugares;
- se o bug já gravou dados errados no banco do usuário.

Separe o que o código comprova do que é hipótese.

## 2. Entrevistar

Seja breve e pergunte só o que o relato e o código não respondem: como reproduzir, o que era esperado, desde quando acontece. Uma pergunta por vez, cada uma com a sua recomendação.

Use a skill `grill-me:grill-me` só se a correção exigir decidir regras de negócio.

Se a causa continuar incerta, diga isso e combine com o usuário como confirmá-la. Não proponha correção baseada em palpite.

## 3. Resumir o combinado

Descreva:

- o problema e como reproduzir;
- a causa raiz, com o arquivo e a linha;
- a correção proposta e o que mais ela afeta;
- se dados já gravados precisam ser corrigidos (migration);
- o que fica de fora.

Peça a confirmação. Se o usuário corrigir algo, atualize o resumo e peça de novo.

## 4. Design

Só se a correção mudar a interface de forma perceptível: siga a etapa "4. Design" de `.claude/skills/feature/SKILL.md`. Caso contrário, siga adiante.

## 5. Corrigir e entregar

Leia `.claude/skills/feature/SKILL.md` e siga as etapas "5. Desenvolver" e "6. Entregar", com estas diferenças:

- corrija a causa raiz, não o sintoma, e não inclua refatorações fora do combinado;
- o roteiro de teste começa pelos passos que reproduziam o bug.
