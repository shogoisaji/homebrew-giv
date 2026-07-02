class Giv < Formula
  desc "Pure Rust terminal UI for visualizing and operating on Git repositories"
  homepage "https://github.com/shogoisaji/giv"
  url "https://github.com/shogoisaji/giv/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "395cef9727ad0af359934a5d2e28cb9cb36a7f4021166fac4fad4c3a4defce38"
  license "MIT"

  depends_on "rust" => :build
  depends_on "git"

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "giv #{version}", shell_output("#{bin}/giv debug version")
  end
end
