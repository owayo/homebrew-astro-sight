class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.111/astro-sight-26.12.111-aarch64-apple-darwin.tar.gz"
    sha256 "dbe79f0cdd15115eb8d4f64700110d84a224fd0b5ea25ff2446b25e133a75b23"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.111/astro-sight-26.12.111-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8b7309e5d8d5b5e363bfb5b071c184972475396bd899fd7998e8b012659a163"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.111/astro-sight-26.12.111-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d9854854a3764d849415b7dae8f5523eafaa6fdbb1b538d59cf7a025f2e33db"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
