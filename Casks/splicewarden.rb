cask "splicewarden" do
  version "0.1.1"
  sha256 "1df0998247a48e63abab1bd4c9a0bfbe76dc94dd6939bd97c0f01ec13d19f42d"

  url "https://github.com/splicewarden/releases/releases/download/v#{version}/SpliceWarden-#{version}-macOS-universal.zip",
      verified: "github.com/splicewarden/releases/"
  name "SpliceWarden"
  desc "Check media handoffs and verify delivery manifests"
  homepage "https://splicewarden.com/"

  depends_on macos: :sequoia

  app "SpliceWarden.app"
  binary "#{appdir}/SpliceWarden.app/Contents/MacOS/splicewarden-cli"
end
