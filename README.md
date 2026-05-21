# Crimson Desert RX 580 Fix

[Português](#português) | [English](#english) | [Español](#español) | [Русский](#русский)

---

# Português

Fix experimental para placas **AMD RX 580 / RX 580 2048SP / Polaris** que têm dificuldade para abrir ou rodar o **Crimson Desert**.

Criado por **João Lucas**.

Canal no YouTube: https://www.youtube.com/@MEGADROIDGAMESS

---

## Antes de começar

Este fix foi feito para tentar melhorar a compatibilidade do **Crimson Desert** com GPUs antigas da linha **AMD Polaris**, principalmente a **RX 580** e **RX 580 2048SP**.

O fix usa uma DLL proxy chamada:

```text
d3d12.dll
```

## Driver obrigatório

Para usar este fix, é necessário estar usando o driver AMD Agility SDK / Work Graphs.

O driver usado nos testes foi:

```text
amd-software-adrenalin-edition-23.10.01.14-win10-win11-work-graphs
```

Este driver é necessário para que o fix funcione corretamente.

Outras versões de driver podem não funcionar, causar erro ao abrir o jogo ou impedir que a DLL carregue corretamente.

Antes de abrir uma issue, confirme que você está usando o driver recomendado acima.

## Importante

- O fix é experimental.
- Pode não funcionar em todas as placas, PCs ou versões do jogo.
- Em alguns casos, o fix pode não funcionar corretamente por causa do **Denuvo/anti-tamper** do próprio jogo.
- Não transforma a RX 580 em uma GPU oficialmente suportada.
- Não inclui arquivos do jogo.
- Não remove DRM.
- Não remove, não desativa e não contorna anti-tamper.
- É necessário usar o driver AMD Agility SDK / Work Graphs usado nos testes.
- Use por sua conta e risco.
- Uma versão mais definitiva será lançada em breve.

Se tiver algum problema, erro, travamento ou comportamento estranho, abra uma issue na área **Issues** do GitHub para ajudar no desenvolvimento do projeto.

---

## Como instalar

Baixe este repositório.

Abra a pasta:

```text
release
```

Copie o arquivo:

```text
d3d12.dll
```

Cole esse arquivo dentro da pasta `bin64` do Crimson Desert, onde fica o executável do jogo.

Exemplo:

```text
...\Crimson Desert\bin64\d3d12.dll
```

A pasta correta precisa ter este arquivo:

```text
CrimsonDesert.exe
```

Depois disso, abra o jogo normalmente pela Steam.

---

## Como saber se está funcionando

Se o jogo abrir depois de colocar a DLL na pasta `bin64`, significa que o fix carregou corretamente.

O fix também cria um arquivo de log na pasta do jogo:

```text
CrimsonFix_RX580.log
```

Se esse arquivo aparecer, significa que a DLL foi carregada.

---

## Se o jogo não abrir ou fechar sozinho

Verifique se a DLL está na pasta correta:

```text
Crimson Desert\bin64\d3d12.dll
```

A mesma pasta também precisa conter:

```text
CrimsonDesert.exe
```

Também tente:

- verificar a integridade dos arquivos do jogo pela Steam;
- confirmar que está usando o driver AMD Agility SDK / Work Graphs;
- remover outros mods ou fixes;
- remover `dxgi.dll`, ReShade, OptiScaler ou outras DLLs de terceiros da pasta do jogo;
- testar com o jogo limpo e somente este `d3d12.dll`;
- reiniciar o PC depois de aplicar o fix.

Observação: em alguns casos, o jogo pode fechar ou impedir o carregamento correto da DLL por causa do **Denuvo/anti-tamper**. Este fix não remove e não contorna esse sistema.

Caso o problema continue, relate na aba **Issues** do GitHub com o máximo de informações possível.

---

## Se o jogo abrir, mas ficar pesado

A RX 580 não é uma GPU oficialmente suportada pelo jogo.

Tente usar tudo no baixo.

Recomendado:

```text
Preset: Baixo
Sombras: Baixo
Texturas: Baixo ou Médio
Resolução: 1080p ou menor
```

Mesmo assim, podem existir travamentos, queda de FPS, bugs visuais ou partes do jogo que ainda precisem de novos ajustes.

---

## Como reportar problemas

Se o fix não funcionar, se o jogo fechar sozinho ou se aparecer qualquer erro, abra uma issue no GitHub.

Ao criar a issue, tente informar:

```text
Modelo da GPU
Versão do driver AMD
Versão do Windows
Versão do jogo
O que aconteceu ao abrir o jogo
Se o arquivo CrimsonFix_RX580.log foi criado
```

Isso ajuda a entender melhor o problema e melhorar as próximas versões do fix.

---

## Como remover o fix

Apague este arquivo da pasta `bin64` do jogo:

```text
d3d12.dll
```

Pronto. O jogo volta a usar o DirectX normal do Windows.

---

## Para desenvolvedores

O código-fonte está em:

```text
src
```

Para compilar, use o script:

```text
scripts\build_crimson_proxy.ps1
```

É recomendado ter instalado:

```text
Visual Studio 2022 Build Tools
Desktop development with C++
Windows SDK
```

A DLL compilada pode ser gerada novamente como:

```text
d3d12.dll
```

---

## O que o fix faz

Ele cria uma DLL proxy chamada:

```text
d3d12.dll
```

Essa DLL intercepta algumas chamadas do DirectX 12 e tenta melhorar a compatibilidade com GPUs AMD Polaris antigas.

O fix tenta:

- criar o DirectX 12 usando Feature Level 12_0;
- responder Feature Level 12_0 em algumas checagens do D3D12;
- fazer retry em alguns pipelines gráficos que podem falhar em GPU antiga;
- gerar um log de diagnóstico em `CrimsonFix_RX580.log`.

Este projeto ainda está em teste e pode receber atualizações conforme novos problemas forem encontrados.

Uma versão mais definitiva será lançada em breve.

---

## Créditos

Fix por **João Lucas**.

YouTube:  
https://www.youtube.com/@MEGADROIDGAMESS

---

# English

Experimental fix for **AMD RX 580 / RX 580 2048SP / Polaris** GPUs that have trouble launching or running **Crimson Desert**.

Created by **João Lucas**.

YouTube channel: https://www.youtube.com/@MEGADROIDGAMESS

---

## Before you start

This fix was made to try to improve **Crimson Desert** compatibility with older **AMD Polaris** GPUs, mainly the **RX 580** and **RX 580 2048SP**.

The fix uses a proxy DLL called:

```text
d3d12.dll
```

## Required driver

To use this fix, you must be using the AMD Agility SDK / Work Graphs driver.

The driver used during testing was:

```text
amd-software-adrenalin-edition-23.10.01.14-win10-win11-work-graphs
```

This driver is required for the fix to work correctly.

Other driver versions may not work, may cause launch errors, or may prevent the DLL from loading correctly.

Before opening an issue, make sure you are using the recommended driver above.

## Important

- This fix is experimental.
- It may not work on every GPU, PC, or game version.
- In some cases, the fix may not work correctly because of the game's own **Denuvo/anti-tamper** system.
- It does not turn the RX 580 into an officially supported GPU.
- It does not include any game files.
- It does not remove DRM.
- It does not remove, disable, or bypass anti-tamper.
- You must use the AMD Agility SDK / Work Graphs driver used during testing.
- Use it at your own risk.
- A more definitive version will be released soon.

If you have any problem, error, crash, or strange behavior, open an issue in the GitHub **Issues** section to help improve the project.

---

## How to install

Download this repository.

Open the folder:

```text
release
```

Copy the file:

```text
d3d12.dll
```

Paste this file inside the Crimson Desert `bin64` folder, where the game executable is located.

Example:

```text
...\Crimson Desert\bin64\d3d12.dll
```

The correct folder must contain this file:

```text
CrimsonDesert.exe
```

After that, launch the game normally through Steam.

---

## How to know if it is working

If the game opens after placing the DLL inside the `bin64` folder, the fix loaded correctly.

The fix also creates a log file inside the game folder:

```text
CrimsonFix_RX580.log
```

If this file appears, it means the DLL was loaded.

---

## If the game does not open or closes by itself

Make sure the DLL is in the correct folder:

```text
Crimson Desert\bin64\d3d12.dll
```

The same folder must also contain:

```text
CrimsonDesert.exe
```

Also try:

- verifying the game files through Steam;
- confirming that you are using the AMD Agility SDK / Work Graphs driver;
- removing other mods or fixes;
- removing `dxgi.dll`, ReShade, OptiScaler, or other third-party DLLs from the game folder;
- testing with a clean game folder and only this `d3d12.dll`;
- restarting your PC after applying the fix.

Note: in some cases, the game may close or block the DLL from loading correctly because of **Denuvo/anti-tamper**. This fix does not remove or bypass that system.

If the problem continues, report it in the GitHub **Issues** tab with as much information as possible.

---

## If the game opens but runs poorly

The RX 580 is not an officially supported GPU for this game.

Try using the lowest settings.

Recommended:

```text
Preset: Low
Shadows: Low
Textures: Low or Medium
Resolution: 1080p or lower
```

Even then, crashes, FPS drops, visual bugs, or parts of the game that need more fixes may still happen.

---

## How to report problems

If the fix does not work, if the game closes by itself, or if any error appears, open an issue on GitHub.

When creating an issue, try to include:

```text
GPU model
AMD driver version
Windows version
Game version
What happened when launching the game
Whether the CrimsonFix_RX580.log file was created
```

This helps understand the problem and improve future versions of the fix.

---

## How to remove the fix

Delete this file from the game's `bin64` folder:

```text
d3d12.dll
```

Done. The game will go back to using the normal Windows DirectX.

---

## For developers

The source code is located in:

```text
src
```

To compile it, use the script:

```text
scripts\build_crimson_proxy.ps1
```

Recommended requirements:

```text
Visual Studio 2022 Build Tools
Desktop development with C++
Windows SDK
```

The compiled DLL can be generated again as:

```text
d3d12.dll
```

---

## What the fix does

It creates a proxy DLL called:

```text
d3d12.dll
```

This DLL intercepts some DirectX 12 calls and tries to improve compatibility with older AMD Polaris GPUs.

The fix tries to:

- create DirectX 12 using Feature Level 12_0;
- report Feature Level 12_0 during some D3D12 checks;
- retry some graphics pipelines that may fail on older GPUs;
- generate a diagnostic log in `CrimsonFix_RX580.log`.

This project is still being tested and may receive updates as new problems are found.

A more definitive version will be released soon.

---

## Credits

Fix by **João Lucas**.

YouTube:  
https://www.youtube.com/@MEGADROIDGAMESS

---

# Español

Fix experimental para placas **AMD RX 580 / RX 580 2048SP / Polaris** que tienen problemas para abrir o ejecutar **Crimson Desert**.

Creado por **João Lucas**.

Canal de YouTube: https://www.youtube.com/@MEGADROIDGAMESS

---

## Antes de empezar

Este fix fue creado para intentar mejorar la compatibilidad de **Crimson Desert** con GPUs antiguas de la línea **AMD Polaris**, principalmente la **RX 580** y la **RX 580 2048SP**.

El fix usa una DLL proxy llamada:

```text
d3d12.dll
```

## Driver obligatorio

Para usar este fix, es necesario estar usando el driver AMD Agility SDK / Work Graphs.

El driver usado en las pruebas fue:

```text
amd-software-adrenalin-edition-23.10.01.14-win10-win11-work-graphs
```

Este driver es necesario para que el fix funcione correctamente.

Otras versiones del driver pueden no funcionar, causar errores al abrir el juego o impedir que la DLL cargue correctamente.

Antes de abrir una issue, confirma que estás usando el driver recomendado arriba.

## Importante

- El fix es experimental.
- Puede no funcionar en todas las placas, PCs o versiones del juego.
- En algunos casos, el fix puede no funcionar correctamente por causa del **Denuvo/anti-tamper** del propio juego.
- No convierte la RX 580 en una GPU oficialmente soportada.
- No incluye archivos del juego.
- No elimina DRM.
- No elimina, desactiva ni evita anti-tamper.
- Es necesario usar el driver AMD Agility SDK / Work Graphs usado en las pruebas.
- Úsalo bajo tu propio riesgo.
- Una versión más definitiva será lanzada pronto.

Si tienes algún problema, error, cierre inesperado o comportamiento extraño, abre una issue en la sección **Issues** de GitHub para ayudar al desarrollo del proyecto.

---

## Cómo instalar

Descarga este repositorio.

Abre la carpeta:

```text
release
```

Copia el archivo:

```text
d3d12.dll
```

Pega este archivo dentro de la carpeta `bin64` de Crimson Desert, donde está el ejecutable del juego.

Ejemplo:

```text
...\Crimson Desert\bin64\d3d12.dll
```

La carpeta correcta debe contener este archivo:

```text
CrimsonDesert.exe
```

Después de eso, abre el juego normalmente desde Steam.

---

## Cómo saber si está funcionando

Si el juego abre después de poner la DLL en la carpeta `bin64`, significa que el fix cargó correctamente.

El fix también crea un archivo de log en la carpeta del juego:

```text
CrimsonFix_RX580.log
```

Si este archivo aparece, significa que la DLL fue cargada.

---

## Si el juego no abre o se cierra solo

Verifica que la DLL esté en la carpeta correcta:

```text
Crimson Desert\bin64\d3d12.dll
```

La misma carpeta también debe contener:

```text
CrimsonDesert.exe
```

También intenta:

- verificar la integridad de los archivos del juego en Steam;
- confirmar que estás usando el driver AMD Agility SDK / Work Graphs;
- eliminar otros mods o fixes;
- eliminar `dxgi.dll`, ReShade, OptiScaler u otras DLLs de terceros de la carpeta del juego;
- probar con el juego limpio y solo este `d3d12.dll`;
- reiniciar el PC después de aplicar el fix.

Nota: en algunos casos, el juego puede cerrarse o impedir que la DLL cargue correctamente por causa de **Denuvo/anti-tamper**. Este fix no elimina ni evita ese sistema.

Si el problema continúa, repórtalo en la pestaña **Issues** de GitHub con la mayor cantidad de información posible.

---

## Si el juego abre, pero funciona pesado

La RX 580 no es una GPU oficialmente soportada por el juego.

Intenta usar todo en bajo.

Recomendado:

```text
Preset: Bajo
Sombras: Bajo
Texturas: Bajo o Medio
Resolución: 1080p o menor
```

Aun así, pueden ocurrir cierres, bajones de FPS, bugs visuales o partes del juego que todavía necesiten nuevos ajustes.

---

## Cómo reportar problemas

Si el fix no funciona, si el juego se cierra solo o si aparece cualquier error, abre una issue en GitHub.

Al crear la issue, intenta informar:

```text
Modelo de GPU
Versión del driver AMD
Versión de Windows
Versión del juego
Qué ocurrió al abrir el juego
Si el archivo CrimsonFix_RX580.log fue creado
```

Esto ayuda a entender mejor el problema y mejorar las próximas versiones del fix.

---

## Cómo remover el fix

Borra este archivo de la carpeta `bin64` del juego:

```text
d3d12.dll
```

Listo. El juego volverá a usar el DirectX normal de Windows.

---

## Para desarrolladores

El código fuente está en:

```text
src
```

Para compilar, usa el script:

```text
scripts\build_crimson_proxy.ps1
```

Se recomienda tener instalado:

```text
Visual Studio 2022 Build Tools
Desktop development with C++
Windows SDK
```

La DLL compilada puede generarse nuevamente como:

```text
d3d12.dll
```

---

## Qué hace el fix

Crea una DLL proxy llamada:

```text
d3d12.dll
```

Esta DLL intercepta algunas llamadas de DirectX 12 e intenta mejorar la compatibilidad con GPUs AMD Polaris antiguas.

El fix intenta:

- crear DirectX 12 usando Feature Level 12_0;
- responder Feature Level 12_0 en algunas verificaciones de D3D12;
- reintentar algunos pipelines gráficos que pueden fallar en GPUs antiguas;
- generar un log de diagnóstico en `CrimsonFix_RX580.log`.

Este proyecto todavía está en pruebas y puede recibir actualizaciones conforme se encuentren nuevos problemas.

Una versión más definitiva será lanzada pronto.

---


## Créditos

Fix por **João Lucas**.

YouTube:  
https://www.youtube.com/@MEGADROIDGAMESS

---

# Русский

Экспериментальный фикс для видеокарт **AMD RX 580 / RX 580 2048SP / Polaris**, у которых возникают проблемы с запуском или работой **Crimson Desert**.

Создано **João Lucas**.

YouTube-канал: https://www.youtube.com/@MEGADROIDGAMESS

---

## Перед началом

Этот фикс создан для попытки улучшить совместимость **Crimson Desert** со старыми видеокартами линейки **AMD Polaris**, в основном **RX 580** и **RX 580 2048SP**.

Фикс использует proxy DLL с именем:

```text
d3d12.dll
```

## Обязательный драйвер

Для использования этого фикса необходимо установить драйвер AMD Agility SDK / Work Graphs.

Драйвер, использованный при тестировании:

```text
amd-software-adrenalin-edition-23.10.01.14-win10-win11-work-graphs
```

Этот драйвер необходим для корректной работы фикса.

Другие версии драйвера могут не работать, вызывать ошибки при запуске игры или мешать правильной загрузке DLL.

Перед созданием issue убедитесь, что вы используете рекомендованный драйвер выше.

## Важно

- Фикс экспериментальный.
- Он может не работать на всех видеокартах, ПК или версиях игры.
- В некоторых случаях фикс может работать некорректно из-за встроенной системы **Denuvo/anti-tamper** в игре.
- Он не делает RX 580 официально поддерживаемой видеокартой.
- Он не содержит файлов игры.
- Он не удаляет DRM.
- Он не удаляет, не отключает и не обходит anti-tamper.
- Необходимо использовать драйвер AMD Agility SDK / Work Graphs, использованный при тестировании.
- Используйте на свой риск.
- Более финальная версия будет выпущена в ближайшее время.

Если у вас возникла проблема, ошибка, вылет или странное поведение, создайте issue в разделе **Issues** на GitHub, чтобы помочь развитию проекта.

---

## Как установить

Скачайте этот репозиторий.

Откройте папку:

```text
release
```

Скопируйте файл:

```text
d3d12.dll
```

Вставьте этот файл в папку `bin64` Crimson Desert, где находится исполняемый файл игры.

Пример:

```text
...\Crimson Desert\bin64\d3d12.dll
```

В правильной папке должен быть этот файл:

```text
CrimsonDesert.exe
```

После этого запустите игру обычным способом через Steam.

---

## Как понять, что фикс работает

Если игра запускается после добавления DLL в папку `bin64`, значит фикс загрузился корректно.

Фикс также создает лог-файл в папке игры:

```text
CrimsonFix_RX580.log
```

Если этот файл появился, значит DLL была загружена.

---

## Если игра не запускается или закрывается сама

Проверьте, что DLL находится в правильной папке:

```text
Crimson Desert\bin64\d3d12.dll
```

В этой же папке также должен быть файл:

```text
CrimsonDesert.exe
```

Также попробуйте:

- проверить целостность файлов игры через Steam;
- убедиться, что используется драйвер AMD Agility SDK / Work Graphs;
- удалить другие моды или фиксы;
- удалить `dxgi.dll`, ReShade, OptiScaler или другие сторонние DLL из папки игры;
- протестировать на чистой папке игры только с этим `d3d12.dll`;
- перезагрузить ПК после применения фикса.

Примечание: в некоторых случаях игра может закрываться или блокировать корректную загрузку DLL из-за **Denuvo/anti-tamper**. Этот фикс не удаляет и не обходит эту систему.

Если проблема сохраняется, сообщите о ней во вкладке **Issues** на GitHub и укажите как можно больше информации.

---

## Если игра запускается, но работает тяжело

RX 580 не является официально поддерживаемой видеокартой для этой игры.

Попробуйте поставить все настройки на минимум.

Рекомендуется:

```text
Preset: Low
Shadows: Low
Textures: Low or Medium
Resolution: 1080p or lower
```

Даже в этом случае возможны вылеты, просадки FPS, визуальные баги или части игры, которым могут потребоваться дополнительные исправления.

---

## Как сообщить о проблеме

Если фикс не работает, игра закрывается сама или появляется ошибка, создайте issue на GitHub.

При создании issue постарайтесь указать:

```text
Модель GPU
Версия драйвера AMD
Версия Windows
Версия игры
Что произошло при запуске игры
Был ли создан файл CrimsonFix_RX580.log
```

Это поможет лучше понять проблему и улучшить следующие версии фикса.

---

## Как удалить фикс

Удалите этот файл из папки `bin64` игры:

```text
d3d12.dll
```

Готово. Игра снова будет использовать обычный DirectX Windows.

---

## Для разработчиков

Исходный код находится в:

```text
src
```

Для компиляции используйте скрипт:

```text
scripts\build_crimson_proxy.ps1
```

Рекомендуется установить:

```text
Visual Studio 2022 Build Tools
Desktop development with C++
Windows SDK
```

Скомпилированная DLL может быть создана снова как:

```text
d3d12.dll
```

---

## Что делает фикс

Он создает proxy DLL с именем:

```text
d3d12.dll
```

Эта DLL перехватывает некоторые вызовы DirectX 12 и пытается улучшить совместимость со старыми видеокартами AMD Polaris.

Фикс пытается:

- создать DirectX 12 с Feature Level 12_0;
- возвращать Feature Level 12_0 при некоторых проверках D3D12;
- повторять некоторые графические pipeline, которые могут не работать на старых GPU;
- создавать диагностический лог `CrimsonFix_RX580.log`.

Проект всё еще находится на стадии тестирования и может получать обновления по мере обнаружения новых проблем.

Более финальная версия будет выпущена в ближайшее время.

---


## Credits

Fix by **João Lucas**.

YouTube:  
https://www.youtube.com/@MEGADROIDGAMESS
