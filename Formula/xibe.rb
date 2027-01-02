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
  version "0.9.89"

  on_linux do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-aarch64"
      sha256 "f6defce64e225129dc5a5c66a8327e3ce154093bb676cda6042700d10b0f2cff"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-x86_64"
      sha256 "184b59ef99de73f3855b12f693c84eb86731275012743b1948a896743880b8a0"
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
      sha256 "21d6b03cf8767c6f97e76f7f8fcd175f411a3a5b8369d8a61012e9f2e3f92ac9"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-macos-x86_64"
      sha256 "ab11b4ed0bda3cb0d9b1749c1f51dc54c4c0c9bfdf961cd10aaaef0a3da2304a"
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
