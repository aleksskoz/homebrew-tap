cask "ecudeck" do
  version "0.1.5"
  sha256 "f96624fca9777ed99ae72e420acadb2a0ea292f0f0a4adc92a2b572963d69b3f"

  url "https://github.com/ecudeck/releases/releases/download/v#{version}/ECUDeck-#{version}.dmg",
      verified: "github.com/ecudeck/releases/"
  name "ECUDeck"
  desc "CAN bus analyzer and UDS/DoIP tester with a built-in MCP server"
  homepage "https://ecudeck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ECUDeck.app"
  binary "#{appdir}/ECUDeck.app/Contents/MacOS/ecudeck-mcp"

  zap trash: [
    "~/Library/Application Support/ECUDeck",
    "~/Library/Caches/com.akstudio.ecudeck",
    "~/Library/HTTPStorages/com.akstudio.ecudeck",
    "~/Library/Preferences/com.akstudio.ecudeck.plist",
    "~/Library/Saved Application State/com.akstudio.ecudeck.savedState",
    "~/Library/WebKit/com.akstudio.ecudeck",
  ]
end
