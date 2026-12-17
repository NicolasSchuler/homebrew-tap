class TrendingNew < Formula
  desc "GitHub Trending and Best GitHub Repos in your terminal, minus repeats"
  homepage "https://github.com/NicolasSchuler/trending-new"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.0/trending-new-macos-arm64.tar.gz"
      sha256 "599ce026368fecc2d7e618f7c8c23ea3ce06795bbff648573d403311b9691142"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.0/trending-new-macos-x86_64.tar.gz"
      sha256 "b602a32636be960b52e8f8aa9f363c8694f8d879e017b63f6496730d90f47838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.0/trending-new-linux-arm64.tar.gz"
      sha256 "696ab56c556bcfd6b8fa988e1dde98a552b3092b717a305296121d9c25b9011e"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/trending-new/releases/download/v0.2.0/trending-new-linux-x86_64.tar.gz"
      sha256 "7d1108fbe973d1897245a40911935ffcd9c3e3d72200f6651e2490ee0e4dc4ca"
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
