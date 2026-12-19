cask "rangierplatz" do
  version "0.1.1"
  sha256 "10277de48340671e8ea307d1e5752bf78b48cc9fedf4bb872e83d8c55204d724"

  url "https://github.com/NicolasSchuler/trailer-simulator/releases/download/v#{version}/Rangierplatz-macOS-universal.dmg",
      verified: "github.com/NicolasSchuler/trailer-simulator/"
  name "Rangierplatz"
  desc "First-person trailer simulator for German Klasse BE learners"
  homepage "https://nicolasschuler.github.io/trailer-simulator/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Rangierplatz.app"

  zap trash: [
    "~/Library/Caches/io.github.nicolasschuler.rangierplatz",
    "~/Library/Preferences/io.github.nicolasschuler.rangierplatz.plist",
    "~/Library/WebKit/io.github.nicolasschuler.rangierplatz",
  ]

  caveats <<~EOS
    Rangierplatz is ad-hoc signed rather than notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, right-click the app and choose Open,
    or allow it in System Settings -> Privacy & Security.
  EOS
end
