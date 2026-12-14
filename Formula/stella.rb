# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.538 / @SHA_*@ placeholders below with
# the real version and per-target SHA-256 sums of the prebuilt tarballs, then
# commits the result to the tap repo (macanderson/homebrew-tap) as
# Formula/stella.rb. See .github/workflows/release.yml (the `homebrew` job).
#
# Unlike packaging/homebrew/stella.rb (which builds from source with cargo),
# this installs the prebuilt binary directly — no Rust toolchain required.
class Stella < Formula
  desc "Fast, BYOK, model-agnostic terminal coding agent"
  homepage "https://github.com/macanderson/stella"
  # Explicit version is kept intentionally: brew's URL version-scan is fragile
  # for filenames containing arch tokens (x86_64/aarch64), so we pin it.
  version "0.9.538"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.538/stella-0.9.538-aarch64-apple-darwin.tar.gz"
      sha256 "92b40c608bc4a153dbb13e6109c709815205e21d0193e9bedd9fede23b2fb582"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.538/stella-0.9.538-x86_64-apple-darwin.tar.gz"
      sha256 "4f354244c2725b297e5b9dadb51e9d0e6f901f2d4064bf110f39fb35b24f2e79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.538/stella-0.9.538-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13846d2a802a1f780e910feaa554a9cc02c9429a71085e1a61856d3164a0ac44"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.538/stella-0.9.538-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "279c79db56cee47fa855aae46f85a71a408cba4e4c76ec8258687a1a32b9450d"
    end
  end

  # Each tarball unpacks to a single stella-<version>-<target>/ directory that
  # Homebrew descends into automatically, so the binary is at the CWD root.
  def install
    bin.install "stella"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stella --version")
  end
end
