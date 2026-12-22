class Delgui < Formula
  desc "Desktop GUI for delta diffs and click-by-click interactive merging"
  homepage "https://nicolasschuler.github.io/delgui/"
  # Linux x86_64 build; the macOS builds below override it.
  url "https://github.com/NicolasSchuler/delgui/releases/download/v0.4.0/delgui-x86_64-unknown-linux-gnu.tar.xz"
  sha256 "2df48b3721b12b5f5e8224d4567d172fc7c5bece8f6649f2765bb88f63741f64"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "git"
  depends_on "git-delta"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.4.0/delgui-aarch64-apple-darwin.tar.xz"
      sha256 "fd9b53b0ed548fa55859e4a84f915bfdde8727c82dc676b5628863d55e16c598"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.4.0/delgui-x86_64-apple-darwin.tar.xz"
      sha256 "e68131c2ad1393b1420568b9be015881a0b6f453ebdc7d19e2f46735190345f4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "delgui"

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/delgui --version")
  end
end
