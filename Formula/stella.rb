# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.531 / @SHA_*@ placeholders below with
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
  version "0.9.531"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.531/stella-0.9.531-aarch64-apple-darwin.tar.gz"
      sha256 "c8e9db8c6dfa1b0f715bc091a1fb079aa397b4ff554dd8dce866ce5eeafa322d"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.531/stella-0.9.531-x86_64-apple-darwin.tar.gz"
      sha256 "14e91c3063e5da334171bb01a01377d409a9aebbc1c6342033f4786b4f3211f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.531/stella-0.9.531-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74348488ecc7bb1d3fef49343ae8cbdeeaa6a5afac3c7e375e207996e5d08baf"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.531/stella-0.9.531-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7eda3b86e6804fa7cf336d7200a44db8be856b287ea3ff64ed92e56ff421112c"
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
