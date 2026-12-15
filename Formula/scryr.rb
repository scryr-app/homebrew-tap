class Scryr < Formula
  desc "Architecture maps and manifest CLI"
  homepage "https://github.com/scryr-app/scryr-dev"
  version "0.8.0"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.0/scryr-darwin-aarch64.tar.gz"
      sha256 "7263b1173bfd4ffc62cafd88affe210e8fd8e7c50f9490c6d47bd32da1c6c55e"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.0/scryr-darwin-x86_64.tar.gz"
      sha256 "3e810f631c6956aa22f1152ee2a4c21c9f6971c409d98bb1e3ea7ea8b386302d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.0/scryr-linux-aarch64.tar.gz"
      sha256 "978b55f5194d2a7e7788d1a6db888388ee92f861f6ffdc863a83b95b87fc8ce8"
    end
    on_intel do
      url "https://github.com/scryr-app/scryr-dev/releases/download/v0.8.0/scryr-linux-x86_64.tar.gz"
      sha256 "bf99b826e3bd8fb5c52c27f7c9304a8e823247acf20b28676e194bef3ca9be65"
    end
  end
  def install
    bin.install "scryr"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/scryr --version")
  end
end
