cask "flatcraft" do
  version "0.3.0"
  sha256 "00b606da5b19b9cc6bd594ebccb0382336bfcd77e20ce9262bed1d201dc0adb3"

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
