class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.13.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "4178cad15f933ab90b5ec4135e2d7dcb21aec87ff0abf16ab342975a20f71b1d"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.13.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "aee291560264807e347fa9047841e8ae308347e8ba2bbbd69a33cd87aceb6fe2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.13.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9a1dcaa64bcc932701bc1538d7c7546493340d261dbe36716e03cb8c834cf87"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.13.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51fbbfa77b06cefe4fa5589baa1790016e6a5e0f095972aa42d6c6bb899c72b4"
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
