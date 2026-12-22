class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "d92850f93676648750a01e9b4d1a4f82c0ee9bf85fe2b52cd725c864f5628ed1"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "0e731223dfb7d92137cbcc980580c21e5d612c29800218ef03abb14322a1e7ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4848329c4570b606b691c1f4018af0281b5d5b43455b1daedc2cfc90099aa719"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.3.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c3a19d5d2df3c137b6396cc42c24998118b0b91030beacde4cad278b6cf867d"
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
