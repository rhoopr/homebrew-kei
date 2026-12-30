class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.31.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.1/kei-macos-aarch64.tar.gz"
      sha256 "b0fe2702acdfe6022689343c27186bcc7f4bed9c4a6e59000c6a12e9ae00786e"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.1/kei-macos-x86_64.tar.gz"
      sha256 "35201da066c9719d4180cfc8b484e5a7f6cf04465c767f709e6325edf93efaa9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.1/kei-linux-aarch64.tar.gz"
      sha256 "0ce07807933c0b62b810ad5e64b82d1654d21acc73a812336a0eb145c027bef9"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.1/kei-linux-x86_64.tar.gz"
      sha256 "37660b50f9e7f60a7a7cea3d7a4062559f81df64bb9ae9ac8a2cc1a7fc793f7b"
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
