class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.4.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "6b87f3c732763ffbf4fd1ee75cb66db8970c95e350b5286e1145d09acaa6ea50"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.4.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "5e054a351bdf7d743e251629683f70b2ab5c9a74984c1868791eee2fb1c95746"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.4.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2bf863fe61c4f9c117fd899bfe4ddfc0f5b7fb872c6bbb6094542a81128c714"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.4.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8a1d57d5f61ed2ccb1767151fad00433328da465652a44ee5e35290ab14a638"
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
