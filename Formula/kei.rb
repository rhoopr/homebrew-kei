class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.30.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.1/kei-macos-aarch64.tar.gz"
      sha256 "40eefff56e3722e06643fd607457941b5b26f478c9339c49b6467db270e95bac"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.1/kei-macos-x86_64.tar.gz"
      sha256 "615abc5a7de0020b01027bd283314ff3debfc1a5afa1f63a352845840f8730e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.1/kei-linux-aarch64.tar.gz"
      sha256 "f8c054e648ba61cb60ef0baa50d12adcffde870ed0d8e6dd64edf8b2dcc7cda4"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.1/kei-linux-x86_64.tar.gz"
      sha256 "3f543ce20ea84425fa9b127c3c230893f55af9db0d3610e48d45c61ae6b4a81c"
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
