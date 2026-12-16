class Brainrot < Formula
  desc "Doomscroll terminal visualizers like reels"
  homepage "https://github.com/bel-aj/brainrot"
  url "https://github.com/bel-aj/brainrot/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c3f80b8828961ed0ad19afbe4fce59d9b4f444ba1589e27bf82e29350c289c5d"
  license "MIT"

  depends_on "asciiquarium"
  depends_on "bash"
  depends_on "cbonsai"
  depends_on "cmatrix"
  depends_on "cowsay"
  depends_on "fortune"
  depends_on "nyancat"
  depends_on "pipes-sh"
  depends_on "sl"
  depends_on "tmux"
  depends_on "tty-clock"

  def install
    inreplace "brainrot", "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash"
    bin.install "brainrot"
  end

  test do
    assert_match "brainrot #{version}", shell_output("#{bin}/brainrot --version")
    assert_match "@matrix.daily", shell_output("#{bin}/brainrot --list")
  end
end
