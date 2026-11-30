# Talhão CRM (nome provisório)

CRM para profissionais do agronegócio que trabalham com vendas, geração de demanda e relacionamento com canais de distribuição: RTVs, promotores, consultores e equipes de revendas e cooperativas.

O projeto está na **fase 0: estruturação e validação**. Ainda não existe o sistema programado.

## O que tem aqui

| Arquivo | Conteúdo |
|---|---|
| `prototipo/index.html` | Protótipo navegável da plataforma completa, com dados fictícios: Início (painel personalizável), Clientes e ficha (categoria EIB ou Massa, edição e exclusão, área total e registro por safra: área de milho, sacos e híbridos), Carteira por loja (cada loja de cooperativa ou revenda tem ficha própria com visitas, contatos, oportunidades e os clientes vinculados a ela), Visitas e registro por voz com IA, Oportunidades (funil em sacos), Campo (campos demonstrativos, dias de campo, concorrência), Agenda (dia, semana, mês e Google Agenda), Minha semana (metas da semana e compromissos concluídos, pendentes ou cancelados), microfone para falar comandos em qualquer tela, Resultados, Assistente e Relatórios. Funciona no celular e no computador. Começa vazio e guarda os dados no próprio navegador (em "Meus dados" dá para fazer cópia de segurança, restaurar, carregar dados de exemplo ou apagar tudo). |
| `prototipo/plano.html` | Plano do produto e pesquisa de mercado e concorrentes. |

## Resumo das decisões

- **MVP:** clientes e contatos, registro de visita por voz com IA (o usuário confirma antes de salvar), linha do tempo por cliente, tarefas, funil de oportunidades em sacos, agenda com envio ao Google Agenda, campos demonstrativos e dias de campo (versão simples) e relatório mensal em PDF.
- **Posicionamento:** CRM de quem gera demanda no agro, com foco em relacionamento com o canal, campos e dias de campo, registros por voz e relatório do mês pronto.
- **Público inicial:** profissionais que escolhem a própria ferramenta (autônomos, consultores, RTVs de revendas). Depois, revendas, cooperativas e indústrias regionais.
- **Tecnologia proposta:** app em React Native/Expo (Android, iOS e web), banco local offline com sincronização, Supabase (Postgres, login, arquivos, separação por organização), transcrição de voz + modelo de linguagem, API oficial do Google Calendar.
- **Preço (hipótese):** R$ 59 a 89 por usuário/mês no plano individual. O mercado pratica R$ 59 a 100.

## Próximos passos

1. 20 entrevistas com RTVs, consultores e gerentes de revenda, mostrando o protótipo.
2. Teste "concierge" com 5 pessoas: áudios de visita pelo WhatsApp, registro e relatório mensal feitos manualmente.
3. Testar por dentro os concorrentes mais próximos (Noctua, AgroRota, Rural Rota, Agendor).
4. Só então iniciar o desenvolvimento do MVP.

## Guardar na nuvem (Supabase, sem login)

Para usar os mesmos dados no celular e no computador. Faça uma vez:

1. Crie uma conta gratuita em https://supabase.com e clique em **New project**. Dê um nome (ex.: `talhao`), crie uma senha do banco (guarde) e escolha a região **South America (São Paulo)**.
2. No projeto, abra **SQL Editor**, cole todo o conteúdo de [`supabase/talhao.sql`](supabase/talhao.sql) e clique em **Run**.
3. Abra **Project Settings → API** (ou **Connect**) e copie o **Project URL** e a chave **anon public**.
4. No app (link do GitHub), abra **Meus dados → Guardar na nuvem → Primeira vez**, cole o endereço e a chave, toque em **Gerar** para criar o código secreto e em **Conectar à nuvem**.
5. No outro aparelho: no primeiro, toque em **Copiar código de conexão**; no segundo, cole em **Meus dados → Código de conexão** e toque em **Conectar à nuvem**.

Sem login: os dados ficam protegidos pelo código secreto. Quem tiver o código de conexão vê os dados, então guarde só para você. A nuvem guarda todas as versões anteriores na tabela `talhao_historico`. Funciona pelo link do GitHub; o link do Claude não deixa a página falar com o Supabase.
