class Aisw < Formula
  desc "AI and coding agent account manager and account switcher"
  homepage "https://github.com/burakdede/aisw"
  version "0.3.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.9/aisw-aarch64-apple-darwin"
      sha256 "b18f00ff7f461373c9dde90efd9c2abfb3d7c5d7d9100afc756bd36a23527f0c"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.9/aisw-x86_64-apple-darwin"
      sha256 "80402b1dcdd9a5fc161d3eec5aabd7502de262238dcf323440fd1c1381893925"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/burakdede/aisw/releases/download/v0.3.9/aisw-aarch64-unknown-linux-gnu"
      sha256 "a578c1ed606f4017ca2fb5739645e47a8f72c077cd0d6a3b13e383b960216e24"
    else
      url "https://github.com/burakdede/aisw/releases/download/v0.3.9/aisw-x86_64-unknown-linux-gnu"
      sha256 "0f32441ac9fe41154f2dff2d6ce429e613643baaf1743326ef6ee249d84d8a52"
    end
  end

  def install
    bin.install Dir["aisw-*"].first => "aisw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisw --version")
  end
end
