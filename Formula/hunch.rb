class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "51314ab1047e4fbbcc9bc6eda378fceea6f1e3cff39e588d625fe3e01dac743f"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "bca9c2731aa1b23f9cffb9c4ae9fc848035f6d9076579ec64fbfd680c136870c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "485ba11fd3c98d919c8c579464fc27ad4ff11f212f73c357460ce1ea9b90a556"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b331891e22abc534b3e296e4dda5e09dbf0149085a44de57a0f506be689e85ac"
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
