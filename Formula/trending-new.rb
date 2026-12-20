class TrendingNew < Formula
  desc "GitHub Trending and Best GitHub Repos in your terminal, minus repeats"
  homepage "https://github.com/NicolasSchuler/trending-new"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.3.0/trending-new-macos-arm64.tar.gz"
      sha256 "e66be56afda81b9bb2d01c25fd249b723ca04f29f69b86d7879fd343db530932"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.3.0/trending-new-macos-x86_64.tar.gz"
      sha256 "f4e0b5c9dc0ca5759eaae716f8ce71aa524aae715e5d8ba8353282d0d07bb17b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.3.0/trending-new-linux-arm64.tar.gz"
      sha256 "2a970dbf2f51c3e34998e2f54b414b03872e53a956ddfe4aaca9ec7c36cc4070"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.3.0/trending-new-linux-x86_64.tar.gz"
      sha256 "6853d6f8c806980ff83f8a18a4c2d890ebbeeb35bc74cd1e7e3772cdc7f3755b"
    end
  end

  def install
    bin.install "trending-new"
    prefix.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trending-new --version")
    ENV["XDG_DATA_HOME"] = testpath
    assert_match "No repository entries have been recorded yet.",
      shell_output("#{bin}/trending-new history")
  end
end
