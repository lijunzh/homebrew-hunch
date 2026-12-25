class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.14.0/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "5c3b00cdbf3ac84ab4f4e8e1d1ffe322c80ad0cf7ffb34902afa9dea57fd45ae"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.14.0/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "802bd970afa5ef761f8d265b209f937e1293f0bd8d7ac844eee7f7092d6640aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.14.0/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a04f1a79e09682396515557608eb266912481590f87f902829eaae74d55ed5d9"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.14.0/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "461ba6f4618b8a613283042a98aff096d91779c42fec993d01ec4ef40cf3ea7e"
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
