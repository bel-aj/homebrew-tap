class Brainrot < Formula
  desc "Doomscroll terminal visualizers like reels"
  homepage "https://github.com/bel-aj/brainrot"
  url "https://github.com/bel-aj/brainrot/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "2b7854ff4b5a1f9cfafdb433c0393aa0de7342e030ee8270c4be8fb002086a12"
  license "MIT"

  depends_on "bash"
  depends_on "python@3.15"
  depends_on "tmux"

  def install
    inreplace "brainrot", "#!/usr/bin/env bash", "#!#{formula_opt_bin("bash")}/bash"
    inreplace "brainrot-reels", "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.15")}/python3.15"
    bin.install "brainrot", "brainrot-reels"
  end

  test do
    assert_match "brainrot #{version}", shell_output("#{bin}/brainrot --version")
    assert_match "@plumber.core", shell_output("#{bin}/brainrot --list")
    assert_match "autorogue", shell_output("#{bin}/brainrot --list")
    assert_match "usage: brainrot-reels", shell_output("#{bin}/brainrot-reels --help")
  end
end
