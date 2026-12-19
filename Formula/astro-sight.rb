class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.108/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "cdebd6736e4c8bd94afdd8508aef64a9caa784522aa44f44fd2e5748707cba34"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.108/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "61b33520a4e4b59e0d955fa12e446a6ea11240cd79db77c30fbcffbbe21b1895"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.108/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c5b65b517bcf9f7a9a3c0ea2be63ea74d576782023dd8de0ad93899618e6746"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.108/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a88a76ea7eecf11a346815dd9a409c2d29090640704fa9ab452e1b24dc74ff8e"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
