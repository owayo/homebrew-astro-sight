class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v27.1.100/astro-sight-27.1.100-aarch64-apple-darwin.tar.gz"
    sha256 "a3cb32d9b82306b2f04e6c447d214dc8b84a4a9cdddcc61b911a8797f8096f7f"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v27.1.100/astro-sight-27.1.100-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edfb58737d0bc15bb4366968093eedfba6ceea807c4a9c935483d7088fe259d2"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v27.1.100/astro-sight-27.1.100-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9658b274568acbe3170d7c6a9be05445ed3073025b810bfe1b7b0b2ee343020e"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
