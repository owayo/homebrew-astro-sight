class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.114/astro-sight-26.12.114-aarch64-apple-darwin.tar.gz"
    sha256 "065a61ac38b8f1ab01748b2bae363ba4fc88671854dc1a2b2a8f2bb742e6d00c"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.114/astro-sight-26.12.114-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35c2eea8ae50c6786b16dd0a69635e255d5fef3f21c803f5de853f3f78f95b1f"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.114/astro-sight-26.12.114-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e4dbb3aa8dcc29579f98829b2a51cfc4362ebdb88eec6167e83f9a78f9a09ad"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
