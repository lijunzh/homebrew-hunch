class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "712de1cafddabc0c7b59a13e4b580c0c012be92323b6d27e11a2318577006d59"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "0292cf6154ba36c44c7ad8cab16605bb731170ad779c3e254e9ede432b29dc4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e441e3f13fe3ad5d77202cdc14958ebf133633696c936b3fd4a16f804d4732e6"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47db400713128538901944e9ed6fe2c28cb096b96223c66f312facb31b55708d"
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
