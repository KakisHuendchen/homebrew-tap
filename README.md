# MAGI Desktop Homebrew Tap

MAGI Desktop 的非官方 Homebrew 安装渠道。当前提供实验性预发行测试版，并非已通过正式发行验收的版本。

## 安装（实验性测试版）

仅限 Apple Silicon ARM64；macOS 26.5（26.5.0）为本机测试环境，26.6.2 已开放实验性安装测试，尚未验证运行兼容性。需预先安装官方 ChatGPT 桌面应用并登录自己的账号。当前记录的客户端版本为 26.1120.50957（Build 30866），其他版本尚未验证。

```bash
brew install --cask shazhudao1412/tap/magi-desktop
```

保存工作，完全退出 ChatGPT（Command + Q），再从应用程序目录打开 MAGI Desktop，或运行：

```bash
open -a "MAGI Desktop"
```

卸载：`brew uninstall --cask shazhudao1412/tap/magi-desktop`。

## 版本与限制

- [项目主页](https://github.com/shazhudao1412/MAGI-Desktop) · [公开预发行版本](https://github.com/shazhudao1412/MAGI-Desktop/releases/tag/v1.0.0-local-test) · [Cask](Casks/magi-desktop.rb)
- Cask 的下载 URL 和 SHA-256 已与已发布 DMG 的 GitHub 附件信息核对；尚未在独立 Mac 上实际执行 Homebrew 安装验证。
- 测试包采用 ad-hoc 签名，未经 Apple 公证。请勿关闭 Gatekeeper 或全局移除隔离属性。
- 主题使用本地 CDP 调试接口；其他本机进程可能访问渲染环境。不要将接口暴露至网络，不用时退出 ChatGPT。
- 素材再分发授权、上游许可证及安全加固仍待完成；不属于正式发行版。

## English

Experimental pre-release cask for Apple Silicon macOS 26.5 and 26.6.2. The latter is enabled for experimental testing only; runtime compatibility remains unverified. Run the fully qualified install command above. Install the official ChatGPT app first. The published asset URL and SHA-256 have been matched against GitHub release metadata; independent Mac installation, security and artwork permission reviews are pending. The app is ad-hoc signed and not notarized. Do not disable Gatekeeper globally.
