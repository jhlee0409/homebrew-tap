cask "omnilogue" do
  version "2.2.4"
  sha256 "5d500d5e4e130d4cf9fa5571fc1900eb8836b72fcc00767065912e77684be492"

  url "https://github.com/jhlee0409/omnilogue/releases/download/v#{version}/Claude.Code.History.Viewer_#{version}_universal.dmg"

  name "Omnilogue"
  desc "Browse and analyze AI coding assistant history offline"
  homepage "https://github.com/jhlee0409/omnilogue"

  auto_updates true

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Claude Code History Viewer.app"

  zap trash: [
    "~/Library/Application Support/com.claude.history-viewer",
    "~/Library/Caches/com.claude.history-viewer",
    "~/Library/Preferences/com.claude.history-viewer.plist",
    "~/Library/Saved Application State/com.claude.history-viewer.savedState",
  ]
end