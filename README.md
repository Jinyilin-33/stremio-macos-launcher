# Stremio Web 本机启动器（macOS）

用两个脚本启动和停止自托管的 Stremio Web 和配套流媒体服务。浏览器打开 http://127.0.0.1:8080/，流媒体接口使用 http://127.0.0.1:11470/。启动器会将两项服务绑定到本机回环地址。此工具由社区独立维护，Stremio 软件需要单独获取。

## 准备环境

- macOS、Git、Node.js 22 或更高版本，以及 pnpm 11。可以用 `git --version`、`node --version` 和 `pnpm --version` 确认。
- 确保 `/usr/bin/python3 --version` 能运行。如果系统提示安装 Xcode 命令行工具，先完成安装。
- 从 [Stremio 官方服务下载页](https://www.stremio.com/download-service) 获取 Stremio Service 0.1.21，将 `StremioService.app` 放进 `/Applications`。启动器会直接运行应用自带的流媒体组件。该版本的 Mac 安装包是 Intel 版，在 Apple 芯片上需要 Rosetta。如果官方下载页已更换版本，请在仓库提一个 Issue，方便验证兼容性。
- 端口 8080 和 11470 要留给启动器使用。如果 Stremio Service 或其他应用已在运行，先退出占用端口的应用。

## 第一次安装

在终端执行以下命令。这里固定 Stremio Web 的源码版本，以便复现构建。

```sh
git clone https://github.com/Jinyilin-33/stremio-macos-launcher.git
cd stremio-macos-launcher
git clone --depth 1 https://github.com/Stremio/stremio-web.git
git -C stremio-web fetch --depth 1 origin 0056f20075bae8e149e7fdafc1c9c2de99fb39ae
git -C stremio-web checkout --detach FETCH_HEAD
(cd stremio-web && pnpm install --frozen-lockfile && pnpm build)
./启动Stremio.command
```

浏览器打开后，进入「设置 → 流媒体」，确认本机服务显示「在线」。用完运行 `./停止Stremio.command`。也可从 Finder 双击 Git 克隆目录中的这两个脚本。重启 Mac 后按需重新启动。

如果手上已有构建产物，可跳过 Stremio Web 下载和构建步骤，直接指定包含 `index.html` 的目录。

```sh
STREMIO_WEB_BUILD="/path/to/stremio-web/build" ./启动Stremio.command
```

## 排查与反馈

- **找不到构建目录**。确认 `stremio-web/build/index.html` 已生成，或者使用上面的 `STREMIO_WEB_BUILD` 参数。
- **端口已被占用**。用 `lsof -nP -iTCP:8080 -sTCP:LISTEN` 和 `lsof -nP -iTCP:11470 -sTCP:LISTEN` 确认占用的程序，再决定是否退出它。
- **页面能打开，但流媒体显示离线**。检查 `/Applications/StremioService.app` 是否安装成功，再用 `curl -fsS http://127.0.0.1:11470/settings` 验证本机服务是否响应。
- **脚本没有执行权限**。优先使用 `git clone` 获取文件。若从其他渠道复制过脚本，在启动器目录运行 `chmod +x 启动Stremio.command 停止Stremio.command`。

欢迎报告安装成功或失败的情况。请在 [GitHub Issues](https://github.com/Jinyilin-33/stremio-macos-launcher/issues) 附上 macOS 版本、芯片架构、Stremio Service 版本和出错步骤。粘贴日志前请移除账号、令牌及私人路径。
