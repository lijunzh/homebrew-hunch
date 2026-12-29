class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.16.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.2/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "d959e091b6c0fc393ab619ef57726dbbaa35c8acafb171ef69a9a58e8a0ad1fb"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.2/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "01f11147482e33cb627a0a04242e1fa200f0bb12de0ea87329693cae2a208452"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.2/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c403a57473c6eb9f3ccb719b1444a74785573fc78cbdb42df53711a4ba19dee8"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.2/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc88a5a56f205b0852ae23edda8a2f8b70c4e01319e962f0b2690f8a6b18434d"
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
