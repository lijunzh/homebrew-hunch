class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.2/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "b23bb0944bb176654520440a0466d917a3cb083d733d7189234b235650f7f6fb"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.2/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "1d02d231c118c0c32bed4f63374d0fe759b96d42f37457c2fd78202821552a52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.2/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efdd4aa0edcfaf2b0861787f187902e39045504987a8fe8e2855df1a8e2b0491"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.1.2/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b1f309bf727a1e78be7c9d532fbffec06927405de9f3de494d8479f8ae01592"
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
