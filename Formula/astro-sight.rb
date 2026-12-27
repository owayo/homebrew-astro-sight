class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.113/astro-sight-26.12.113-aarch64-apple-darwin.tar.gz"
    sha256 "2cffab99cac23fcf36e064b83551bffa0b5039d0e3dddeecf476b958217b2e3d"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.113/astro-sight-26.12.113-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb2f8acf427c54df4bda94031477d89591b75794597f4b6fe38e7098e5b7ac9e"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.113/astro-sight-26.12.113-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7243fa2c93ae15d3c2c4cdb217da4937b0ce1ff54f19fbe4ffd6b433ad4d6f75"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
