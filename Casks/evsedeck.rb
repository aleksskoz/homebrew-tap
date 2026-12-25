cask "evsedeck" do
  version "0.6.0"
  sha256 "22ea9ff95eaafdc65b006074b82e48f0849ddb6698f72ef63371c8bbf71ee0cf"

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
