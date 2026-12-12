# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.533 / @SHA_*@ placeholders below with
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
  version "0.9.533"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.533/stella-0.9.533-aarch64-apple-darwin.tar.gz"
      sha256 "640ce10df1beae8d56b54a44023605fb65700a2409f9345de6c92616612d145e"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.533/stella-0.9.533-x86_64-apple-darwin.tar.gz"
      sha256 "ffe28140c01ad579587f457d992c1603db0d216f42bf7c8efd7684025055cf8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.533/stella-0.9.533-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfe798a51d97ae88252d1a05c1d6cacac81069b8a658cd7360721dd6b3756618"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.533/stella-0.9.533-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99aa39d27b1233bf2597a716a86e76e655b351f63fd86a511e9aadf198e55b27"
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
