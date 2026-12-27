class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.15.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "52fc26e117c365066b076dc63c61cc65e410cc7b7f3bbe2a1fa14480edb52680"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.15.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "f6edc701ae8b4f88b036ab5647923db7b629b383fd0864cc505ee806148c20ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.15.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c97cfe5a320558b53d398488f25accda74b0e04ab420ad2b37ec7c99478a5cc9"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.15.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0bb3982153aec7f11eece58c3f745a8c9c5a26ac56a3af8b2c5d85f8d8a6ffd6"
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
