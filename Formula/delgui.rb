class Delgui < Formula
  desc "A GUI for delta: paste two versions, see the real delta diff, merge them a click at a time"
  homepage "https://nicolasschuler.github.io/delgui/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-aarch64-apple-darwin.tar.xz"
      sha256 "1cc981d423f941a28b9691a90bd49341e010912115f36de206ef5e3742cf7f90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-x86_64-apple-darwin.tar.xz"
      sha256 "0306bb67a208747905540b0bda5444d60b47079bf74f25258bf5b8a9bc46aa05"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NicolasSchuler/delgui/releases/download/v0.3.0/delgui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "06889a4a4fc388edc9136b4e6b893b3465a58012e08f30d23e071a869a51c608"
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
