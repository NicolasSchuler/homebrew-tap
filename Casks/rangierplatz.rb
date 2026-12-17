cask "rangierplatz" do
  version "0.1.0"
  sha256 "3b7d26f68b48792d18c57de5620435978a36e2edf770153e51d946659f53e7cb"

  url "https://github.com/NicolasSchuler/trailer-simulator/releases/download/v#{version}/Rangierplatz-macOS-universal.dmg",
      verified: "github.com/NicolasSchuler/trailer-simulator/"
  name "Rangierplatz"
  desc "First-person trailer simulator for German Klasse BE learners"
  homepage "https://nicolasschuler.github.io/trailer-simulator/"

  depends_on macos: ">= :monterey"

  app "Rangierplatz.app"

  zap trash: [
    "~/Library/WebKit/io.github.nicolasschuler.rangierplatz",
    "~/Library/Caches/io.github.nicolasschuler.rangierplatz",
    "~/Library/Preferences/io.github.nicolasschuler.rangierplatz.plist",
  ]

  caveats <<~EOS
    Rangierplatz is ad-hoc signed rather than notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, right-click the app and choose Open,
    or allow it in System Settings -> Privacy & Security.
  EOS
end
