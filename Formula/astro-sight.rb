class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.106/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "cdf6d74de280db4c7b88e708984ad582e981529724193138d6ac3d4e2c8cd2b9"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.106/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "802f2362bc878e21f1a1886e82d7752e3d55d15e2fa54bb82c8e641244dd9239"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.106/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9243ddc1f99f6ab06af4d9e08f87d0436f221f68d807e4e4a97039236ca8a2b1"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.106/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ec204a302274596815d38778eb612f9b50e2077f2285713ffde5b0556d17763"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
