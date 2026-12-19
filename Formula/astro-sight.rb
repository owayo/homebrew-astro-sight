class AstroSight < Formula
  desc "AST information generator CLI for AI agents"
  homepage "https://github.com/owayo/astro-sight"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.109/astro-sight-aarch64-apple-darwin.tar.gz"
      sha256 "0898b35b77b045e513a65eb2da824f970dd02ad0c02943f78522a0933963f812"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.109/astro-sight-x86_64-apple-darwin.tar.gz"
      sha256 "43794965c284269a62d904cb0e79c23d763a5140777456253e1a1e4994c4c0e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.109/astro-sight-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34009f8092235a944a3533210553ddac21a4f3050217504d0e459cb27f418ec2"
    else
      url "https://github.com/owayo/astro-sight/releases/download/v26.12.109/astro-sight-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcc55e1fd726faefea1aa009823d1ff29c8c6076ea99a34af14c848b9ef775db"
    end
  end

  def install
    bin.install "astro-sight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astro-sight --version")
  end
end
