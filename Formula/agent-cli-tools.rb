class AgentCliTools < Formula
  desc "The missing CLI commands for agent harnesses"
  homepage "https://github.com/jordiboehme/agent-cli-tools"
  license "MIT"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/jordiboehme/agent-cli-tools/releases/download/v#{version}/agent-cli-tools-v#{version}-macos-arm64.tar.gz"
      sha256 "4588d03da1af90c37cc4cfd51bc5f9e69b4b7a4e317a6b82601896f7902b0e4e"
    end

    on_intel do
      url "https://github.com/jordiboehme/agent-cli-tools/releases/download/v#{version}/agent-cli-tools-v#{version}-macos-intel.tar.gz"
      sha256 "f7f3031f65f2cd3d72a996b31046bf4fef84066aa49e85165e422e2144600026"
    end
  end

  # tree and watch are homebrew-core formulae. Shipping binaries by
  # those names would collide on link and, because one conflict
  # unlinks the whole keg, would take timeout down with them.
  depends_on "tree"
  depends_on "watch"

  def install
    bin.install "timeout", "nproc", "tac"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/timeout --version")
    shell_output("#{bin}/timeout 0.1 sleep 5", 124)
    assert_match(/\A\d+\Z/, shell_output("#{bin}/nproc").strip)
    assert_equal "b\na\n", pipe_output("#{bin}/tac", "a\nb\n")
  end
end
