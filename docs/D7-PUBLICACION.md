# D7 · Publicación de SpriteLab 0.7.0 y MarkdownLab 1.8.0

Design System 1.0 y ambas aplicaciones están aceptados por el propietario para Windows x64. Los pasos de publicación y de canal público quedan sujetos a su autorización. El paquete NuGet FargaStudios.Suite.Updater permanece en 0.3.0.

## Evidencia de Windows

| Caso | Resultado comunicado por el propietario |
| --- | --- |
| T01 · SpriteLab interfaz | 9/9 |
| T02 · SpriteLab funcionalidades | 12/12 |
| T03 · MarkdownLab interfaz | Incidencias corregidas en D6.1 |
| T04 · MarkdownLab funcionalidades | 12/12 |
| T05 · Temas, idiomas y escalado | 20/20 |
| D6.2 · Aceptación visual definitiva | 15/15 |
| T08 · Aceptación final | 6/6 |

| Recorrido | Cancelación antes de copia · Aborted | Restauración · RolledBack | Actualización definitiva · Completed |
| --- | --- | --- | --- |
| SpriteLab 0.6.11 → 0.7.0 | d0f756bb-0c4f-42f4-a979-a081b0a737ec | 5ce369f9-82d4-4237-a9bb-d80be8a5969e | 08e34e64-dc6c-4a72-8e7b-bb03649a8393 |
| MarkdownLab 1.7.3 → 1.8.0 | 24bc6732-c82c-437b-b621-244196c37258 | 4861e1b8-068b-48e9-9a76-c3ef92d07c90 | ccfe3ddb-ea71-4106-961e-5662663321c6 |

El propietario confirmó conservación de proyectos, documentos y preferencias, y arranque sin solicitudes posteriores de recuperación. En D7 se leyeron el registro, la versión de ambos ejecutables instalados y los dos diarios finales Completed. Los ID de cancelación y restauración proceden de la aceptación manual.

## Archivos autorizables

| Archivo | SHA-256 |
| --- | --- |
| SpriteLab-0.7.0-win-x64-setup.exe | `5cfbac885937b91036d95295bf12b9b39d6b6081d09849d57d4543de184cfd6a` |
| SpriteLab-0.7.0-win-x64.zip | `345a1d2fb33b74410ea2adf0834f2741095fd488aef0c264a24ee0997058f846` |
| MarkdownLab-1.8.0-win-x64-setup.exe | `7edd5a341333c17601e6df85165d43d13d26f7a48d7c0721dacd31ab371e6560` |
| MarkdownLab-1.8.0-win-x64.zip | `16f55db625aa0768e22773a0d97d4fbcfb9cf716125aae8dd1372f103675c4db` |

El origen de distribución es `E:\FargaTests\<producto>-<versión>`. Cada carpeta incluye SHA256SUMS, SHA256SUMS.sig, metadata/update.json y metadata/update.json.sig. Se verificaron el índice y su firma RSA, la autenticación del manifiesto, el hash de los archivos y las bases firmadas mediante LocalUpdateLab. Los ejecutables carecen de Authenticode. La firma RSA pertenece al contrato del actualizador y al índice de archivos. Las notas para GitHub se editan por separado de las notas históricas contenidas en el manifiesto firmado.

## Secuencia tras autorización

1. Comprobar revisiones, CI y hashes contra esta tabla. Fusionar solo las PR expresamente autorizadas. En cada repositorio de aplicación fijar el commit de destino aprobado y su tag exacto, v0.7.0 o v1.8.0. Comprobar que cualquier tag existente apunta al commit previsto. Registrar SHA y URL de la release. Los artefactos que CI regenere al fusionar o etiquetar son material de compilación: la entrega procede de las carpetas aceptadas.
2. Preparar la release de cada producto con las notas bilingües de su repositorio (`docs/RELEASE-v<versión>.md`). Adjuntar instalador y ZIP **con los nombres de la tabla**, SHA256SUMS y SHA256SUMS.sig. Para MarkdownLab adjuntar además una copia byte a byte del mismo instalador bajo el nombre histórico `MarkdownLab-Setup-win-x64.exe`. Verificar su hash contra el del instalador 1.8.0. No usar el alias en el manifiesto RSA.
3. Publicar las releases con autorización. Desde una sesión **anónima** descargar los archivos de ambas releases por las URLs de las notas. La base es `https://github.com/Farga-Studios/<producto>/releases/download/v<versión>/`. Verificar respuesta HTTP satisfactoria tras redirecciones, tamaños y hashes. Comparar el índice y firma descargados byte a byte con sus originales locales previamente autenticados. Verificar también el alias. **Parar antes de tocar los canales si falla alguna descarga o comparación.**
4. Solo con autorización para el canal, preparar en cada repositorio una PR separada que copie los bytes exactos de `metadata/update.json` y `metadata/update.json.sig` a `channels/stable/` en el mismo commit. Verificar los blobs de Git contra el origen (incluidos saltos de línea). Preservar la versión anterior del par para contingencias. Revisar y fusionar ambas entradas juntas por producto una vez disponibles sus activos. Los clientes pueden ver respuestas de caché de momentos distintos; una pareja incompatible debe fallar la verificación. Reintentar cuando se estabilice la caché.
5. Ejecutar la validación pública siguiente. Registrar UTC, versión cliente, URLs efectivas, tamaños, hashes, resultado del cliente y transacción si se prueba una instalación. Si hay discrepancias detener el despliegue. Con autorización, revertir el commit del **par completo** del canal afectado. Conservar los archivos de release para clientes que ya los obtuvieron. El cambio de canal no desinstala una versión ya instalada.

## Validación pública pendiente

En PowerShell 7 ejecutar desde DevelopmentSuite para cada producto. Usar una carpeta temporal nueva. El siguiente bloque **solo lee** del canal y de la release. Requiere que los archivos ya estén públicos.

```powershell
$ErrorActionPreference = 'Stop'
foreach ($product in 'SpriteLab','MarkdownLab') {
    $v, $old, $pem = if ($product -eq 'SpriteLab') {
        '0.7.0','0.6.11','../SpriteLab/src/SpriteLab.App/Updates/PublicKey.pem'
    } else {
        '1.8.0','1.7.3','../MarkdownLab/MarkdownLab/Updates/PublicKey.pem'
    }
    $original = "E:/FargaTests/$product-$v"
    $copy = Join-Path ([IO.Path]::GetTempPath()) ("D7-" + [guid]::NewGuid())
    New-Item -ItemType Directory -Path "$copy/metadata" -Force | Out-Null
    $release = "https://github.com/Farga-Studios/$product/releases/download/v$v"
    $raw = "https://raw.githubusercontent.com/Farga-Studios/$product/main/channels/stable"
    foreach ($name in "$product-$v-win-x64-setup.exe","$product-$v-win-x64.zip",'SHA256SUMS','SHA256SUMS.sig','metadata/update.json','metadata/update.json.sig') {
        $url = if ($name.StartsWith('metadata/')) { "$raw/" + $name.Substring(9) } else { "$release/$name" }
        Invoke-WebRequest -Uri $url -OutFile "$copy/$name"
        if ((Get-FileHash "$copy/$name").Hash -ne (Get-FileHash "$original/$name").Hash) { throw "Bytes distintos: $url" }
    }
    dotnet run --project tools/LocalUpdateLab -c Release -- $product $old $copy $pem
    if ($LASTEXITCODE) { throw "Fallo al autenticar $product desde los bytes públicos" }
}
```

A continuación, en una VM Windows respaldada con la versión base instalada, abrir **Ayuda → Actualizaciones** usando el cliente real, sin transporte de laboratorio. Debe ofrecer la versión esperada, presentar las notas y verificar la descarga. Completar una instalación autorizada, comprobar datos y preferencias, confirmar funcionamiento y verificar que consultar desde la versión destino indica que está actualizada. Un error de red, firma o hash debe aparecer como error. Guardar esta evidencia antes de declarar validado el canal público.

**Compatibilidad histórica.** MarkdownLab 1.6.1 consulta la API bajo Sealsworn, exige el alias antiguo y comprueba literalmente que browser_download_url empiece por `https://github.com/Sealsworn/MarkdownLab/releases/download/`. Una URL canónica de Farga-Studios falla esa comprobación incluso si la consulta de la API se redirige. Indicar instalación manual desde la release oficial a los usuarios de 1.6.1. La aceptación de 1.7.3 sí ejercitó el contrato RSA 0.3.0. Para la transición posterior, observar por separado las descargas públicas y la experiencia real de clientes instalados.

Si cambia un hash, suspender la autorización para el archivo afectado. Un nuevo instalador requiere nuevo manifiesto y firma, nueva verificación del índice y repetir actualización, cancelación, restauración, persistencia de datos y T08. Un ZIP diferente requiere índice firmado actualizado, comparación de contenido y repetición de aceptación portátil. Cambios funcionales o visuales requieren además los casos correspondientes T01–T05 y D6.2.

## Cierre de publicación · 29 de noviembre de 2026

Se fusionaron [DevelopmentSuite #2](https://github.com/Farga-Studios/DevelopmentSuite/pull/2), [SpriteLab #3](https://github.com/Farga-Studios/SpriteLab/pull/3) y [MarkdownLab #2](https://github.com/Farga-Studios/MarkdownLab/pull/2) con CI correcto. El merge de Design System 1.0 fue 0992764507df72c9d4d9ac9821b44c38271cf7b9. El paquete NuGet sigue en 0.3.0.

| Release | Commit del tag | Activación y commit de main | CI del canal |
| --- | --- | --- | --- |
| [SpriteLab v0.7.0](https://github.com/Farga-Studios/SpriteLab/releases/tag/v0.7.0) | 8bc67c75168b8a31a119f572e0ed259a3a1e865c | [PR #4](https://github.com/Farga-Studios/SpriteLab/pull/4) · cc1e23ca2eca0f4d9a93ce23a7d139e058c66ae9 | [Correcto](https://github.com/Farga-Studios/SpriteLab/actions/runs/46275564596) |
| [MarkdownLab v1.8.0](https://github.com/Farga-Studios/MarkdownLab/releases/tag/v1.8.0) | 253f23ec310701b93e22b792fc4e0b0c941537dc | [PR #3](https://github.com/Farga-Studios/MarkdownLab/pull/3) · 8d600498fe77fcce452e54473b4e8c0af5f58595 | [Correcto](https://github.com/Farga-Studios/MarkdownLab/actions/runs/46275560942) |

Las nueve descargas públicas anónimas coincidieron en tamaño y SHA-256 con la entrega aceptada. Esto incluye el alias histórico, los dos índices y sus firmas. Los hashes de distribución son los de la tabla anterior. Cada release contiene los enlaces de descarga de sus activos.

Ambos canales se activaron por primera vez. Los commits de los tags preservan el estado anterior sin manifiesto. Los pares publicados en main coincidieron byte a byte con los cuatro archivos originales de metadata. LocalUpdateLab verificó firma, hash, retención y diario con las descargas públicas. En otra comprobación, el paquete NuGet 0.3.0 consultó directamente los canales por HTTPS, ofreció ambas actualizaciones desde las versiones base y autenticó los instaladores descargados (35 012 787 y 50 103 587 bytes respectivamente). Desde las versiones de destino devolvió que estaban al día.

### Última prueba manual en clientes instalados

En una VM Windows respaldada con SpriteLab 0.6.11 o MarkdownLab 1.7.3 instalados, ejecutar en PowerShell el bloque del producto correspondiente. La primera línea muestra la versión para el registro de la prueba.

```powershell
(Get-Item "$env:LOCALAPPDATA/Programs/SpriteLab/SpriteLab.App.exe").VersionInfo.FileVersion
Start-Process "$env:LOCALAPPDATA/Programs/SpriteLab/SpriteLab.App.exe"
```

```powershell
(Get-Item "$env:LOCALAPPDATA/Programs/MarkdownLab/MarkdownLab.exe").VersionInfo.FileVersion
Start-Process "$env:LOCALAPPDATA/Programs/MarkdownLab/MarkdownLab.exe"
```

Abrir Ayuda → Actualizaciones / Buscar actualizaciones. Comprobar versión ofrecida y notas, descargar, instalar, esperar al cierre de Inno y volver a abrir desde Inicio. Probar proyectos o documentos y preferencias, confirmar funcionamiento y consultar de nuevo. Registrar el nuevo ID Completed y la respuesta de versión al día. En el equipo ya actualizado estos comandos solo permiten comprobar la parte de versión al día. La instalación desde el canal público en los clientes reales sigue pendiente.
