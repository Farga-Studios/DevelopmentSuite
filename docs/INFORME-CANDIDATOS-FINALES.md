# Candidatos finales · 29 de noviembre de 2026

D6.2 cerró con 15/15 comprobaciones visuales comunicadas por Manu. El contrato visual queda en Design System 1.0. Los cambios de consolidación afectan a versiones, empaquetado, documentación y pruebas de entrega. La dependencia y los contratos de seguridad siguen en FargaStudios.Suite.Updater 0.3.0.

| Comprobación local | Resultado |
| --- | --- |
| Compilación Release | SpriteLab 0.7.0 y MarkdownLab 1.8.0, cero errores y cero avisos |
| Pruebas de SpriteLab | 115 Core y 42 Infrastructure superadas |
| Pruebas de MarkdownLab | 1 de recuperación superada. Prueba de firma con claves efímeras de laboratorio superada |
| Pruebas de Suite.Updater | 84 superadas en net8.0 y las mismas 84 en net10.0 |
| Distribución | Publicación autocontenida win-x64, instaladores por usuario compilados con Inno Setup 7. Ambos EXE de instalación declaran Farga Studios y la versión de producto correspondiente |
| Integridad y marca | CRC y comparación de todos los archivos del ZIP con la entrada de Inno, 232 archivos SpriteLab y 12 MarkdownLab. SVG e ICO de producto conservados. Las dos variantes PNG de Farga Studios coinciden entre las aplicaciones |
| Firma de entrega | Claves RSA existentes de cada producto. Índice SHA256SUMS firmado para ZIP y EXE. Manifiesto y firma independientes en metadata, comprobados por LocalUpdateLab |
| Pruebas positivas | Ambas bases firmadas y ambos candidatos aceptados mediante transporte local. Descarga, hash, retención y transición del diario ejercitados en carpetas temporales |
| Pruebas negativas | Ambos clientes rechazaron una firma alterada y un instalador sustituido en copias aisladas |
| Arranque | SpriteLab superó el modo smoke del portátil. Las aplicaciones estaban abiertas en Windows. No se abrió una ventana nueva de MarkdownLab para evitar intervenir en la sesión existente |

## Estado previo y posterior al laboratorio

| Producto | Registro y ejecutable instalados | Transacción anterior | Fase |
| --- | --- | --- | --- |
| SpriteLab | 0.6.11 | 1a354565-f2f6-40c9-a161-ac1e9e38f535 · 0.6.11 → 0.6.12 | Aborted |
| MarkdownLab | 1.7.3 | 02b9bdc6-c51e-4866-a5d6-19f613ee42e5 · 1.7.3 → 1.7.4 | Aborted |

Los candidatos se encuentran en `E:\FargaTests\SpriteLab-0.7.0` y `E:\FargaTests\MarkdownLab-1.8.0`. Las sumas SHA-256 finales son:

| Archivo | SHA-256 |
| --- | --- |
| SpriteLab-0.7.0-win-x64.zip | `345a1d2fb33b74410ea2adf0834f2741095fd488aef0c264a24ee0997058f846` |
| SpriteLab-0.7.0-win-x64-setup.exe | `5cfbac885937b91036d95295bf12b9b39d6b6081d09849d57d4543de184cfd6a` |
| MarkdownLab-1.8.0-win-x64.zip | `16f55db625aa0768e22773a0d97d4fbcfb9cf716125aae8dd1372f103675c4db` |
| MarkdownLab-1.8.0-win-x64-setup.exe | `7edd5a341333c17601e6df85165d43d13d26f7a48d7c0721dacd31ab371e6560` |

## Estado en el momento de preparar los candidatos

Ejecutar [T06 y T07](ACEPTACION-T06-T07.md) en una instalación de prueba respaldada. Quedan pendientes cancelación real antes de copia, restauración, confirmación satisfactoria y comparación de documentos, proyectos y preferencias para estos candidatos. No se ejecutó Inno en modo instalación. Las firmas son RSA separadas; no se aplicó Authenticode. No se probó un canal público ni se publicaron paquetes o releases.

Para repetir las pruebas de código, ejecutar `dotnet test SpriteLab.slnx -c Release`, `dotnet test tests/MarkdownLab.Update.Tests -c Release` y `dotnet test tests/Suite.Updater.Tests -c Release` desde el repositorio correspondiente. En MarkdownLab, `.\scripts\Test-UpdateSigning.ps1` prueba el flujo de firma con material temporal.

**Cierre posterior.** El propietario completó T06, T07 y T08 con los mismos binarios. [Resultados y transacciones](D7-PUBLICACION.md).
