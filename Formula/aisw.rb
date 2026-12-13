class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.13/aisw-aarch64-apple-darwin"
      sha256 "d199851f959424a34f2281f02d7dee9453b18788a0d26690f10db4dd528fae18"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.13/aisw-x86_64-apple-darwin"
      sha256 "5abcb618de66b7725594066e242fa193639adaa9840b3f216b515d61af634d60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.13/aisw-aarch64-unknown-linux-gnu"
      sha256 "01d5a48830cbd43b77e082946428ae10579a6edb1032c1f1bd7886e157aaa87f"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.13/aisw-x86_64-unknown-linux-gnu"
      sha256 "dcdd272a14770bd08df8a48c505f7667af1a6147883b0627e1d2d4b6944b248d"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
