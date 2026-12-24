class Rezzer < Formula
  desc "Turns files into knowledge for AI agents"
  homepage "https://github.com/jordiboehme/rezzer"
  license "MPL-2.0"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-arm64.tar.gz"
      sha256 "ef46fd29438a792518fc93d284ae7427e4f43733ec9e48d4e26391c2024aa55b"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-intel.tar.gz"
      sha256 "226510345676c9af1c2429c9422633c1b6c34f3911b035d61ae14a126bde03e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-arm64.tar.gz"
      sha256 "db761404fe25800ea915349f524481437dd49600fa44bf76ee7bf43edf352032"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-amd64.tar.gz"
      sha256 "6880b3d157cc8455cf3581b705c91c1cf4bf7e0850469da259444a248f04e1ba"
    end
  end

  def install
    bin.install "rezzer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rezzer --version")
  end
end
