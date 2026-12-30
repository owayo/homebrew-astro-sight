class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.115/astro-sight-26.12.115-aarch64-apple-darwin.tar.gz"
    sha256 "1d225967394d650373d29b8403e855c1b46595b78858eca1002f827959596d1a"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.115/astro-sight-26.12.115-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e04ed7d47b5d8593e8123f5b94f2a3a3a6e6ffb9de4ab3cdad611f1daf0b908"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.115/astro-sight-26.12.115-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea9f5bc9aca46b40450299a608015681039973171f0d245d8b0bb1493af3450e"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
