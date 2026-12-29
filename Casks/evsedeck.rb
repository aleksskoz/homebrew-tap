cask "evsedeck" do
  version "0.9.0"
  sha256 "13caffcdd5c9e13794ec20b7a9b9a8f9dfaa80f5a257704b9398531e3d18f55f"

  url "https://evsedeck.com/EVSEDeck-#{version}-macOS.zip"
  name "EVSEDeck"
  desc "OCPP charging session diagnostics and virtual charging lab"
  homepage "https://evsedeck.com/"

  livecheck do
    url "https://evsedeck.com/download"
    regex(/EVSEDeck-(\d+\.\d+\.\d+)-macOS\.zip/i)
  end

  depends_on macos: :sequoia

  app "EVSEDeck.app"
end
