class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "7797cefbbe17719905530ea934554bef27090df2bc5eb343f58e4ed3e3804792"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "55c1bdeac167c4f97f40a137961ab3b1dc4721db44ae7991aecf4e1f3ed4ffb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f93747f250096ef4296c4eef5d5c547cebdae18a0bf2700856b6d9e3eede1e52"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.10.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fbc72af14972b41bae2f52b5c3c04da4bb55594b4e0214eae23b4e8314235ca"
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
