class Taskvoice < Formula
  desc "Voice and text task capture for Taskwarrior, scoped to your Git repo"
  homepage "https://github.com/NicolasSchuler/taskwarrior-asr"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "task"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.0/taskvoice-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ade868b9e2e99ca8191616b15b1c7d76e004c5ed0fdb1efb0cdc17862754bf17"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.0/taskvoice-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1c524126a4ac919228657d4989625714d18e270ad83e637bdf0a98d7ac0b3af4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.0/taskvoice-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e71ff53f6027f0dd1ce8131cd9febfa10e7b75c96cb46ba34366ee9c5ea70f2"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.0/taskvoice-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7634c3389a0b7aac009e043849247520ead8b812be0b612daa89b63b36b53038"
    end

    depends_on "alsa-lib"
  end

  def install
    bin.install "taskvoice"
    pkgshare.install "config.example.toml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taskvoice --version")
  end
end
