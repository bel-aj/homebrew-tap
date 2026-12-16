class Brainrot < Formula
  desc "Doomscroll terminal visualizers like reels"
  homepage "https://github.com/bel-aj/brainrot"
  url "https://github.com/bel-aj/brainrot/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "d0017a50ca8421e371a0356796b5ef50f0a584761b34ed73524f9e2448c7cc37"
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
