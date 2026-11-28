# MAGI Desktop Homebrew Tap

**当前为禁用的待发布 Cask 草稿，尚不可安装。**

本仓库公开，但测试 DMG 仅保存为 MAGI-Desktop 仓库中的 Draft + Pre-release。草稿并非公共下载入口。

[项目与发行状态](https://github.com/shazhudao1412/MAGI-Desktop#安装方式) · [Cask 草稿](Casks/magi-desktop.rb)

## 安装状态

以下仅是公开验收通过后的目标命令，当前会被禁用保护拦截：

```bash
brew install --cask shazhudao1412/tap/magi-desktop
```

Cask 当前 URL 和 SHA-256 标识 local-test 候选包，不是已验收公开版。启用前必须替换为最终已发布 DMG 的精确 URL、版本与 SHA-256，并实际下载核验和测试安装。不要通过强制选项绕过禁用。

## 条件与限制

- 仅 Apple Silicon ARM64；记录的本机环境为 macOS 26.5、ChatGPT 26.1120.50957（Build 30866）。Cask 限制 macOS 26，并为非 26.5 版本保留禁用保护；跨设备仍未验证。
- 需要官方 ChatGPT 客户端和自己的账号。安装目标为 `MAGI Desktop.app`。
- 测试包为 ad-hoc 签名，未经 Apple 公证。无需且不应关闭 Gatekeeper；不提供全局移除隔离属性的命令。
- 公开前须解决 NERV 素材再分发授权或移除素材、审查代码和依赖许可、完成本地 CDP 安全加固及独立 Mac 验收。

## 维护者启用步骤

1. 完成上述发布验收，以新的公开构建生成校验文件（只含哈希和文件名）。
2. 发布通过验收的 DMG，匿名下载后确认 SHA-256 一致。
3. 更新 Cask 的版本、精确 URL、SHA-256 和已验证系统限制，然后解除发布禁用；保留未验证系统的保护。
4. 运行 Homebrew 解析与实际安装、卸载检查，确认 Applications 中的应用名称及首次启动行为。
5. 验证成功后再将项目 README 改为可用安装入口。
