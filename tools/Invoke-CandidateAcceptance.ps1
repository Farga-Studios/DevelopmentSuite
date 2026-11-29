#requires -Version 7.0
param(
    [Parameter(Mandatory)][ValidateSet('SpriteLab','MarkdownLab')][string]$Product,
    [ValidateSet('Estado','Verificar','Iniciar')][string]$Accion = 'Estado',
    [string]$Repos = 'E:\ProyectoTower',
    [string]$Paquetes = 'E:\FargaTests'
)
$ErrorActionPreference = 'Stop'
if ($Product -eq 'SpriteLab') {
    $target = '0.7.0'
    $baseline = '0.6.11'
    $app = 'SpriteLab.App.exe'
    $id = '{B637E3EE-3A57-474F-9F87-C70E3F12AE3B}'
    $public = 'src/SpriteLab.App/Updates/PublicKey.pem'
    $updates = 'Updates'
} else {
    $target = '1.8.0'
    $baseline = '1.7.3'
    $app = 'MarkdownLab.exe'
    $id = 'Sealsworn.MarkdownLab'
    $public = 'MarkdownLab/Updates/PublicKey.pem'
    $updates = 'Workspace/updates'
}
$key = Join-Path $Repos "$Product/$public"
$lab = Join-Path $Repos 'DevelopmentSuite/tools/LocalUpdateLab'
$candidate = Join-Path $Paquetes "$Product-$target"
$previous = Join-Path $Paquetes "$Product-$baseline"
$reg = Get-ItemProperty -LiteralPath "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\${id}_is1" -ErrorAction SilentlyContinue
$version = $null
if ($reg.InstallLocation) {
    $file = Get-Item -LiteralPath (Join-Path $reg.InstallLocation $app)
    $v = $file.VersionInfo
    $version = "$($v.FileMajorPart).$($v.FileMinorPart).$($v.FileBuildPart)"
}
$jp = Join-Path $env:LOCALAPPDATA "$Product/$updates/$Product.journal.json"
$transaction = if (Test-Path -LiteralPath $jp) { Get-Content -LiteralPath $jp -Raw | ConvertFrom-Json }
Write-Host "$Product · registro $($reg.DisplayVersion) · ejecutable $version · $($reg.InstallLocation)"
Write-Host "Diario $jp · fase $($transaction.Phase) · $($transaction.PreviousVersion) → $($transaction.TargetVersion) · $($transaction.Id)"
if ($Accion -eq 'Estado') { return }

function Invoke-Lab([string[]]$LabArgs) {
    & dotnet run --project $lab -c Release -- @LabArgs
    if ($LASTEXITCODE -ne 0) { throw "LocalUpdateLab terminó con código $LASTEXITCODE." }
}
# Primero se autentica el índice. Solo se aceptan los dos nombres locales esperados.
$rsa = [Security.Cryptography.RSA]::Create()
try {
    $rsa.ImportFromPem([IO.File]::ReadAllText($key))
    $index = [IO.File]::ReadAllBytes("$candidate/SHA256SUMS")
    if (!$rsa.VerifyData($index,[IO.File]::ReadAllBytes("$candidate/SHA256SUMS.sig"),[Security.Cryptography.HashAlgorithmName]::SHA256,[Security.Cryptography.RSASignaturePadding]::Pkcs1)) { throw 'Firma de SHA256SUMS incorrecta.' }
} finally { $rsa.Dispose() }
$expected = foreach ($name in "$Product-$target-win-x64-setup.exe","$Product-$target-win-x64.zip") {
    (Get-FileHash -LiteralPath (Join-Path $candidate $name)).Hash.ToLowerInvariant() + '  ' + $name
}
if ([Text.Encoding]::UTF8.GetString($index) -cne (($expected -join "`n") + "`n")) { throw 'El ZIP o el instalador no coincide con el índice firmado.' }
foreach ($pair in @(@($previous,$baseline),@($candidate,$target))) {
    $meta = Get-Content -LiteralPath (Join-Path $pair[0] 'metadata/update.json') -Raw | ConvertFrom-Json
    if ($meta.version -cne $pair[1]) { throw 'Versión de manifiesto inesperada.' }
}
Invoke-Lab @($Product,'0.0.0',$previous,$key)
Invoke-Lab @($Product,$baseline,$candidate,$key)
if ($Accion -eq 'Verificar') { return }

if ($version -ne $baseline -or $reg.DisplayVersion -ne $baseline) { throw "Se requiere la base instalada $baseline." }
if ($transaction -and $transaction.Phase -notin 'Completed','RolledBack','Aborted') { throw 'Recuperación pendiente. Revisa el diario en la aplicación.' }
# LocalUpdateLab exige INSTALL interactivo y vuelve a verificar registro, procesos, paquetes y diario.
Invoke-Lab @($Product,$baseline,$candidate,$key,'--install',$previous,$reg.InstallLocation)
