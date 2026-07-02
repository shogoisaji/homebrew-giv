class Giv < Formula
  desc "Pure Rust terminal UI for visualizing and operating on Git repositories"
  homepage "https://github.com/shogoisaji/giv"
  license "MIT"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.0/giv-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "441e2ed520455ea3b36ca0dbdb531c6be45cf18aa5652a1960b6610564c939e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.0/giv-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed25f696e67533a264f41dcd76c3b8289b3c8560553c20f37e81491a535f7b51"
    end
  end

  def install
    bin.install "giv"
  end

  test do
    assert_match "giv #{version}", shell_output("#{bin}/giv debug version")
  end
end
