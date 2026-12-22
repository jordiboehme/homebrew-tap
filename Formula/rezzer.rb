class Rezzer < Formula
  desc "Turns files into knowledge for AI agents"
  homepage "https://github.com/jordiboehme/rezzer"
  license "MPL-2.0"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-arm64.tar.gz"
      sha256 "1e3642cc3c62c422532cfb81fa5f80076c4419a259685f2b161be2f6dfb0449e"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-intel.tar.gz"
      sha256 "115dad955d33523227a9ad98afe821405866a7233dd5962ec59aba190a82db4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-arm64.tar.gz"
      sha256 "a15d3750e669672d6621e5af45e4882fb515bfd95e651e4ed49c134d9308954f"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-amd64.tar.gz"
      sha256 "312bef0968c81ab5b5b12296254c27f7b1e755a8ee4f6a8d56e51b7cb6fd22fc"
    end
  end

  def install
    bin.install "rezzer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rezzer --version")
  end
end
