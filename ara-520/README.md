<div align="center">
  <img src="public/assets/ara-520-logo.png" width="420" alt="ARA 520" />
  <h1>Inbox Zero Agent</h1>
  <p><strong>Menos tempo no e-mail. Mais clareza para o seu dia.</strong></p>
  <p>Classifica sua caixa, prepara respostas e destaca o que realmente precisa de você.</p>
  <p>
    <img alt="React" src="https://img.shields.io/badge/React-18-61DAFB?logo=react&logoColor=white" />
    <img alt="Vite" src="https://img.shields.io/badge/Vite-6-646CFF?logo=vite&logoColor=white" />
    <img alt="Node.js" src="https://img.shields.io/badge/Node.js-API-339933?logo=nodedotjs&logoColor=white" />
    <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-Memória-4169E1?logo=postgresql&logoColor=white" />
  </p>
</div>

<br />

![Prévia da caixa de entrada do ARA 520](public/assets/ara-520-preview.png)

## Sua manhã, sem o caos

O ARA 520 transforma uma caixa lotada em uma lista clara de prioridades. Ele separa urgências, respostas, cobranças, newsletters e spam, resume cada conversa e sugere respostas que você revisa antes de enviar.

![Demonstração animada do ARA 520](public/assets/ara-520-demo.gif)

## O que você pode fazer

- **Ver prioridades primeiro:** urgências e mensagens que pedem resposta ficam fáceis de encontrar.
- **Revisar respostas sugeridas:** edite o texto e escolha se quer enviar ou ignorar.
- **Preparar reuniões:** detecte convites em conversas e monte um rascunho de evento.
- **Começar pelo briefing:** receba uma visão rápida de pendências e prazos.
- **Ensinar suas preferências:** decisões como “enviar assim” e “ignorar” ficam registradas para orientar melhorias.
- **Buscar e filtrar:** encontre uma conversa pelo remetente ou assunto.

## Uma caixa de entrada feita para decidir

<table>
  <tr>
    <td width="50%"><img src="public/assets/ara-520-inbox.png" alt="Inbox priorizada e filtros" /></td>
    <td width="50%"><img src="public/assets/ara-520-review.png" alt="Resumo e revisão de resposta" /></td>
  </tr>
  <tr>
    <td align="center"><sub>Prioridades organizadas em um só lugar</sub></td>
    <td align="center"><sub>Você revisa antes de qualquer envio</sub></td>
  </tr>
</table>

## Como funciona

1. **Entende o contexto:** remetente, assunto e conteúdo ajudam a identificar categoria, intenção e prazo.
2. **Organiza e resume:** cada mensagem recebe uma categoria e um resumo direto.
3. **Prepara o próximo passo:** uma resposta sugerida ou um rascunho de reunião aparece junto à conversa.
4. **Aprende com sua revisão:** suas decisões são guardadas como memória para personalizar recomendações futuras.

Mensagens nunca são enviadas e eventos nunca são criados sem uma ação explícita de revisão. O projeto abre em modo de demonstração, sem acessar nenhuma conta.

## Tecnologias

| Camada | Tecnologias |
|---|---|
| Interface | React, Vite, CSS responsivo |
| API | Node.js, Fastify |
| E-mail e agenda | Google OAuth, Gmail API, Google Calendar API |
| Persistência | PostgreSQL, `server/sql/schema.sql` |
| Inteligência | Classificador modular, com ponto de extensão para LLM |

## Estrutura

```text
src/                 Interface do inbox e dados de demonstração
server/src/          API Fastify e rotas de integração
server/sql/          Esquema PostgreSQL para cache e decisões
public/assets/       Logo, prévias da interface e demonstração
```

## Privacidade e controle

- A demonstração usa somente conteúdo fictício armazenado no navegador.
- A autorização Google usa escopos explícitos para Gmail e eventos do Calendar.
- Credenciais são configuradas pelo operador e não são incluídas no repositório.
- Respostas e eventos permanecem em revisão até a confirmação da pessoa usuária.
- O histórico de decisões é separado por usuário no esquema de dados.

## Estado do projeto

O protótipo inclui interface utilizável, filtros, busca, edição de respostas, ações de aprendizado, briefing e formulário de rascunho de evento. A API inicial inclui autorização Google, endpoints para classificação, decisões, briefing e preparação de evento. A conexão OAuth e persistência precisam das credenciais e do banco da instalação que for executar a aplicação. O classificador inicial é determinístico; a integração com um provedor de LLM está preparada como próxima etapa.

<div align="center">
  <sub>ARA 520 · Um pouco mais de espaço para o que importa.</sub>
</div>
