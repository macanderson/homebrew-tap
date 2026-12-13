# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.535 / @SHA_*@ placeholders below with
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
  version "0.9.535"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.535/stella-0.9.535-aarch64-apple-darwin.tar.gz"
      sha256 "39061c8f1ec8a1abe23d9835627bd4273edd4d7ea13d869188db62a87856ec0b"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.535/stella-0.9.535-x86_64-apple-darwin.tar.gz"
      sha256 "a863d62597050942985c68db5034f1001788fc3337dcbb83d6dc24ad7bab549e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.535/stella-0.9.535-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58cb03a486820a75a02acac3d893b08b6e19a46b7f0e5c9342f4a630d6b40bd5"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.535/stella-0.9.535-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "056e504727a3ecd9ab11a8b9ae935fbd22d1f65d46fbcd31212fa2a8d5257962"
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
