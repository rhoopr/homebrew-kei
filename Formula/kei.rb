class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.30.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.0/kei-macos-aarch64.tar.gz"
      sha256 "d0dcdc7d3bea8fb3cbfb799fedb0bb18eb1f76ae9e6836e2280037d2c3501efa"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.0/kei-macos-x86_64.tar.gz"
      sha256 "c5a21d958f081f400b8b566be4d2482f054840c8ae9005211210ccbdeadd8b4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.0/kei-linux-aarch64.tar.gz"
      sha256 "36dab9bf1adc593872ea48406b5cbffdeda8bf372d9ee9910e3d1cade3d74bb4"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.0/kei-linux-x86_64.tar.gz"
      sha256 "8c80fbb75044b19f1503c732c342431728a9b95183b7dc386503f8d9701a0f07"
    end
  end

  def install
    bin.install "kei"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kei --version")
    assert_match "kei", shell_output("#{bin}/kei --help")
  end
end
