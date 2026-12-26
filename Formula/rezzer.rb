class Rezzer < Formula
  desc "Turns files into knowledge for AI agents"
  homepage "https://github.com/jordiboehme/rezzer"
  license "MPL-2.0"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-arm64.tar.gz"
      sha256 "94b599026a326c7c9637a3d8ca375269ee37a5b1fb2628dba8aaa4f2ed3148ab"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-macos-intel.tar.gz"
      sha256 "e18ff808b079c6476a7941a4dbe2c816ebe1eb622b4f221615f29b2c4e785755"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-arm64.tar.gz"
      sha256 "e7dd632a59c528acc86ccc8785bee18afd00229678c6b2da5a708d82d89b5e89"
    end

    on_intel do
      url "https://github.com/jordiboehme/rezzer/releases/download/v#{version}/rezzer-v#{version}-linux-amd64.tar.gz"
      sha256 "9bfcc3ab89afdce0c84f40fa2e54ae0b02001278d450a127fb4c7944ecaff741"
    end
  end

  def install
    bin.install "rezzer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rezzer --version")
  end
end
