class Giv < Formula
  desc "Pure Rust terminal UI for visualizing and operating on Git repositories"
  homepage "https://github.com/shogoisaji/giv"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.1/giv-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "b5d87fe3df766c29adf2dc0a82957b0ae02972d0f1176e49ef8ad997ed0b645a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.1/giv-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b3e89057438b771ff74c9ed682a4aa627f9ddd3a07616172994cce10fc8d266"
    end
  end

  def install
    bin.install "giv"
  end

  test do
    assert_match "giv #{version}", shell_output("#{bin}/giv debug version")
  end
end
