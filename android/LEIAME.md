# SUBSOLO 9 HD para Android

Versão em alta resolução, só desta branch. O jogo é o mesmo cartucho; `hd/hd.lua` troca o desenho por uma lista de comandos e `web/hd.js` a desenha com relevo, luz das lâmpadas e das armas, feixe do capacete e brilho. Instala ao lado do app original.

App que roda o mesmo `subsolo9.tic` da raiz do repositório, com controles de toque. Funciona sem internet e não pede permissões. Precisa do Android 8 ou mais novo.

- **Baixar o APK:** aba Actions, última execução de "Android HD", arquivo `SUBSOLO9-HD-apk`.
- **Mudar o jogo:** gere o `.tic` como sempre, com `fonte/build.ps1`. O próximo APK já sai com ele.
- **Mudar os controles:** `web/index.html`.
- **Gerar no computador:** com o Android SDK e o Gradle 8.11 e o Python 3, rode `gradle assembleRelease` nesta pasta.

O APK da aba Actions sai sempre com a mesma assinatura, guardada no segredo `CHAVE_ANDROID` do repositório. Versões novas instalam por cima da antiga e mantêm o recorde. A cada versão, aumente `versionCode` em `build.gradle`.

O motor é o [TIC-80](https://tic80.com) 1.4.1, sob a licença MIT (`web/licencas.txt`).
