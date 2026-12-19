class TrendingNew < Formula
  desc "GitHub Trending and Best GitHub Repos in your terminal, minus repeats"
  homepage "https://github.com/NicolasSchuler/trending-new"
  version "0.2.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.2/trending-new-macos-arm64.tar.gz"
      sha256 "cec073059354cde8725549f78f2383db4d3b472127d35524b724870056872053"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.2/trending-new-macos-x86_64.tar.gz"
      sha256 "db305e32d4e6fe1d532ab0294626139934eb8591d835bddb188bb367bf9f4939"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.2/trending-new-linux-arm64.tar.gz"
      sha256 "c0915971032f9c9bea8d5614365198d33708b669b9a4067014aa4183eb59f9f8"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.2/trending-new-linux-x86_64.tar.gz"
      sha256 "40293868af10b7f34258fc7cffb5145e2308f1b01fde7b12dcee6cfa30d32e0c"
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
