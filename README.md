# Brave 便携版

Brave 的 Windows 便携版构建，基于 [ChromiumPortable](https://github.com/Piracola/ChromiumPortable) 构建核心。

- 安装包取自 [brave/brave-browser](https://github.com/brave/brave-browser) 的官方 GitHub Release（zip），带 SHA256 校验
- 目标：`brave_stable`（x64）、`brave_arm64`（ARM64）
- 集成 Chrome++，用户数据保存在解压根目录的 `Data`、`Cache`
- 下载与说明：<https://piracola.github.io/ChromiumPortable/brave/>

## 构建

```powershell
$env:GITHUB_TOKEN = (gh auth token)
$exe = ..\ChromiumPortable\target\release\portable-builder.exe
& $exe --config browser.json --workdir . build-targets brave_stable,brave_arm64
```

构建核心的使用方法见 [ChromiumPortable/docs/DEVELOPMENT.md](https://github.com/Piracola/ChromiumPortable/blob/main/docs/DEVELOPMENT.md)。
Brave 版权归 Brave Software 所有，本仓库只包含构建配置与脚本，遵循 MIT 许可证。
