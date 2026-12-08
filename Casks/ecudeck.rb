cask "ecudeck" do
  version "0.1.1"
  sha256 "bf896ff77c4645c90400706529e4b1cf4088bc12d5f7696a3766b494279c234f"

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
