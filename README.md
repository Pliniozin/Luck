# Luck · Fichas

App de fichas de RPG (preto e branco). Login por email + senha, fichas salvas na nuvem (Supabase).

- `www/` — o app (funciona no navegador, como PWA no celular e dentro do Electron)
- `electron/` — empacotamento para Windows (.exe)
- `supabase/schema.sql` — tabela `luck_data` + função `delete_my_account` (já aplicadas no projeto `luck-fichas`)
- `.github/workflows/pages.yml` — publica a versão web/PWA no GitHub Pages a cada push na `main`
- `.github/workflows/release-exe.yml` — gera o `.exe` e cria um Release ao enviar uma tag `v*` (ex.: `git tag v1.0.0 && git push --tags`)

## Passos no GitHub
1. Settings → Pages → Source: **GitHub Actions**.
2. Para o .exe: `git tag v1.0.0 && git push origin v1.0.0` e aguarde o Release.
