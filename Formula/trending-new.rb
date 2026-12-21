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
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.4.0/trending-new-macos-arm64.tar.gz"
      sha256 "66965f274895f481cceb6f1a87d401a36ed97a1c962eac2d0260adf1b79f5b05"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.4.0/trending-new-macos-x86_64.tar.gz"
      sha256 "f08b70cf6b7f80a7bbddd5317c518ce5063b62423638d1c20ce08fd30e66b6da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.4.0/trending-new-linux-arm64.tar.gz"
      sha256 "789a1fcbe63a4f3f37fec2e95b2b95c893b18beb1382f351615c0c217f54ba55"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.4.0/trending-new-linux-x86_64.tar.gz"
      sha256 "9fc400aa4f599cb6b2a30a026c4ec516448410adba6d4464d0ca9e3426c7a24b"
    end
  end

  def install
    bin.install "trending-new"
    prefix.install "THIRD_PARTY_NOTICES.md"
    generate_completions_from_executable(bin/"trending-new", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trending-new --version")
    ENV["XDG_DATA_HOME"] = testpath
    assert_match "No repository entries have been recorded yet.",
      shell_output("#{bin}/trending-new history")
  end
end
