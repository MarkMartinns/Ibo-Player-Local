# IBO 26 Temas — Player Independente (M3U + Xtream Codes) + Auto-Update

Projeto descompilado do **IBO 26 Temas** (`com.ibplyar.ibouser`) convertido para operar **100% de forma independente (sem painel PHP)** e com **auto-atualização via GitHub Releases**:

- **Listas M3U e Xtream Codes direto no app:** adicione, edite, conecte e exclua listas na tela **Minhas Listas** (`StandalonePlaylistActivity` + `AddPlaylistDlgFragment`), salvo localmente no dispositivo.
- **26 temas funcionando offline:** troque pelo botão **TEMAS** na tela inicial ou em **Configurações → Temas (1-26)**.
- **13 idiomas offline (incluindo Português):** `apk/assets/language.json` embutido no APK.
- **Auto-atualização direta pelo GitHub:** ao abrir o app (ou em **Configurações → Atualizar**), o `GithubUpdater` consulta `https://api.github.com/repos/MarkMartinns/ibo-26-temas/releases/latest`, compara o `versionCode` e, quando houver nova Release, oferece o download e abre o instalador do Android automaticamente.
- **Segurança da assinatura:** a chave de assinatura (`keystore`) fica armazenada apenas nos *GitHub Actions Secrets* (nunca no código), garantindo que somente builds autorizados por esta conta possam atualizar o APK instalado.

## Como lançar uma nova atualização pelo GitHub

1. Abra a aba **Actions** → **Build & Release Signed APK** → **Run workflow**.
2. Preencha:
   - `version_name`: ex. `4.3`
   - `version_code`: número inteiro **maior** que o anterior (ex. `43`, pois a versão inicial é `42`)
   - `release_notes`: texto exibido dentro do aviso de atualização no APK
3. Clique em **Run workflow**. Em cerca de 1 minuto o GitHub Actions compila, alinha, assina com a mesma chave e publica a Release automaticamente — e os APKs instalados detectam a atualização ao abrir.

## Estrutura do projeto

- `apk/` — Projeto descompilado com `apktool`
- `updater-src/` — Código-fonte Java do `StandaloneHelper`, `StandalonePlaylistActivity` e `GithubUpdater`
- `scripts/compile-updater.ps1` — Recompila `updater-src/com/iboupdate/*.java` para `apk/smali_classes4/com/iboupdate/`
- `scripts/set-update-url.ps1` — Altera o endpoint de auto-update no `GithubUpdater` e recompila o smali
- `scripts/build-apk.ps1` — Compila, alinha (`zipalign`), assina e verifica o APK localmente
- `.github/workflows/release-apk.yml` — Workflow automático de build e Release assinada
