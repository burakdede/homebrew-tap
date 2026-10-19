class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.11/aisw-aarch64-apple-darwin"
      sha256 "ee20ded79ed7368ba49f9bf5118a2ed200a53e11f2ea5351abe830124ebf0e22"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.11/aisw-x86_64-apple-darwin"
      sha256 "60e95283d683a5d419b8974c0037335985907032911bd692f8ec9277a486a8e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.11/aisw-aarch64-unknown-linux-gnu"
      sha256 "a2ad252f6cfca9acecfba43338246eb43935dfac1558aa6f19e0804239e03f52"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.11/aisw-x86_64-unknown-linux-gnu"
      sha256 "27a4f1623206b3413ed1303fc4b2ae80d1806fe11c0909bcce1671886389f023"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
