cask "rangierplatz" do
  version "0.2.1"
  sha256 "3aa424ffcaa8cb9b80f30b85306c7c90b1d0a6e4f1bbb77883aad75014f6dc8e"

  url "https://github.com/NicolasSchuler/trailer-simulator/releases/download/v#{version}/Rangierplatz-macOS-universal.dmg"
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
    If macOS Gatekeeper blocks the first launch, open System Settings -> Privacy & Security,
    scroll to Security and click Open Anyway.
  EOS
end
