class Notedown < Formula
  desc "Turn Supernote handwritten notes into Markdown"
  homepage "https://github.com/jordiboehme/notedown"
  url "https://github.com/jordiboehme/notedown/releases/download/v0.2.2/notedown-v0.2.2-macos.tar.gz"
  sha256 "c9e11578ad1823c8586f9834d7909b7cb4725c7f4f2587e9a312dc06d9bf6d0e"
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
