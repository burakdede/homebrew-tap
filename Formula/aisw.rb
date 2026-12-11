class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.12/aisw-aarch64-apple-darwin"
      sha256 "6ed739fff1dce91bff06407dad1901aa3c6fd38261ca7b1f9a37d9ece6f3b6cd"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.12/aisw-x86_64-apple-darwin"
      sha256 "27afb451fb946defeea1961bb9edd175832ac8211488856d40f824cabf7a030e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.12/aisw-aarch64-unknown-linux-gnu"
      sha256 "8eb97ea5bd3c19fe31370693b7f66de5a914517357526f586289c35b134e2e74"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.12/aisw-x86_64-unknown-linux-gnu"
      sha256 "2e987a925fbd8f3889c965d44a73bb6d02e5f3ad96df3959c737905f1d1a9a50"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
