class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.12.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "abba728d009e2e6c247205cac136f409b60f8493562e1b9c0ace7c3635cec5eb"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.12.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "828ccf2b671070e9d8eed2856e63af861a062e29d124789e9c9d752ee3d25c74"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.12.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "019e30e52d416311a5d81c986f6b2a058003b4cec04acebe0106dac6d0a3a136"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.12.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a769b1d72462af75cee375c603c6b65586973162925d6924bbe9f92c4a49c2ee"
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
