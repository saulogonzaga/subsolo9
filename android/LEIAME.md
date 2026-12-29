# SUBSOLO 9 para Android

App que roda o mesmo `subsolo9.tic` da raiz do repositório, com controles de toque. Funciona sem internet e não pede permissões. Precisa do Android 8 ou mais novo.

- **Baixar o APK:** aba Actions, última execução de "Android", arquivo `SUBSOLO9-apk`.
- **Mudar o jogo:** gere o `.tic` como sempre, com `fonte/build.ps1`. O próximo APK já sai com ele.
- **Mudar os controles:** `web/index.html`.
- **Gerar no computador:** com o Android SDK e o Gradle 8.11, rode `gradle assembleRelease` nesta pasta.

O APK da aba Actions sai sempre com a mesma assinatura, guardada no segredo `CHAVE_ANDROID` do repositório. Versões novas instalam por cima da antiga e mantêm o recorde. A cada versão, aumente `versionCode` em `build.gradle`.

O motor é o [TIC-80](https://tic80.com) 1.4.1, sob a licença MIT (`web/licencas.txt`).
