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
  version "0.9.80"

  on_linux do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-aarch64"
      sha256 "0aeea4d48970099536ec46f7c99117ca07d5bb7e164dce5579d8e56bd0e1de86"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-x86_64"
      sha256 "1f8f6514c8e9d842d0afe60bafb61458c9a9d3eb891846849844a8b88f5a01df"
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
      sha256 "091e3d3796c38c6a4028354fc1afa9eb110f921bb5bbf4a7a6da62d1c53a9fb3"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-macos-x86_64"
      sha256 "fe3f7cb5d8562e9efd35c6288161b82053c8a8541c5d15b509563e45e997c4ee"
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
