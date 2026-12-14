class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.30.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.2/kei-macos-aarch64.tar.gz"
      sha256 "7e9a88ca97f9845dcda991866e68af74d2b669f267024dba70817701d8b707f0"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.2/kei-macos-x86_64.tar.gz"
      sha256 "dc1415e9e7a518774199e5110fc6d8ad70b39736f1f974750a82e6f1f7247426"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.30.2/kei-linux-aarch64.tar.gz"
      sha256 "f9be1d0af1b9ea39ff753890602a0f102f31bca733fc50c128682b1394bdb9b5"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.30.2/kei-linux-x86_64.tar.gz"
      sha256 "d50670cdafa05282b0c2ae6345d59806e3777b9974daee8e3f1c62f07035d920"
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
