class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.1/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "9a0c261499e0f3689a06e8624a2365269a7ac5087d35c97931a394d3c5477928"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.1/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "e01ca57055a0abb74093825cf2c149d3cbfe69f9dbd64b687b2e2e433bc7828d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.1/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "609a7efe6f0408170ca177326cb69634a9ef38ea3fea30033d364f550480586a"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.1/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a03ef44044bebbe00a9e50c1c2f202427563d155d618d86bd75f8b8d256e9e2e"
    end
  end

  def install
    bin.install Dir["**/hunch"].first
  end

  test do
    output = shell_output("#{bin}/hunch 'The.Matrix.1999.1080p.BluRay.x264-GROUP.mkv'")
    assert_match '"title": "The Matrix"', output
    assert_match '"year": 1999', output
  end
end
