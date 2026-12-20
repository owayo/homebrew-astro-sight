class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/astro-sight/releases/download/v26.12.110/astro-sight-26.12.110-aarch64-apple-darwin.tar.gz"
    sha256 "98aeb9e7863c05b9bfd8bdc3756c32c5098d2f7982932b5fe75840a245a05c33"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.110/astro-sight-26.12.110-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "168f6ddbda85b968e6193d2c63d01e635b7ebc8b19a0162371891318971c8925"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.110/astro-sight-26.12.110-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "057924c5ec80839a62d6c6ec1e5d91d92bba8e7f40e07fd937531c2096afeb50"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
