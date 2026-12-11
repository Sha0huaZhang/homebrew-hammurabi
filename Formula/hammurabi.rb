# 由 tools/brew-formula.sh 生成，别手改——升版本时重跑一次即可。
class Hammurabi < Formula
  desc "Typesetting-grade plain text: .ham documents and the hamc renderer"
  homepage "https://github.com/Sha0huaZhang/Hammurabi"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Sha0huaZhang/Hammurabi/releases/download/v0.2.0/Hammurabi-macOS-arm64.tar.gz"
      sha256 "5afe1bd4bc96e87c8bdd2257c3572d1455d48bf8bcb7892dad21eb6bdf93275f"
    end
    on_intel do
      url "https://github.com/Sha0huaZhang/Hammurabi/releases/download/v0.2.0/Hammurabi-macOS-amd64.tar.gz"
      sha256 "d1589388a11b4fc78eb9d790eaac661fa27ec0deb8b1e4b20f232f919afc66a0"
    end
  end

  def install
    # 包内是 Hammurabi-macOS-<arch>/{bin/hamc,lib/ham.py}。
    # hamc 按 <exe>/../lib/ham.py 找 Python 库（.hl 脚本要用），
    # 所以 bin/ 与 lib/ 必须保持这个相对位置——Homebrew 的 bin 软链
    # 会被 hamc 的 resolvingSymlinksInPath 解析回真实路径，因此软链也对。
    #
    # 用 **/ 而不是 */：Homebrew 解包时会剥掉单一的顶层目录，
    # 于是 buildpath 里其实是 bin/hamc 而不是 Hammurabi-macOS-arm64/bin/hamc。
    # 两种都认，免得哪天 Homebrew 改回保留顶层目录就装不上。
    bin.install Dir["**/bin/hamc"].first => "hamc"
    lib.install Dir["**/lib/ham.py"].first
    prefix.install Dir["**/LICENSE"].first
    prefix.install Dir["**/README.txt"].first
  end

  test do
    assert_match "hamc #{version}", shell_output("#{bin}/hamc --version 2>&1")
    system "#{bin}/hamc", "--help"
  end
end
