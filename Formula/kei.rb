class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.31.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.0/kei-macos-aarch64.tar.gz"
      sha256 "a7300dde10bca7745a0d9ae4e6e3235842e2bc52e06495ddf8d3575463fa317a"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.0/kei-macos-x86_64.tar.gz"
      sha256 "2d2c45c2fcf62ab0707ef9fcdf16e468a4e944c302cfa3168152ffff66fd3391"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.0/kei-linux-aarch64.tar.gz"
      sha256 "6d03c85ccb38b292337f99c18ec73558dcfdb24001dceb02312af68353ceb2a5"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.0/kei-linux-x86_64.tar.gz"
      sha256 "683b073dbe29d5ebdab4782ff10b491476b7d70d21205d9ba75e70399e0dda2c"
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
