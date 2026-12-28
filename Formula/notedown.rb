class Notedown < Formula
  desc "Turn Supernote handwritten notes into Markdown"
  homepage "https://github.com/jordiboehme/notedown"
  url "https://github.com/jordiboehme/notedown/releases/download/v0.3.0/notedown-v0.3.0-macos.tar.gz"
  sha256 "6861cdeb33f4ad156efa2c2c435e4466891c3c8273fcc15e7ce5b544b1f6feed"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "notedown"
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notedown --version")
  end
end
