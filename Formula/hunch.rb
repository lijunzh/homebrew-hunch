class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.7.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "1e371d28842270693ce3892d335c18bca8bd22dc1e504749ebb6434c9e26a7c9"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.7.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "2aba59016781343accf976daf750eb5e2da59c7623a5001cd2acd2f65f75497a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.7.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8449a9a59ce1aa28091f0f5e7fe62729da9b397ad0d946d329eb4a0606bab0f2"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.7.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a92200dd1ff8b62b7dc1711a015910d4c64cb519ca3c096143dd6824fa841bde"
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
