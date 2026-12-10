# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.530 / @SHA_*@ placeholders below with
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
  version "0.9.530"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.530/stella-0.9.530-aarch64-apple-darwin.tar.gz"
      sha256 "589662c88e2c82874fba52068af270836057b55fb75d3e88d7fb0dec45e90b78"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.530/stella-0.9.530-x86_64-apple-darwin.tar.gz"
      sha256 "7e5af37f61f08c25f1f7734917491b58707a32bf52ab87a258086e0640c118b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.530/stella-0.9.530-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de77ab4f9fbf9854580ab3f4ae8051b3f3dc9d68b466b79c334727f98ef26f62"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.530/stella-0.9.530-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df0e78edb96f5e84dc1d529adacc74b787fff7fc2da12d64b302fc23daf545f6"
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
