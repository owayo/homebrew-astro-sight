class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.100/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "896cd850c0abc8abba5c378dd49f3d7c2ed14c30a48ab7912860b6e6ef5e360f"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.100/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "e64b17bb789adfbbdd5397425b147d95e372a6ff7525a5780249544bd5db7ec8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.100/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ed668609ee24cfefeac93160729e6b8c8401577d5a233325527af182adcbac5"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.100/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c741f8f416c371dff74624f059d3e34e8755e8da6af55baac673462cdecced9d"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
