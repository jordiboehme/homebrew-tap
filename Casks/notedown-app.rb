cask "notedown-app" do
  version "0.2.2"
  sha256 "f0c2e16e6bf87bf79f661f49753ef9d3c2b9869c32efeb98dd9c88a2cbc99335"

  url "https://github.com/jordiboehme/notedown/releases/download/v#{version}/notedown-app-v#{version}-macos.dmg"
  name "Notedown"
  desc "Menu bar app that turns Supernote handwritten notes into Markdown"
  homepage "https://github.com/jordiboehme/notedown"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Notedown.app"

  uninstall launchctl: "Notedown",
            quit:      "io.github.jordiboehme.notedown"

  zap trash: [
    "~/Library/Application Support/io.github.jordiboehme.notedown",
    "~/Library/Caches/io.github.jordiboehme.notedown",
    "~/Library/HTTPStorages/io.github.jordiboehme.notedown",
    "~/Library/LaunchAgents/Notedown.plist",
    "~/Library/Preferences/io.github.jordiboehme.notedown.plist",
    "~/Library/Saved Application State/io.github.jordiboehme.notedown.savedState",
    "~/Library/WebKit/io.github.jordiboehme.notedown",
  ]
end
