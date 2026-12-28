class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "71dedf0cdc0bc1660160cf07ab93d75353537a2d76d355fa444ffe2c4a0c5294"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "3a333fb8b8a87a9839b26b74dbca556bde45c6c62733bd3a77f58639cee3c4ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f177ef982028b16d269563d564bbf667ea6ae4a1df44f2a7a95794b5c6ff7f8c"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7d0294176d99d472498ef8d0d1e7ed6c3fa44d23a8fd48b5d9be43661a828f2"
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
