class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.14/aisw-aarch64-apple-darwin"
      sha256 "3b04ec380214d0fe3f724276e8f082b80775b5d90f8f53efc9307a8c67bb831b"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.14/aisw-x86_64-apple-darwin"
      sha256 "31c074da83345f0e2a6f2a93a97f673f703c3759fcc1d14c7b42575281841b5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.14/aisw-aarch64-unknown-linux-gnu"
      sha256 "376782ff469501d763688ffceddef5692a81cc251fadc36b7f6c3266c43171e9"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.14/aisw-x86_64-unknown-linux-gnu"
      sha256 "fee888e1cdda9364248569d5055825c9f0f826d2f9654fc4dae1aa87a99d3a9b"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
