# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.532 / @SHA_*@ placeholders below with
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
  version "0.9.532"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.532/stella-0.9.532-aarch64-apple-darwin.tar.gz"
      sha256 "c67a7a2509c14caf3b0743dedeb4061b19a3185bde52682825a863505e338a2e"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.532/stella-0.9.532-x86_64-apple-darwin.tar.gz"
      sha256 "d72b786a3ab634dd17aa10e32bc7f706eb6ee9c3da0464f8829023a7a8bef01c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.532/stella-0.9.532-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f038e09c97df6dd284f569dfd5e5d0ba6fac72d8c1042398479cff0b9383287"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.532/stella-0.9.532-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d33a2913764b5c4bbf28e8bf74caca5d19df9f5a1b9e881a1fa7c68082cffb18"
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
