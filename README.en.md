# Brave Portable

Windows portable build of Brave, produced with the [ChromiumPortable](https://github.com/Piracola/ChromiumPortable) builder.

- Installer comes from the official [brave/brave-browser](https://github.com/brave/brave-browser) GitHub Release (zip), verified by SHA256
- Targets: `brave_stable` (x64), `brave_arm64` (ARM64)
- Chrome++ integrated; profile and cache live in `Data` and `Cache` next to the app
- Downloads and notes: <https://piracola.github.io/ChromiumPortable/brave/>

## Build

```powershell
$env:GITHUB_TOKEN = (gh auth token)
$exe = ..\ChromiumPortable\target\release\portable-builder.exe
& $exe --config browser.json --workdir . build-targets brave_stable,brave_arm64
```

See [ChromiumPortable/docs/DEVELOPMENT.md](https://github.com/Piracola/ChromiumPortable/blob/main/docs/DEVELOPMENT.md) for the builder itself.
Brave is copyright Brave Software. This repository only holds build configuration and scripts, MIT licensed.
