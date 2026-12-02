cask "narrateify" do
  version "1.2.1"
  sha256 "187f3c329ee82ad895ca7c751df401a2e698451351328b50bed9174a81f3190f"

  url "https://github.com/yasarkaancan/Narrateify/releases/download/v#{version}/Narrateify-#{version}.dmg"
  name "Narrateify"
  desc "Menu bar app that narrates selected text, screen regions or the clipboard"
  homepage "https://github.com/yasarkaancan/Narrateify"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Narrateify.app"

  uninstall quit: "com.narrateify.Narrateify"

  zap trash: [
    "~/.narrateify",
    "~/Library/Application Support/Narrateify",
    "~/Library/Caches/com.narrateify.Narrateify",
    "~/Library/HTTPStorages/com.narrateify.Narrateify",
    "~/Library/Preferences/com.narrateify.Narrateify.plist",
    "~/Library/Saved Application State/com.narrateify.Narrateify.savedState",
  ]
end
