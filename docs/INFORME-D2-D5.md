# Entrega D2–D5 para pruebas en Windows x64

| Repositorio | Base | Rama de entrega |
| --- | --- | --- |
| DevelopmentSuite | a1e013a | codex/design-system-d2-d5 |
| SpriteLab | 26038e7 | feature/design-system |
| MarkdownLab | 84b3024 | feature/design-system (local) |

## Cambios para revisión

- **D2.** El contrato visual y los valores de color, tipografía y dimensiones están en [DESIGN-SYSTEM.md](DESIGN-SYSTEM.md) y [design-tokens.json](design-tokens.json). Los recursos nativos mantienen las compilaciones independientes de los tres repositorios.
- **D3.** En SpriteLab, `App` y `UiPalette` cargan el tema al arrancar. `MainWindow` permite elegirlo en Preferencias y da más espacio inicial al visor. El botón de importación destaca cuando se abre la aplicación. El estado vacío, Acerca de y `SuiteDialog` reutilizan el PNG oficial. `CellStrip` usa colores del tema para las etiquetas y el fondo. Se conservan los controles del inspector, los divisores ajustables y las operaciones sobre clips.
- **D4.** En SpriteLab, `UpdateWindow` separa versión instalada, estado, novedades, detalle técnico y acciones. El pie permanece visible al desplazar las notas. `RecoveryDialog` conserva las declaraciones de comprobación y mantiene accesible la opción Más tarde. En MarkdownLab, `MainWindow` muestra progreso y cancelación durante la descarga, pide una decisión para instalar tras la verificación y muestra el par de versiones durante la recuperación. La casilla de confirmación es necesaria para las decisiones que requieren comprobaciones del usuario. Ambas aplicaciones conservan la dependencia 0.3.0.
- **D5.** En MarkdownLab, `MainWindow` utiliza diccionarios claro y oscuro y sitúa las pestañas por encima de las herramientas. El editor, la vista HTML, los botones y los diálogos comparten superficies y acentos azules. Los botones de icono de la barra disponen de nombres accesibles. Se conserva la ilustración oficial. Las cadenas nuevas se incorporan a los recursos ES/EN.

## Ejecutar la entrega

Descomprimir cada ZIP en su propia carpeta y ejecutar `SpriteLab.App.exe` o `MarkdownLab.exe`. La distribución incluye el runtime .NET correspondiente. La vista previa de MarkdownLab utiliza el runtime de WebView2 en Windows. Los ZIP se encuentran en `src/SpriteLab.App/bin/D2-D5/` en SpriteLab y `MarkdownLab/bin/D2-D5/` en MarkdownLab.

## Verificaciones realizadas

| Proyecto | Comando desde su repositorio | Resultado |
| --- | --- | --- |
| DevelopmentSuite | `dotnet test tests/Suite.Updater.Tests -c Release` | 84 pruebas en net8.0 y las mismas 84 en net10.0 |
| DevelopmentSuite | `dotnet build tools/LocalUpdateLab -c Release` | Compilación correcta |
| SpriteLab | `dotnet build SpriteLab.slnx -c Release` y `dotnet test SpriteLab.slnx -c Release` | 115 pruebas Core y 42 Infrastructure |
| MarkdownLab | `dotnet build MarkdownLab/MarkdownLab.csproj -c Release` y `dotnet test tests/MarkdownLab.Update.Tests -c Release` | 1 prueba de recuperación |

Las compilaciones de ambas aplicaciones terminaron con cero errores y cero avisos. Windows abrió y cerró correctamente los dos ejecutables autocontenidos. UI Automation detectó controles y nombres accesibles en ambos programas. Se verificó el CRC de las entradas de cada ZIP.

En el catálogo de colores, el menor contraste del texto principal, secundario y semántico sobre las tres superficies es 5,36:1 en claro y 6,35:1 en oscuro. Con texto blanco sobre fondos de acción de marca, el mínimo es 5,56:1 en SpriteLab y 5,52:1 en MarkdownLab. Son mediciones de los valores de diseño. La apariencia final de cada control requiere revisión en pantalla.

## Pendiente de aceptación manual

1. Revisar ventanas estrechas, tipografía, foco, controles de ventana, iconos y desplazamiento en ambos idiomas y temas a 100, 125, 150 y 200 % de escala. En SpriteLab el tema elegido en Preferencias se aplica al reiniciar.
2. En SpriteLab, abrir un proyecto existente, importar un PNG, reproducir y editar un clip, redimensionar paneles, guardar y exportar. Los archivos locales de validación continúan en TestAssets/SL3.
3. En MarkdownLab, abrir varios documentos, alternar lectura, edición y vista dividida, comprobar la vista previa WebView2, cambiar de pestaña, guardar y exportar.
4. En una instalación Windows de prueba, recorrer actualización disponible, fallo de verificación, descarga cancelada, instalación confirmada y recuperación con copia compatible. Revisar los iconos del instalador. El comportamiento del canal público y del instalador real queda pendiente.

Los cambios quedan en las copias de trabajo. No se creó un commit, una fusión ni una versión pública.
