class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.5.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "2ff6609b1608d4a01a9137ee95366c33925a7239ac51fd8c0caa2f0531d51653"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.5.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "ccd68b6b69c595834d5ef2401b6eaae2041eab8452c17d7ceb2594408c49fc25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.5.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1e1ab004b78bc3b761f0ce1b61624db1fdb1ab10f2730d760481fe596726936"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.5.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f61e059fa47ddac3fb7806b1cfc322322b589ed5a830f5d1e85fba4fda6a454"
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
