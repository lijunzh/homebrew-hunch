class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.1/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "c67e46481f4f08708332e933bfb7ee360264d02ee4da8c45251418fc316832a0"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.1/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "933611c80f563e43417f3cba008258bbf1432433554959ad61b9fdfcf319a67b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.1/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5ca722d04dfa73e2e9dd9ef2cf93ffc18912d7893cddf7622de4d2ebcb54f5a"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.1/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c67119dc51626e5b316daf7693a178877cc388b9cc980927c2a9cf7e4fd6b06"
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
