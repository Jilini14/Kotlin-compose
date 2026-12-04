$ErrorActionPreference = 'Stop'
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$hash = 'cb0da6751c2b753a16ac168bb354870ebb1e162e9083f116729cec9c781156b8'
$jar = Join-Path $base 'gradle\wrapper\gradle-wrapper.jar'
$url = 'https://raw.githubusercontent.com/gradle/gradle/v8.7.0'
if (!(Test-Path $jar) -or (Get-FileHash $jar -Algorithm SHA256).Hash.ToLower() -ne $hash) {
    Invoke-WebRequest -Uri "$url/gradle/wrapper/gradle-wrapper.jar" -OutFile "$jar.tmp"
    if ((Get-FileHash "$jar.tmp" -Algorithm SHA256).Hash.ToLower() -ne $hash) {
        Remove-Item "$jar.tmp"; throw 'La suma SHA256 del wrapper no coincide.'
    }
    Move-Item "$jar.tmp" $jar -Force
}
Invoke-WebRequest -Uri "$url/gradlew" -OutFile (Join-Path $base 'gradlew')
Invoke-WebRequest -Uri "$url/gradlew.bat" -OutFile (Join-Path $base 'gradlew.bat')
Write-Host 'Wrapper preparado. Abre PracticaCompose en Android Studio.'
