class Taskvoice < Formula
  desc "Voice and text task capture for Taskwarrior, scoped to your Git repo"
  homepage "https://nicolasschuler.github.io/taskwarrior-asr/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "task"

  on_macos do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.3.0/taskvoice-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5ec24e8b7ea944e4386c516520c91e968c457ae0904e3fb3d1210d2b2409ec7e"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.3.0/taskvoice-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7914efc192f565cb6c7866cf745c45ebc9e5b6aa8120201d5d101cdb45160f42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.3.0/taskvoice-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf11b6b073e53eb65e3620d884bbe1ceb70ac78b041db040f67d8579c3318f4d"
    end

    on_intel do
      url "https://github.com/NicolasSchuler/taskwarrior-asr/releases/download/v0.3.0/taskvoice-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a6eddbe47253f076ffdb02a157b228b2b859347959673f4169144b37c2f6a4d"
    end

    depends_on "alsa-lib"
  end

  def install
    bin.install "taskvoice"
    bash_completion.install "completions/taskvoice.bash" => "taskvoice"
    zsh_completion.install "completions/_taskvoice"
    fish_completion.install "completions/taskvoice.fish"
    man1.install Dir["man/man1/*.1"]
    pkgshare.install "config.example.toml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taskvoice --version")
    assert_match "_taskvoice", shell_output("#{bin}/taskvoice completions zsh")
  end
end
