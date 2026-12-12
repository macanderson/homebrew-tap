# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.534 / @SHA_*@ placeholders below with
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
  version "0.9.534"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.534/stella-0.9.534-aarch64-apple-darwin.tar.gz"
      sha256 "d262e5faf9de8d985d6fed8628da9868253d862b8842467a98e4e3ee9053269a"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.534/stella-0.9.534-x86_64-apple-darwin.tar.gz"
      sha256 "e602a05c8d79a9fff07329cd7b3fc3810b82154283895111e386cff8f0809626"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.534/stella-0.9.534-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8ef68a53264d9fda9c03b465cbd5c2b17c0dea069c1fb2bae19ae13c8717523"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.534/stella-0.9.534-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1001a7c8880f723fcf1d4afcff1501f295e32300075631ffbb6da818c4aae366"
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
