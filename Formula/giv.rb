class Giv < Formula
  desc "Pure Rust terminal UI for visualizing and operating on Git repositories"
  homepage "https://github.com/shogoisaji/giv"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.2/giv-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "f0937df51d881e54796774f8ef8e240982121a32fd34db2a7bc61798480a6bb6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/giv/releases/download/v0.1.2/giv-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7317366e899d3a642def38f5fec7b4eecb0cc555d3f5e02096e26bd8c9932f17"
    end
  end

  def install
    bin.install "giv"
  end

  test do
    assert_match "giv #{version}", shell_output("#{bin}/giv debug version")
  end
end
