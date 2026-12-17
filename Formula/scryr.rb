class Scryr < Formula
  desc "Architecture maps and manifest CLI"
  homepage "https://github.com/scryr-app/scryr-dev"
  version "0.8.1"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.1/homebrew-scryr-darwin-aarch64.tar.gz"
      sha256 "189d221e4918c8fbf069a907d8d5e6a4ce35aa7c6c34e36645d5620a1ace9ba5"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.1/homebrew-scryr-darwin-x86_64.tar.gz"
      sha256 "40e3057b5009d4e0fd7b26d1120243e475ae3a6537a394bd1aedb850ec86bc71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.1/homebrew-scryr-linux-aarch64.tar.gz"
      sha256 "3bdc7720ee7a0be110334024921e948dc441bfb0d8c22377e0512d91639e17bb"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.1/homebrew-scryr-linux-x86_64.tar.gz"
      sha256 "e1999c0efcdb3c23a91bb34843ebc1e2225cd22bc64bc7a534351d4178cca5bf"
    end
  end
  def install
    bin.install "scryr"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/scryr --version")
  end
end
