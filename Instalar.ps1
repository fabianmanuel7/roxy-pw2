[CmdletBinding()]
param([string]$Minecraft)
$ErrorActionPreference = 'Stop'
if (!$Minecraft) {
    $found = @(Get-ChildItem -LiteralPath "$env:APPDATA/FreesmLauncher/instances" -Directory | Where-Object {
        $cfg = Join-Path $_.FullName 'instance.cfg'
        (Test-Path -LiteralPath $cfg) -and (Select-String -LiteralPath $cfg -Pattern '^ManagedPackVersionID=10042926\s*$' -Quiet)
    })
    if ($found.Count -ne 1) {throw 'Indica la carpeta minecraft de PW2 9.3.0 con -Minecraft.'}
    $Minecraft = Join-Path $found[0].FullName 'minecraft'
}
$Minecraft = (Resolve-Path -LiteralPath $Minecraft).Path
$mods = Join-Path $Minecraft 'mods'
$pack = Join-Path (Split-Path $Minecraft) 'mmc-pack.json'
if (Test-Path -LiteralPath $pack) {
    $forge = (Get-Content -LiteralPath $pack -Raw | ConvertFrom-Json).components | Where-Object uid -eq 'net.minecraftforge'
    if ($forge.version -ne '47.4.20') {throw 'Se requiere Forge 47.4.20.'}
}
foreach($name in 'embeddium-0.3.31+mc1.20.1.jar','oculus-mc1.20.1-1.8.0.jar') {
    if (!(Test-Path -LiteralPath (Join-Path $mods $name))) {throw "No se encontro $name"}
}
$jar = 'Roxy-PW2-9.3.0-Forge47.4.20.jar'
$source = Join-Path $PSScriptRoot $jar
$hash = 'C55345C64DC2026DE306720BB0A44442B60DF14064BE8EB9E667D04B2191396CE1D7BA46A6BCE0C4E3FA5ACFA39260A376076E9800F362F875118C07CCE20918'
function Assert-Digest($file,$expected){
    if((Get-FileHash -LiteralPath $file -Algorithm SHA512).Hash -ne $expected){throw "Archivo diferente al esperado: $file"}
}
Assert-Digest $source $hash
$conflict = Get-ChildItem -LiteralPath $mods -File -Filter '*.jar' | Where-Object { $_.Name -match '^(roxy|voxy|distanthorizons|nvidium|acedium)' -and $_.Name -ne $jar }
if ($conflict) {throw "Revisa mods LOD existentes antes de instalar: $($conflict.Name)"}
$target = Join-Path $mods $jar
if (Test-Path -LiteralPath $target) {Assert-Digest $target $hash}
$sub = Join-Path $mods 'roxy'
$original = Join-Path $sub 'voxy-0.2.16-beta+1.21.11.jar'
$sha = 'd5159e2e745a9c50f16c67c54303b8a991dc5a1954e5cd7edc235c6f24ad2a045cb493e128717ed4e97352366ae83b03b3d73815342421e631c2a8995c48cccb'
if (!(Test-Path -LiteralPath $original)) {
    $temp = [IO.Path]::GetTempFileName()
    try {
        Invoke-WebRequest -UseBasicParsing -Uri 'https://cdn.modrinth.com/data/fxxUqruK/versions/H3w2nVdU/voxy-0.2.16-beta%2B1.21.11.jar' -OutFile $temp
        Assert-Digest $temp $sha
        [IO.Directory]::CreateDirectory($sub) | Out-Null
        [IO.File]::Copy($temp,$original,$false)
    } finally {Remove-Item -LiteralPath $temp -Force}
}
Assert-Digest $original $sha
if (!(Test-Path -LiteralPath $target)) {[IO.File]::Copy($source,$target,$false)}
Write-Host "Roxy PW2 instalado en $mods. No se han sustituido mods."




