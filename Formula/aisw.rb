class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.10/aisw-aarch64-apple-darwin"
      sha256 "c604c11513928a43fea7f5aacef5a39653f408544bb050e2058663d754334156"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.10/aisw-x86_64-apple-darwin"
      sha256 "a3f593cf4a0038fdf42572b4a71f39de1301d43831293e28bd31db15530ee725"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.10/aisw-aarch64-unknown-linux-gnu"
      sha256 "52ed5834090422f256c5fb077b40c0654a63f8bf7637b6e25b9bc0a5bcba3aea"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.10/aisw-x86_64-unknown-linux-gnu"
      sha256 "3ad695034cab83384bc5e2b0789bd12bfc2b535318db3eebdd77ba6b2db444fb"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
