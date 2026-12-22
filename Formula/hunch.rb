class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.6.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "14fd4673ceaac16a7e4f2bdca38d5b266f63694faf62d89ec31f87a616880134"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.6.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "15afb9cd8f1d927bb466d857a5ae90e2ce0778842ed15a46f1fafbb29384f5af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.6.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d9e36893000c6c4e7095324439bc5af890043058e3c0a5c7ee35cb8a082cb0d"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.6.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a4ae559464f6c2878e41d82a30ebc9b18bd0093052f2f675af9d4d8e0c42b47"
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
