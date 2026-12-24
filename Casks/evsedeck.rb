cask "evsedeck" do
  version "0.5.0"
  sha256 "603425f67fe487fb24c69ba0da34acacdaf38884c3696cafd2cbcb4dd5977f7e"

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
