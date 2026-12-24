# LUXIA — projeto Android

Este é um protótipo Flutter da interface LUXIA. O feed usa telas demonstrativas; curtidas e favoritos funcionam localmente. **Ainda não é uma rede social pronta para produção**: autenticação, banco de dados, upload real de mídia, mensagens em tempo real, notificações push e moderação precisam ser implementados e configurados.

## Gerar APK pelo GitHub (sem instalar Flutter no celular)
1. Crie uma conta em https://github.com/ e escolha **New repository**.
2. Crie um repositório chamado `luxia-app` (pode ser privado).
3. Envie todos os arquivos deste ZIP para o repositório, mantendo a pasta `.github/workflows`.
4. Abra a aba **Actions** e escolha **Build LUXIA APK**. Toque em **Run workflow** se necessário.
5. Quando terminar com sucesso, abra a execução e baixe o artefato **LUXIA-APK**. Dentro dele estará `app-release.apk`.

O GitHub Actions compila o APK na nuvem. A compilação pode levar alguns minutos.
