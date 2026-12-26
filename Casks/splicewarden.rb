cask "splicewarden" do
  version "0.1.4"
  sha256 "9fa097c907022b0e63a0fcd14d4dd156d884729f2495f1e5757d947b88e0e293"

  url "https://github.com/splicewarden/releases/releases/download/v#{version}/SpliceWarden-#{version}-macOS-universal.zip",
      verified: "github.com/splicewarden/releases/"
  name "SpliceWarden"
  desc "Check media handoffs and verify delivery manifests"
  homepage "https://splicewarden.com/"

  depends_on macos: :sequoia

  app "SpliceWarden.app"
  binary "#{appdir}/SpliceWarden.app/Contents/MacOS/splicewarden-cli"
end
