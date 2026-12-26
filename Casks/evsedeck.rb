cask "evsedeck" do
  version "0.7.0"
  sha256 "60e9b67380aaeed40da7ae0fe6a7f6bcd71e1e643f55b0137e419ee9a36858ae"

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
