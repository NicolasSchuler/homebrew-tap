class TrendingNew < Formula
  desc "GitHub Trending and Best GitHub Repos in your terminal, minus repeats"
  homepage "https://github.com/NicolasSchuler/trending-new"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.1/trending-new-macos-arm64.tar.gz"
      sha256 "4118655ea2f3d44ca7373c8f4357a0c8f524de8f53a9d4a6ded228f136952a39"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.1/trending-new-macos-x86_64.tar.gz"
      sha256 "d1df8c5227f61f249b0c5366a0a4972bfa8eff0a9301113f0a79d958e5ef97de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.1/trending-new-linux-arm64.tar.gz"
      sha256 "34b50043f37cfe8ad7fd28302b3a81e0126f4ed3d91e244c09c4dae2deee8c15"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.1/trending-new-linux-x86_64.tar.gz"
      sha256 "a4d1b18b3d995fefd509cc3c8014e9c2571180012388fed3a479ddd4fa270619"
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
