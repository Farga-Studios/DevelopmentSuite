# DevelopmentSuite Design System 1.0 — contrato visual D6.1

## Scope
SpriteLab, MarkdownLab and future DevelopmentSuite tools only. ReleaseLab, NetworkingLab, SEALSWORN and other independent Farga Studios projects are explicitly outside scope. The D6.1 rules below are mandatory for current and future DevelopmentSuite tools.

## Principles
Professional, flat, calm desktop interfaces; content first; no decorative gradients, exaggerated shadows or excessive rounded cards. Each product has its own identity and accent, while navigation, spacing and interaction conventions remain shared. Support ES/EN, keyboard operation, high DPI, light and dark themes. Never communicate state by color alone.

## Foundations
Use existing dark palette as baseline: window #171B22, surface #202630, recessed #11151C, border #353E4C. Light palette: window #F4F6F8, surface #FFFFFF, recessed #E9EDF2, border #CED5DE. Text dark #E9EDF3 / #AAB5C5; light #202630 / #536174. Close hover #C42B36, pressed #A91E2C. Use the product accent and contrast pairs in design-tokens.json. Semantic success/warning/error colors are separate from product accent. Target WCAG AA contrast, verify in both themes.
Typography: system UI font (Segoe UI on Windows); 12–14 DIP body, 16–20 section headings, 24–28 major headings. Spacing scale 4/8/12/16/24/32 DIP; corner radius 4–6 DIP for controls. Minimum interactive target 32 DIP, preferably 36; visible focus, tooltips for icon-only controls. Respect system scaling; no clipped text at 125/150/200%.

## Shell
Integrated title bar (product icon, name, window controls), traditional menus, contextual toolbar, central workspace, optional dockable side panels, status bar. Preserve OS keyboard shortcuts and window behavior. Close control uses consistent red hover, not permanent red fill. Show version in About; avoid redundant labels. Preserve existing project workflows.

## Components
Buttons: primary action, secondary action, destructive action clearly named; safe default and Escape dismissal. Tabs: active/inactive distinction, close affordance and dirty marker. Inputs: labels, validation near field, no placeholder-only label. Toolbars: consistent 16–20 DIP icon artwork with accessible names, tooltips and keyboard alternatives. Dialogs: concise title, explanatory text, action footer, scrolling where necessary; destructive action never default. Native file dialogs retained. Loading/progress: determinate when known, indeterminate otherwise, cancel only where safe.

## Updates
States: checking, up to date, available, downloading, verified and ready, installing, confirmation, cancelled, restore, error. Show current/new version and release notes when relevant. Explain what happens next; avoid internal phase names or cryptographic jargon in ordinary UI. Keep technical detail available separately. Preserve all existing trust and recovery conditions. Confirm previous version health and installer exit before resolving cancellation; require explicit attestation that no files were copied. Restore requires backups and compatibility confirmation. Never imply a failed verification means up to date.

## Identity and assets
Use approved product-specific logos, flat recognizable silhouette, shared visual construction, legibility at 16/24/32 px. Source vector where available; export ICO with multiple sizes, PNG at appropriate DPI, app/window/installer/About/README consistency. Do not replace approved artwork with an approximation. Locate the agreed SpriteLab S logo and MarkdownLab artwork before integration; verify licensing and asset provenance.

## Implementation
Keep framework-neutral design tokens and documentation in DevelopmentSuite. WPF and Avalonia adapters only after representative screens prove the contract; avoid forcing a single UI framework or introducing empty packages. First audit SpriteLab, then implement shell, assets, components and update dialogs; align MarkdownLab afterwards. Preserve file formats, preferences, shortcuts and updater trust contracts. Separate design branches from updater stabilization; pin package versions.

## Acceptance
Review real screenshots in both themes, 100/125/150/200% DPI, narrow windows, ES/EN, keyboard focus, contrast, modal cancellation, icon legibility and existing functionality. Verify installer and executable branding. No production releases without approval. Review representative screens in Windows before accepting an implementation.

## Release integration boundary
DevelopmentSuite owns the end-user updater and visual experience. ReleaseInfrastructure is an independent project responsible for future release preparation, scanning, signing and publication. Both workstreams may progress independently. Preserve current signed manifest, installer identity, channel and trust-root contracts until an explicitly approved compatibility migration. The 0.3.0 public NuGet dependency has passed consumer CI in SpriteLab build #106 and MarkdownLab build #57. Real public-channel Windows updates remain a release acceptance gate. ReleaseLab and NetworkingLab are not suite members.

## Decisiones de implementación D2–D5

Los valores de referencia están en `design-tokens.json`. Las superficies, la tipografía y los estados tienen el mismo significado en ambas aplicaciones. El turquesa deriva del borde del SVG de SpriteLab y el azul del marco del SVG de MarkdownLab. Las acciones principales usan texto blanco. Los indicadores de estado incluyen texto y los controles de icono conservan sus nombres accesibles.

Cada repositorio incorpora sus recursos nativos para poder compilar de forma independiente. Avalonia usa diccionarios por variante y WPF resuelve recursos dinámicos en la ventana y sus diálogos. La zona de edición y los controles de navegación tienen fondos distintos. La cuadrícula de transparencia y las marcas de selección de píxeles conservan colores propios para inspeccionar una imagen en ambos temas.

La descarga termina en una decisión explícita de instalar. La ventana de recuperación distingue aplazar, confirmar funcionamiento y restaurar. La comprobación de firma, los bloqueos, el registro de transacciones y la entrega al instalador siguen bajo el contrato de Suite.Updater 0.3.0. La aceptación visual sigue pendiente de revisión en Windows en ambos idiomas y escalas.

## Normas obligatorias de aceptación D6.1

Estas normas se aplican a SpriteLab, MarkdownLab y a cada nueva herramienta de DevelopmentSuite.

- Usar la barra compacta de SpriteLab de 36 DIP. Mostrar icono, producto y menús en una sola fila. Reservar espacio libre para arrastrar y conservar el doble clic, la maximización, restauración y los atajos del sistema. Cada control de ventana ocupa 46 DIP. Mostrar el documento o proyecto en su área de trabajo.
- Tomar MarkdownLab como referencia para desplegables, herramientas y Acerca de. Dibujar los iconos de línea en una caja de 18 DIP y usar el mismo dibujo para la misma acción. El icono debe tener nombre accesible y tooltip. La pestaña activa usa un indicador además del color de fondo. Los separadores usan el color de borde.
- Botones, casillas, pestañas, listas, menús, barras de desplazamiento y tooltips heredan la paleta. Revisar reposo, foco de teclado, selección, puntero, pulsación y deshabilitación. El texto normal siempre usa tinta del tema y el texto secundario su variante atenuada.
- Llamar al diálogo **Preferencias / Preferences**. Agrupar idioma en General, tema en Apariencia y reservar las opciones específicas del producto para sus propias pestañas. Colocar Cancelar y Guardar a la derecha, en ese orden. Escape descarta. Aplicar al guardar sobre la sesión actual conservando documentos, historial, selecciones, campos sin aplicar y distribución.
- Acerca de presenta el logo oficial del producto, nombre, versión de ensamblado, autoría de Farga Studios, marca del estudio, licencia MIT, descripción, enlace al repositorio y Cerrar. La marca blanca corresponde al tema oscuro y la negra al claro. Los originales proceden del [perfil de Farga Studios](https://github.com/Farga-Studios/.github/tree/4168b014e714f597ed0f78f8767f314a024f155c/assets/brand). Se conservan en `docs/brand`. Los PNG de las aplicaciones son rasterizaciones de esos SVG.
- Mostrar un solo indicador de cambios pendientes. Los recientes muestran el nombre de archivo y reservan la ruta completa para el tooltip. Limpiar la ruta al cerrar el último documento. Excluir de la interfaz los identificadores de fases internas.

## Aceptación final D6

Design System 1.0 aceptado por Manu en D6.2 con 15/15 comprobaciones visuales correctas. D6.1 incorporó las correcciones de las dos aplicaciones. Las pruebas de instalación y recuperación finalizaron con aceptación del propietario. T08 obtuvo 6/6. [Registro D7](D7-PUBLICACION.md).
