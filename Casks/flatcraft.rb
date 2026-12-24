cask "flatcraft" do
  version "0.4.0"
  sha256 "6d24b61a6800b783ea5dca5963313e4eddc51778a925914019b0d96b7867e575"

  url "https://github.com/jordiboehme/flatcraft/releases/download/v#{version}/FlatCraft-macos-universal.dmg"
  name "FlatCraft"
  desc "Design and cut app for cutting plotters, with an MCP server for AI agents"
  homepage "https://flatcraft.diy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "FlatCraft.app"
  binary "#{appdir}/FlatCraft.app/Contents/MacOS/flatcraft"

  uninstall quit: "io.github.jordiboehme.flatcraft"

  zap trash: [
    "~/Library/Application Support/io.github.jordiboehme.FlatCraft",
    "~/Library/Preferences/io.github.jordiboehme.flatcraft.plist",
    "~/Library/Saved Application State/io.github.jordiboehme.flatcraft.savedState",
  ]
end
