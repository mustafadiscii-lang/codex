$ErrorActionPreference='Stop'
$triplet = switch($env:TARGET) { 'x86_64-pc-windows-msvc' { 'x64-windows' } 'aarch64-pc-windows-msvc' { 'arm64-windows' } default { throw 'bad target' } }
$hostTriplet = if($env:RUNNER_ARCH -eq 'ARM64') { 'arm64-windows' } else { 'x64-windows' }
$manifest = Join-Path $env:GITHUB_WORKSPACE '.github/voice-sdk'
$install = Join-Path $env:RUNNER_TEMP 'voice-sdk'
$ports=Join-Path $env:RUNNER_TEMP 'voice-ports'
$baseline = (Get-Content -Raw (Join-Path $manifest 'vcpkg.json') | ConvertFrom-Json).'builtin-baseline'
git init -q $ports
if ($LASTEXITCODE -ne 0) {throw 'git failed'}
git -C $ports fetch --depth=1 https://github.com/microsoft/vcpkg.git $baseline
if ($LASTEXITCODE -ne 0) {throw 'git failed'}
git -C $ports checkout -q --detach FETCH_HEAD
if ($LASTEXITCODE -ne 0) {throw 'git failed'}
if ((git -C $ports rev-parse HEAD) -ne $baseline){throw 'bad ref'}
vcpkg install "--vcpkg-root=$ports" "--x-manifest-root=$manifest" "--x-install-root=$install" "--triplet=$triplet" "--host-triplet=$hostTriplet"
if ($LASTEXITCODE -ne 0) { throw "Voice SDK command failed with code $LASTEXITCODE" }
$pkg = Join-Path $install "$hostTriplet/tools/pkgconf/pkgconf.exe"
$sdk = Join-Path $install $triplet
$env:PKG_CONFIG_LIBDIR="$sdk/lib/pkgconfig;$sdk/share/pkgconfig"
& $pkg --atleast-version=1.28 gstreamer-1.0
if ($LASTEXITCODE -ne 0) { throw "Voice SDK command failed with code $LASTEXITCODE" }
& $pkg --modversion gstreamer-app-1.0 gstreamer-audio-1.0 glib-2.0
if ($LASTEXITCODE -ne 0) { throw "Voice SDK command failed with code $LASTEXITCODE" }
Add-Content $env:GITHUB_ENV "PKG_CONFIG=$pkg"
Add-Content $env:GITHUB_ENV "PKG_CONFIG_LIBDIR=$env:PKG_CONFIG_LIBDIR"
Add-Content $env:GITHUB_ENV "PKG_CONFIG_ALLOW_CROSS=1"
Add-Content $env:GITHUB_PATH "$sdk/bin"
