# Stremio Web 本机启动器

在 macOS 上启动或停止 Stremio Web 页面和配套流媒体服务。两个服务都绑定到本机回环地址。适用于已经构建好 Stremio Web 并已安装 StremioService 0.1.21 的机器。此工具独立于 Stremio 官方项目。

## 使用

将构建产物放在启动脚本旁的 stremio-web/build 目录，或从终端通过 STREMIO_WEB_BUILD 指向已有构建目录。流媒体服务应安装在 /Applications/StremioService.app。运行需要 zsh、launchctl、curl 和 /usr/bin/python3。

双击「启动Stremio.command」打开页面。端口 8080 用于网页，11470 用于流媒体 API。双击「停止Stremio.command」停止后台服务。

如已有构建目录，可在终端运行以下命令，将路径替换为实际路径。

```sh
STREMIO_WEB_BUILD="/path/to/stremio-web/build" ./启动Stremio.command
```

项目只包含启动脚本和本机服务配置。Stremio Web 和 Stremio Service 需单独获取。
