# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.529 / @SHA_*@ placeholders below with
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
  version "0.9.529"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.529/stella-0.9.529-aarch64-apple-darwin.tar.gz"
      sha256 "6d4a34a6a9c0befd540e8e5f0eec1aa491866750bbb97011caac12dd66ada2c8"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.529/stella-0.9.529-x86_64-apple-darwin.tar.gz"
      sha256 "bbf7fe69a6b84ef6f5e2dc58d261b68f561b24c4d838b3bbea688f0a336a2f35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.529/stella-0.9.529-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4061e8423c153e4c589198b6e089f7c6b8d9fb3b0c385ab75d74492a3431519e"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.529/stella-0.9.529-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfe91535415073f97c85afd1c41cff498b3399a04875b06143c92bc568a87091"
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
