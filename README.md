# homebrew-hammurabi

[Hammurabi](https://github.com/Sha0huaZhang/Hammurabi) 的 Homebrew tap ——
`.ham` 排版格式的参考实现（CLI），以及（将来的）桌面壳。

## CLI

```sh
brew tap Sha0huaZhang/homebrew-hammurabi
brew install hammurabi
hamc --version
```

装的是 **Swift 版 `hamc`**（macOS ≥ 12，Apple Silicon 与 Intel 自动选）。
`.hl` 脚本要用的 `lib/ham.py` 一并装上——`hamc` 按 `<exe>/../lib/ham.py`
找它，所以 `bin/` 与 `lib/` 的相对位置不能动。

## GUI

暂未提供。桌面壳（Tauri）将以 **cask** 形式放在 `Casks/hammurabi-desktop.rb`，
装的是 `.dmg` 里的 `Hammurabi.app`。

cask 只适用于 macOS；Linux 那边走 deb / rpm / AppImage。

## 为什么 formula 和 cask 分开

- **formula** 装进 Cellar 再软链进 `PATH`，这是"命令行工具"的语义
- **cask** 是把 `.app` 放进 `/Applications`，只给 GUI 用
- 两者同名会让 `brew install hammurabi` 产生歧义，所以 GUI 那份叫
  `hammurabi-desktop`

## 版本

`Formula/hammurabi.rb` 由主仓库的 `tools/brew-formula.sh` 生成，**别手改**；
升版本时重跑一次脚本即可。文件头也写了这句。
