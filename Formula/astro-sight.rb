class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.101/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "41c325210698c1cf41d793c71f4aeea1d1ceb81f0bd798eb5edc1b3f424cf7b1"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.101/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "91f92487940e657272378fdfe562e462a0ded3ac127ed04eac7587a6f30eb7ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.101/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f94c513f5af00caea6614980c60225c1946d45609aebf75e65e585ce51e13b02"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.101/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e2c88e4cebda61096a13065dc561582d5c2515f1bc2176db54f8254f2976ed1"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
