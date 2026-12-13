# Homebrew formula template for the Stella CLI.
#
# This is NOT a hand-maintained formula — the `release` workflow renders it on
# every tag push by substituting the 0.9.536 / @SHA_*@ placeholders below with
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
  version "0.9.536"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.536/stella-0.9.536-aarch64-apple-darwin.tar.gz"
      sha256 "ec4178e427b3e7f35b214a010fca7be40dcb3b59d95016c7d9793b30cc5f51d7"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.536/stella-0.9.536-x86_64-apple-darwin.tar.gz"
      sha256 "d935ce1521e1d8a397e4ff3fe907e39b72b4d22963a98cd7eb3b0b261d5166a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/macanderson/stella/releases/download/v0.9.536/stella-0.9.536-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de10749dff431b25a5e86a4d8064950d1bfbf27a04593161a423e7beaa04f9d8"
    end
    on_intel do
      url "https://github.com/macanderson/stella/releases/download/v0.9.536/stella-0.9.536-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41b601d38dc730515318394e8c970fb13b336101dec5c27ad8b28d75e0e10ad8"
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
