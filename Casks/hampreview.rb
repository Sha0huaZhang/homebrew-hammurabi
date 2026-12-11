# 由发布流程手写维护：dmg 由本地构建（macOS 版没进 CI），升版本时改 version 与 sha256。
cask "hampreview" do
  version "0.2.0"
  sha256 "2b5d44e1f781b0fd55afc0bcd1cfaa0642cec75e4a35e98ddb508931c7b8e454"

  url "https://github.com/Sha0huaZhang/Hammurabi/releases/download/v#{version}/HamPreview-macOS-arm64.dmg"
  name "HamPreview"
  desc "Hammurabi 文档预览与编辑：左侧改字，右侧实时排版"
  homepage "https://github.com/Sha0huaZhang/Hammurabi"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "HamPreview.app"

  caveats <<~EOS
    HamPreview 是 ad-hoc 签名、未公证的包，首次打开请右键 →「打开」。
    若被直接拦下，可执行：
      xattr -dr com.apple.quarantine "#{appdir}/HamPreview.app"
  EOS

  zap trash: [
    "~/Library/Application Support/org.summerwave.hampreview",
    "~/Library/Caches/org.summerwave.hampreview",
    "~/Library/Preferences/org.summerwave.hampreview.plist",
    "~/Library/Saved Application State/org.summerwave.hampreview.savedState",
  ]
end
