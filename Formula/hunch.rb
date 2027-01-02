class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.16.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.3/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "c117589449705fcdb2616ea39a7f88073cc358ad5e9f57e3abf067b682e60e4d"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.3/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "3652b7ada6c505041d4c7acb9f8a2bfe642d49c5a402cd5e2e99f68ecca5ee63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.3/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e84927c02b9b37c078dd6bc0aec510b32de31a82695ed68a9c943f4f8e31743"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.3/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7c8b092d520a06dfe9fcd09a36859a31b9f0ba7e9e2e0f980be28967e4fa305"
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
