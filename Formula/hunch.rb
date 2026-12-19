class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.1/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "fe89911f57cc82b4f0413e3f7db3096ca59af2ad5dc27aea3f01c20666387e94"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.1/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "acdc9e519fec3a4c4425b182878a301dafc68b7ca77297e2bc9b77c9e4fe6044"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.1/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94558489d0792a3c6703df112891436b2d8003ba3b044f5f6eeca2d287b075ec"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.1/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2b1326621bef6a8b1ceae40264b4cc2043d674725d502b3a1471b697d7936c7"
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
