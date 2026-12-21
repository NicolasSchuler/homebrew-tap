class Delgui < Formula
  desc "Desktop GUI for delta diffs and click-by-click interactive merging"
  homepage "https://nicolasschuler.github.io/delgui/"
  # Linux x86_64 build; the macOS builds below override it.
  url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-x86_64-unknown-linux-gnu.tar.xz"
  sha256 "68c108159ff4c3a4aa0d86297ea83569dc46985b73851a274e0079165f309b28"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "git"
  depends_on "git-delta"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-aarch64-apple-darwin.tar.xz"
      sha256 "3d6d837cc730e424490c9164cc42eb615a254f0ac3e40a7f69cdef570c381ead"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-x86_64-apple-darwin.tar.xz"
      sha256 "8deb60ad7af7a2c91a7698c58ffb49f9da3c63e7ee1e37628da1970b1ee87e32"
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
