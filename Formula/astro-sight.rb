class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.11.112/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "a523a6f350fd8ad91a6c65b5fafec865919e95a67e946340bce1999f57b3cd64"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.11.112/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "84b61709e4f9c85f669c112384e5a64c0b54a29caa2f17e80643d9a6f81b8713"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.11.112/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0cbef80b479d02ff5ed27fe52a59bad941fd81e5c4c1529eb8107747aafdab9c"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.11.112/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d2f06c306316139443aa2c5a40810a5bc4d51a60306e8d72a819b13b53d00aa"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
