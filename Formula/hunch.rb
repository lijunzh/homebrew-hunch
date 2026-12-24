class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.11.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "a4e384648ecef4027d28ed88f5c3afd1a58531825be514d145e3c41f37255052"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.11.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "c25312aed4cef23a6d46b6e7529b49e5956a5a2699f5dba3e64fea78546e1aeb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.11.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d365880b401a3bff5be7f4ed83c85d6206fda350df3fd9ff23f34275fb4c9779"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.11.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "728949c1d8dd7d608bd7e3c7dc6f40a649a379377f6c9fed0de6dd209dfa43a8"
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
