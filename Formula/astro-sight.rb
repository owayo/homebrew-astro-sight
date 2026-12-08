class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.103/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "cf673be69dd5d0fe86eab3274800f7f3fad927c93b35882ac48edfde653222fc"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.103/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "024cb810b170b0f8339200619c95db66c3a86996db867b051ef2612754f3642b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.103/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "891f6580524cb64ec48abadf5ebdff7b038e9470f6cf4101a4a38c091f29adc6"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.103/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29fac41d8d0453675b3efb06db8c0de6a4d1f2ba392405db2a2f5020dd89ee21"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
