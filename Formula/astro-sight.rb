class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.104/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "819759309c34d41d6cc4e3eafae31ab585872e3f2e2dd74803e7d84d5712aca7"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.104/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "78881274c8454fccf5e02a8bccc3aafb41e86726be6e88a361d35d6088e3c900"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.104/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b840fca965d98e120d6a9a3c542a01f25e23fa40552b852932bc4fc3272f22a"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.104/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ea8bb8d2029ee4280954451340955ad379410cf997db0bea6b04c95ef457e35"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
