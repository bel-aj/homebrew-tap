class Brainrot < Formula
  desc "Doomscroll terminal visualizers like reels"
  homepage "https://github.com/bel-aj/brainrot"
  url "https://github.com/bel-aj/brainrot/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "bae39cfe4bb3c8a8f0a7c248643c0fe51d4cf0b896f2b7718ec485741a0d8225"
  license "MIT"

  depends_on "asciiquarium"
  depends_on "bash"
  depends_on "cbonsai"
  depends_on "cmatrix"
  depends_on "cowsay"
  depends_on "fortune"
  depends_on "nyancat"
  depends_on "pipes-sh"
  depends_on "python@3.15"
  depends_on "sl"
  depends_on "tmux"
  depends_on "tty-clock"

  def install
    inreplace "brainrot", "#!/usr/bin/env bash", "#!#{formula_opt_bin("bash")}/bash"
    inreplace "brainrot-reels", "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.15")}/python3.15"
    bin.install "brainrot", "brainrot-reels"
  end

  test do
    assert_match "brainrot #{version}", shell_output("#{bin}/brainrot --version")
    assert_match "@matrix.daily", shell_output("#{bin}/brainrot --list")
    assert_match "autorogue", shell_output("#{bin}/brainrot --list")
    assert_match "usage: brainrot-reels", shell_output("#{bin}/brainrot-reels --help")
  end
end
