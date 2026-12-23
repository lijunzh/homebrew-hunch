class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.9.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "23be6b47a0cdaaada884e6421fe2c29647d5dacde92b10eccf17988ec8923ef7"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.9.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "6fdc2c77af046ee36fb893a5b46d4acce1c2c41b7b1c8a331a943f29a9f04e08"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.9.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "995b4b118c6964ed9f20eeb9433843a01d4dac764821b4ea055e05d464572652"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.9.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60eb37b9f027957b27521dbe613fc4ab4fc0461594a94e0cdc560550a77d57eb"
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
