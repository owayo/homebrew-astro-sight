class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.102/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "ddc261b43044c96bc2aeb176b75893ecb71e10395b348781876a4ce944517827"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.102/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "9f374b686cdebc733825f9aa087199bc4a1c18b9b8986220a7c3ba8cc9b9a098"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.102/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63cd6a4acbe5d145f7ab4e7b9b82b609bcf6ec87e343fd429c6a29cdc890a600"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.102/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd5e92dcf7d1c8008323026de37f3239569bc81de7963a8a39a751e6218fff80"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
