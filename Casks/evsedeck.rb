cask "evsedeck" do
  version "0.3.0"
  sha256 "fcf28101b1a44c40ab418ee8032e2b199e72a9a6832c77f94c2834ca2bc866f9"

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
