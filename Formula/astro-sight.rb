class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.112/astro-sight-26.12.112-aarch64-apple-darwin.tar.gz"
    sha256 "79950622fd16d52f5e1201c9615898a2aacb3778f4d99be4b09b55edcc972246"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.112/astro-sight-26.12.112-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1db3645b3dd5e06d9c221b8914b140fb118447d372c19221b0d150cf66ffffd7"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.112/astro-sight-26.12.112-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f7c011b7e6c3700e4dd57d2a933d77522cd6b0c2f39a60e9d5d2b56e3ea129f"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
