class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "c73c434fced1eb199604d2a06c54b11d11f43bbd7c184c1c33fbd55562673e29"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "fcda7d14bc90e144a654ba088c9b56faf21ff324210d946048b8a4f303328759"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "307715633c66ac6b09b12c6537188ff678150093875d87ec1fd6a791676b6be6"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.2.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6663a14ea57dfbfc6f56ce945fd68f1269e87d38d3f960319b5f4c29d666690f"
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
