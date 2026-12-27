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
  version "0.9.87"

  on_linux do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-aarch64"
      sha256 "328abb818677e28267512c5af0927130dd282904ad78bd1e3c83ea28ed1b89c2"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-x86_64"
      sha256 "e1bb03a2fa430e9d228fd80725476d7cc4aadeeb1f59a2fc5fc2a98c65958eba"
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
      sha256 "83db0323fd7b70f51f69725118cf2655ac02847fd1af11ef5441d71205071138"
    end
    on_intel do
      # The Intel Mac build of this release is still running. Until it
      # lands this is the previous one, so the formula stays loadable.
      version "0.9.84"
      url "https://github.com/xibe-ai/xibe/releases/download/v0.9.84/xibe-macos-x86_64"
      sha256 "247ad20bd15a58f7a16d4ceb095859dec83f515f565821d6e0d73e2b36a58054"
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
