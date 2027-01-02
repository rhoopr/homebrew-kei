class Kei < Formula
  desc "Photo sync engine - compact, efficient, reliable"
  homepage "https://github.com/rhoopr/kei"
  version "0.31.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.2/kei-macos-aarch64.tar.gz"
      sha256 "ee291f5ac135f42f16ced1abd4f1937ada993c07afafd820a3f0a6c6bff11ed8"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.2/kei-macos-x86_64.tar.gz"
      sha256 "75134e11bcb2329b6c2f3c3aad5907cf1d8b841847892233ac07c3b7992175f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhoopr/kei/releases/download/v0.31.2/kei-linux-aarch64.tar.gz"
      sha256 "c318466fb72f2521d5bcb94daf310035f18bd1713011c82f228f8a0762fcdbd5"
    else
      url "https://github.com/rhoopr/kei/releases/download/v0.31.2/kei-linux-x86_64.tar.gz"
      sha256 "d6630f45cd47e4f1accd7857f3cca3c81c3c674cdc163a7d33fae1c508246fe0"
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
