# D6.1 · Correcciones de aceptación visual en Windows

## Entrega

| Aplicación | Base de trabajo | ZIP local autocontenido |
| --- | --- | --- |
| SpriteLab | feature/design-system, sobre los cambios D2–D5 | `src/SpriteLab.App/bin/D6.1/SpriteLab-D6.1-win-x64.zip` |
| MarkdownLab | feature/design-system local, sobre los cambios D2–D5 | `MarkdownLab/bin/D6.1/MarkdownLab-D6.1-win-x64.zip` |

DevelopmentSuite conserva su rama `codex/design-system-d2-d5`. Las carpetas de validación y las entregas anteriores se conservaron. El actualizador sigue en 0.3.0.

## Cambios para revisar

- **DevelopmentSuite.** [DESIGN-SYSTEM.md](DESIGN-SYSTEM.md) y [design-tokens.json](design-tokens.json) fijan las dimensiones de la barra y los iconos, uso de colores, estructura de preferencias, autoría y tratamiento de archivos recientes. Los SVG originales de Farga Studios están en `docs/brand`. La edición oscura usa la versión blanca y la clara la negra.
- **SpriteLab.** `MainWindow` aplica las preferencias sobre la ventana abierta. `UiTranslate` conserva los literales del XAML para poder cambiar en ambas direcciones. `UiText` cambia el idioma activo y `UiPalette` cambia la variante de Avalonia. `CellStrip`, `FramePreview` y `ToolbarIcons` actualizan colores, etiquetas y herramientas. El visor conserva la hoja, celda, historial y campos de edición. Las secciones plegables del inspector agrupan alineación, edición múltiple y guías. La barra de estado muestra la versión y el proyecto tiene un único indicador de cambios pendientes.
- **MarkdownLab.** `MainWindow` integra el menú en la barra de título y elimina la repetición del nombre. Sus estilos cubren pestañas, casillas, listas, botones y barras de desplazamiento con controles de línea, página y arrastre. La vista HTML comunica el tema a WebView2. `WorkspaceSettings` reúne idioma y tema bajo Preferencias y alinea Cancelar y Guardar. `Workspace` e `IntegratedSpelling` conservan la ruta para abrir el archivo y muestran el nombre legible en recientes. El cierre de la última pestaña limpia la ruta de estado.
- **Acerca de.** Ambas ventanas cargan el icono de producto y la marca oficial del estudio según el tema, además de la versión del ensamblado, la autoría, licencia, descripción, enlace a GitHub y Cerrar.

## Resultados

Las pruebas manuales de partida comunicadas por Manu fueron T01 9/9, T02 12/12, T03 9/10, T04 12/12 y T05 20/20. Corresponden a las compilaciones anteriores.

| Verificación D6.1 | Resultado |
| --- | --- |
| Compilaciones Release de SpriteLab y MarkdownLab | Cero errores y cero avisos |
| SpriteLab | 115 Core y 42 Infrastructure superadas |
| MarkdownLab | 1 prueba de recuperación superada |
| Suite.Updater | 84 pruebas superadas en net8.0 y 84 en net10.0 |
| SpriteLab en Windows, español/oscuro → inglés/claro → español/oscuro | Se conservaron la hoja en memoria, la celda seleccionada, la pestaña, el ID de proyecto, el historial, el indicador de cambios y un valor escrito sin aplicar. Se verificaron menú, pestaña, paleta y estado traducidos |
| MarkdownLab en Windows, en la misma secuencia | Se conservaron el documento de AvalonEdit, su texto y la selección. Se verificaron tinta, pestaña seleccionada, casilla marcada y plantilla de desplazamiento |
| Diálogos reales de las dos aplicaciones | Apertura y cierre de Preferencias y Acerca de en ambos temas e idiomas. Se comprobó la carga de las imágenes de marca y la presencia de las pestañas |
| Entrega x64 | Compilación autocontenida, comprobación CRC de ambos ZIP y arranque y cierre normales de los dos ejecutables |

Para repetir las pruebas, ejecutar desde cada repositorio `dotnet test SpriteLab.slnx -c Release`, `dotnet test tests/MarkdownLab.Update.Tests -c Release` o `dotnet test tests/Suite.Updater.Tests -c Release`. Las sondas locales de interfaz se pueden repetir en esta copia mediante `dotnet run --project src/SpriteLab.App/bin/D6.1/qa/Probe.csproj -c Release` y `dotnet run --project MarkdownLab/bin/D6.1/qa/Probe.csproj -c Release`.

### Integridad de los ZIP (SHA-256)

- SpriteLab · `8b65c6a9cd4d8154c01d94db6d2a5215b27a19aae237e5198d14372c5a1a59f5`
- MarkdownLab · `f35c6fb260561a9dd851b6819039962c812a792e844fd28c5a38e89dd9cc4367`

## Alcance y aceptación pendiente

La traducción en caliente conserva los nombres introducidos por el usuario. Los hallazgos e informes de validación de SpriteLab que ya se generaron conservan el idioma de su análisis. Ejecutar una nueva validación crea los resultados en el idioma activo.

Queda la aceptación visual de Manu sobre los dos ZIP D6.1. Revisar especialmente la densidad del inspector, la legibilidad de las preferencias, los estados de puntero y teclado y la disposición de los menús a 100, 125, 150 y 200 %. No se repitió manualmente toda la matriz T01–T05 ni se ejecutó una instalación real desde el canal público.
