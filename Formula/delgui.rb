class Delgui < Formula
  desc "Desktop GUI for delta diffs and click-by-click interactive merging"
  homepage "https://nicolasschuler.github.io/delgui/"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-aarch64-apple-darwin.tar.xz"
      sha256 "3d6d837cc730e424490c9164cc42eb615a254f0ac3e40a7f69cdef570c381ead"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-x86_64-apple-darwin.tar.xz"
      sha256 "8deb60ad7af7a2c91a7698c58ffb49f9da3c63e7ee1e37628da1970b1ee87e32"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.1/delgui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "68c108159ff4c3a4aa0d86297ea83569dc46985b73851a274e0079165f309b28"
  end
  license "MIT"
  depends_on "git"
  depends_on "git-delta"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "delgui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "delgui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "delgui"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
