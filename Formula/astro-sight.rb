class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.105/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "23ddd54aff1b93e48a324a092dda1fd6c8b04201fa2b25c5b6693685b65d7d38"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.105/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "077320a5c30fafea101c6d72ceb461afc1229004d6161f9b166c69613c999f3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.105/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "707cd6fecb3914ce8acb49ee6acc7e28bc4aced6defa60b9972a0d378a95e1c1"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.105/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2906914452b0420a634f6414ca578faec5e5b4140ae254583f422d57c62360a5"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
