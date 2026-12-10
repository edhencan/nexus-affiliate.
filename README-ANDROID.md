# NEXUS AFFILIATE MVP 1.0 — Android

## O que esta versão já faz
- Painel responsivo para celular.
- Cadastro local de produtos e links de afiliado.
- Geração de legenda e roteiro-base.
- Organização da fila de publicação.
- Marcação manual de publicação.
- Exportação CSV e backup/restauração JSON.
- Instalação como PWA quando hospedado em HTTPS.

## Limites importantes
Este MVP ainda NÃO busca produtos sozinho, NÃO gera arquivos de vídeo automaticamente e NÃO publica nas redes sociais. Ele organiza o fluxo e prepara textos. Integrações oficiais exigem credenciais, permissões, revisão de aplicativos e configuração de backend. Não coloque senhas, tokens ou chaves secretas no navegador.

## Teste rápido no Android
1. Extraia o ZIP.
2. Hospede os arquivos em um serviço estático HTTPS (por exemplo, GitHub Pages ou Netlify).
3. Abra o endereço HTTPS no Chrome do Android.
4. Abra o menu ⋮ e escolha **Adicionar à tela inicial** ou **Instalar app**.
5. Abra NEXUS AFFILIATE na tela inicial.
6. Em Produtos, toque em **+ Produto** e cadastre um link de afiliado real.
7. Em Anúncios, selecione o produto e gere a legenda/roteiro.
8. Adicione à fila, exporte CSV ou copie o conteúdo para o agendador oficial da rede.
9. Em Dados, baixe backup JSON regularmente.

## Publicar pelo GitHub Pages usando apenas o celular
1. Crie uma conta em https://github.com/.
2. Crie um repositório público chamado `nexus-affiliate`.
3. No repositório, toque em **Add file > Upload files** e envie os arquivos desta pasta (incluindo `index.html`, `app.js`, `styles.css`, `manifest.webmanifest` e `sw.js`).
4. Vá a **Settings > Pages**.
5. Em **Build and deployment**, escolha **Deploy from a branch**, branch `main`, pasta `/root`, e salve.
6. Aguarde a URL HTTPS do Pages.
7. Abra essa URL no Chrome Android e instale pela opção **Adicionar à tela inicial**.

Alternativa: use https://app.netlify.com/drop para publicar a pasta/arquivos estáticos, conforme as opções disponíveis na sua conta.

## Supabase (próxima etapa, nuvem)
1. Crie projeto em https://supabase.com/.
2. Abra SQL Editor e execute `supabase-schema.sql`.
3. Confirme que RLS está ativo nas quatro tabelas.
4. A próxima versão deverá adicionar autenticação e sincronização com Supabase.
5. Nunca exponha `service_role` ou tokens OAuth no frontend.

## Estrutura
- `index.html`: interface.
- `styles.css`: visual responsivo.
- `app.js`: cadastro, geração de conteúdo, fila e backup local.
- `manifest.webmanifest`: metadados PWA.
- `sw.js`: cache offline.
- `supabase-schema.sql`: estrutura de nuvem com RLS.
- `README-ANDROID.md`: instruções.

## Segurança e conformidade
- Use links gerados no painel oficial de cada programa de afiliados.
- Confira as regras de cada programa e canal antes de compartilhar.
- Não envie mensagens não solicitadas em massa.
- Identifique claramente links de afiliado.
- Revise preço, disponibilidade e afirmações antes de publicar.
- Use somente imagens e vídeos com autorização de uso.
