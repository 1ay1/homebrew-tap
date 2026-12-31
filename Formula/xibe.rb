# typed: false
# frozen_string_literal: true

# Homebrew formula for xibe.
#
# Install:
#   brew tap 1ay1/tap
#   brew install xibe
#
# Downloads the pre-built static binary from the GitHub release on both
# Linux and macOS (CI publishes xibe-{linux,macos}-{arch}). No source
# build: xibe needs C++26 (GCC), which AppleClang doesn't advertise.
#
# After every release: bump `version`, regenerate sha256s from the release
# SHA256SUMS (release.sh emits these automatically).
class Xibe < Formula
  desc "Blazing-fast Claude in your terminal — sandboxed, airgap-capable, single static binary"
  homepage "https://github.com/xibe-ai/xibe"
  license "MIT"
  version "0.9.88"

  on_linux do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-aarch64"
      sha256 "8d0dc560518c5ac0adcdfc8326712ce3417a61f00ffca91f6c659be14c189351"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-x86_64"
      sha256 "3b5071297f394f08d06293c5d0bc9d821867dbc210e4a54b2e44a3ff1ec7003e"
    end

    def install
      # The release asset is the bare static binary; Homebrew downloads it to
      # the staging dir under the URL's basename. Install it by that exact name
      # so a stray file in the dir can never be picked instead.
      bin.install Dir["xibe-*"].first => "xibe"
      chmod 0755, bin/"xibe"
      bin.install_symlink "xibe" => "agentty"   # the name before the rename
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-macos-arm64"
      sha256 "2cb0d4cabaf34e282893f36c9961677933079d78d80791143e27609d3422b400"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-macos-x86_64"
      sha256 "d11f97e75465d335cdc8460d7d58785b2da87434892d01750beed15c905b75ed"
    end

    def install
      bin.install Dir["xibe-*"].first => "xibe"
      chmod 0755, bin/"xibe"
      bin.install_symlink "xibe" => "agentty"   # the name before the rename
    end
  end

  def caveats
    <<~EOS
      xibe is installed. Get started with:
        xibe

      It talks to Claude via your ANTHROPIC_API_KEY (or `xibe` will prompt
      you to sign in on first run). Docs: https://xibe.ai/docs
    EOS
  end

  test do
    assert_match "xibe #{version}", shell_output("#{bin}/xibe --version")
  end
end
