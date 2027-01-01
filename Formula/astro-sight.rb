class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v27.1.101/astro-sight-27.1.101-aarch64-apple-darwin.tar.gz"
    sha256 "6f53628675afcf5520801c6901a03e1719e5074940c7ddb4bec9212b471646de"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v27.1.101/astro-sight-27.1.101-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5057508bda58305f717e3881d8feae91b0c4cbb62ec7ba16a43271485253a971"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v27.1.101/astro-sight-27.1.101-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e64b0690548663aa3b871a40b539c719f8d92d07b764b42dcda76642ed095e45"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
