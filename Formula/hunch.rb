class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.1/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "c1a2f13523d9e91285804456f74c60c6c4680d1ffbfa4ae4a519733a406519c0"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.1/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "e077a1e27604828f259c4f1947aa5be4516584d7e3ccbb6373ea568ab46be328"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.1/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1401e20f6b27b03370b93d097812116486b2ea6d78a46cfbc8e871fe8286d20"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.16.1/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "706de6695ec36ee561e57dd289d40f524f647910af51818d5459647134ec1bd7"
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
