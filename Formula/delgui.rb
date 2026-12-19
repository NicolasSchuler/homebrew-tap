class Delgui < Formula
  desc "Desktop GUI for delta diffs and click-by-click interactive merging"
  homepage "https://nicolasschuler.github.io/delgui/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "git"
  depends_on "git-delta"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-aarch64-apple-darwin.tar.xz"
      sha256 "1cc981d423f941a28b9691a90bd49341e010912115f36de206ef5e3742cf7f90"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-x86_64-apple-darwin.tar.xz"
      sha256 "0306bb67a208747905540b0bda5444d60b47079bf74f25258bf5b8a9bc46aa05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "06889a4a4fc388edc9136b4e6b893b3465a58012e08f30d23e071a869a51c608"
    end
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
