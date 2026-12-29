cask "kwhdeck" do
  version "0.1.0"
  sha256 "163ed8015abcc5ddfc9acf8df502232c296545afefab34ec764b8c1172ed77d1"

  url "https://github.com/kwhdeck/releases/releases/download/v#{version}/kWhDeck-#{version}.dmg",
      verified: "github.com/kwhdeck/releases/"
  name "kWhDeck"
  desc "Electricity meter diagnostics and AMI interval comparison (Free preview)"
  homepage "https://kwhdeck.com/"

  livecheck do
    url "https://kwhdeck.com/"
    regex(/kWhDeck-(\d+\.\d+\.\d+)\.dmg/i)
  end

  depends_on macos: :sequoia

  app "kWhDeck.app"

  zap trash: [
    "~/Library/Caches/com.kwhdeck.desktop",
    "~/Library/Preferences/com.kwhdeck.desktop.plist",
    "~/Library/Saved Application State/com.kwhdeck.desktop.savedState",
    "~/Library/WebKit/com.kwhdeck.desktop",
  ]
end
