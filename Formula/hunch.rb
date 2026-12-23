class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.1/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "d93f36b482bc4f78078dea8c297af98f161d7df75ef5102700eb6f0a1fa7e265"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.1/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "c2fa35fd79db2d75051255da9ee1e347585cd5c567f6b5bc87536424bbe219b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.1/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f026740a0126d4c193dba2a099b185b4233434167375296263fc81848dfbf9ec"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.1/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "803bad724033d4a6629fa6138f3687b127ceadee4a5f8fbdf0d4cf15e8f9cbfb"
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
