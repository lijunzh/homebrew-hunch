class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.2/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "db0d168f1aa4b3cc40e02eb5277b5524ebb1b8c2a5eddc28cccb072ab6d0e882"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.2/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "b7eeabb021b12b03c0752207c52462329edefff59f19f1456f471a1b89b240df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.2/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3700269d18c4badf9091bef1072a6836aeec5993dddb61f44e9204882bb6ad95"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.2/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d59e6179b8d5e26edfde9b06124aab10381c2b8543376ab4b86cbf0a082f8ad0"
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
