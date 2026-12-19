class Taskvoice < Formula
  desc "Voice and text task capture for Taskwarrior, scoped to your Git repo"
  homepage "https://github.com/NicolasSchuler/taskwarrior-asr"
  version "0.1.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "task"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.1/taskvoice-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "04838313cc03ac0395f61ec841e414491774ed8aba50fd15ffdbe6efe96af050"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.1/taskvoice-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "305e5aee500f8fcbefd8c1e799bd4118d394a3ca3b92d34613b4d09f0aa7cf25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.1/taskvoice-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdf227383bc8779dfd7ce99a900e91685d7341019977e6b5d2c13459021ce0cf"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.1.1/taskvoice-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfe45182c18e1c166711051671b2221030ae15a6798feffc1dc75fefac8a6d31"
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
