class Hunch < Formula
  desc "Fast, offline media filename parser — extract metadata from messy filenames"
  homepage "https://github.com/lijunzh/hunch"
  version "2.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.3/hunch-aarch64-apple-darwin.tar.gz"
      sha256 "428c7d2fb7b141bcc98101d9c6f0cb45935759904ef8b8f54dbd9d478d891044"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.3/hunch-x86_64-apple-darwin.tar.gz"
      sha256 "014acb49f1ccf7a0a6c15049067ab963f56e5f7c96039cec365a28f673b337d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.3/hunch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "285c98d9df9c5217480774155325a20979bd15b9ef7503a7e53ce659e12ad128"
    else
      url "https://github.com/lijunzh/hunch/releases/download/v2.8.3/hunch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3ef46d9fb3690b582fc346dfa43af8839f5508199d02064b976f0c9c3537053"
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
