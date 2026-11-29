# Candidatos finales · T06 SpriteLab y T07 MarkdownLab

Ejecutar en **PowerShell 7**, desde Windows x64, con el mismo usuario que instaló la base de prueba. El script usa el SDK .NET 10 para LocalUpdateLab, las claves públicas fijadas en los proyectos y el transporte local del laboratorio.

| Caso | Producto | Base firmada e instalada | Candidato |
| --- | --- | --- | --- |
| T06 | SpriteLab | 0.6.11 | 0.7.0 |
| T07 | MarkdownLab | 1.7.3 | 1.8.0 |

## Preparación y comprobación sin instalar

```powershell
Set-Location E:\ProyectoTower\DevelopmentSuite
$prueba = '.\tools\Invoke-CandidateAcceptance.ps1'
$producto = 'SpriteLab'   # Para T07, usar 'MarkdownLab'
& $prueba -Product $producto -Accion Estado
& $prueba -Product $producto -Accion Verificar
```

**Estado** lee el registro HKCU, la versión del ejecutable y el diario del usuario. **Verificar** autentica el ZIP y el EXE contra SHA256SUMS y su firma, y ejecuta LocalUpdateLab dos veces en carpetas temporales. Se esperan dos mensajes PASS, uno para la base y otro para el candidato. Si fallan firma, hash o retención, detener el caso. Los estados iniciales registrados fueron Aborted para ambos productos. Los identificadores se recogen en el informe.

Preparar una copia de prueba del proyecto completo de SpriteLab (incluidas sus fuentes) o del documento Markdown con sus imágenes. Guardar las modificaciones, cerrar la aplicación, respaldar sus datos y preferencias fuera de la carpeta de instalación y anotar idioma, tema y preferencias representativas. Trabajar sobre una segunda copia de los datos. Registrar hashes de los originales o copias de referencia, contenido esperado y rutas. Para T06 anotar dimensiones, clips y fotogramas; para T07, texto, imágenes y vista previa. Para una instalación de prueba reproducible puede utilizarse una instantánea del entorno completo.

## Secuencia por producto

Realizar las tres rondas en este orden. Tras cada ronda ejecutar **Estado** y guardar el ID y la fase observados. Cada inicio genera una transacción nueva y verifica de nuevo el paquete previo. Cerrar la aplicación y todos los instaladores antes de cada inicio.

```powershell
& $prueba -Product $producto -Accion Iniciar
```

LocalUpdateLab comprueba la ubicación y la versión instaladas y pide escribir **INSTALL** en la consola. Hacerlo únicamente al iniciar a mano la ronda prevista sobre la instalación de prueba respaldada. El asistente de Inno se abre con seguimiento. Abrir directamente el EXE descargado omitiría la transacción que se está probando.

1. **Cancelar antes de la copia.** En la primera pantalla de Inno, cancelar y confirmar la salida **antes de pulsar Instalar**. Esperar al cierre completo. El ejecutable debe seguir en la versión base. Abrir la aplicación, probar que abre, edita y guarda una copia de prueba. En Ayuda → Actualizaciones (o Buscar actualizaciones), resolver la interrupción mediante **Continuar con mi versión** solo después de comprobar que no hubo copia, que el instalador terminó y que la versión previa funciona. Resultado esperado: nueva transacción **Aborted**, versión base y datos conservados. Si hubo copia o hay dudas, dejar el diario intacto y pasar a diagnóstico manual.
2. **Instalar y restaurar.** Cerrar la base, ejecutar de nuevo **Iniciar**, escribir **INSTALL** y completar Inno. Esperar a que termine y abrir la aplicación instalada desde Inicio. Verificar la versión en Acerca de, las preferencias y los datos. Antes de confirmar el funcionamiento de esta actualización, abrir la recuperación desde Ayuda, elegir **Restaurar versión anterior** y confirmar copia de seguridad y compatibilidad. Completar el instalador de la base retenida. Abrir esa base, probar apertura, edición y guardado/exportación sobre las copias. Confirmar su funcionamiento desde recuperación después de salir el instalador. Resultado esperado: **RolledBack**, 0.6.11 o 1.7.3 y datos utilizables. El ZIP portátil no participa en esta ronda.
3. **Instalar y confirmar.** Cerrar la base restaurada y repetir **Iniciar**. Completar Inno, esperar a su cierre, comprobar Acerca de, documentos/proyectos y preferencias como en la ronda anterior. En recuperación elegir **Confirmar funcionamiento**. Resultado esperado: nueva transacción **Completed** y versión 0.7.0 o 1.8.0. Volver a abrir la aplicación y comprobar que ya no solicita resolver esa transacción.

En cada ronda, comprobar los hashes de las referencias y reabrir los archivos de prueba. Una edición deliberada se guarda con otro nombre. Registrar la versión, ID, fase, resultado de apertura/edición/guardado y preferencias observadas. Una discrepancia bloquea la aceptación. Conservar el diario, los recibos y los paquetes retenidos para el diagnóstico.

Las firmas RSA autentican los metadatos y los archivos de distribución. Windows trata por separado la identidad Authenticode del ejecutable. Esta prueba usa archivos locales y no valida la disponibilidad del canal público.
