cask "ecudeck" do
  version "0.1.0"
  sha256 "f5ad33f3d0e763639f812fd2f4c4e18b26da97add5f4dabbcc798339e8193de4"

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
