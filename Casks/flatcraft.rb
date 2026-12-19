cask "flatcraft" do
  version "0.3.1"
  sha256 "ed2d8625b8d526962d4d5437eab7a8023dadc7ae05b58395dc03ea6177100026"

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
