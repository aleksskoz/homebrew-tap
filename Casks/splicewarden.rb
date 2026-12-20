cask "splicewarden" do
  version "0.1.3"
  sha256 "881727250779f7938058f9e51c50e95c61205b4193e3b57a25a9e665f2d7adfe"

  url "https://github.com/splicewarden/releases/releases/download/v#{version}/SpliceWarden-#{version}-macOS-universal.zip",
      verified: "github.com/splicewarden/releases/"
  name "SpliceWarden"
  desc "Check media handoffs and verify delivery manifests"
  homepage "https://splicewarden.com/"

  depends_on macos: :sequoia

  app "SpliceWarden.app"
  binary "#{appdir}/SpliceWarden.app/Contents/MacOS/splicewarden-cli"
end
