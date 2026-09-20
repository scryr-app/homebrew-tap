class Scryr < Formula
  desc "Architecture maps and manifest CLI"
  homepage "https://github.com/scryr-app/scryr-dev"
  version "0.7.1"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.7.1/scryr-darwin-aarch64.tar.gz"
      sha256 "3a4adb2e0fad833facd262a997ef7fb18c78c7b12353a7e27fc9b703c58e3d9a"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.7.1/scryr-darwin-x86_64.tar.gz"
      sha256 "d8ee6b4efd436fb94dec03bc51641ceb3dced9343be53826fd4550dbd66339bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.7.1/scryr-linux-aarch64.tar.gz"
      sha256 "6d207437b93eb1690d2c5694c902d5177f1b08354ded9bda910a2ac8fffe9267"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.7.1/scryr-linux-x86_64.tar.gz"
      sha256 "00cb634c43b5e22d46d9f9069a4d3c4197a194a1b69739ad320fa06b059c7820"
    end
  end
  def install
    bin.install "scryr"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/scryr --version")
  end
end
