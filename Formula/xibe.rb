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
  version "0.9.83"

  on_linux do
    on_arm do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-aarch64"
      sha256 "63dbcbda828e6514dab02874cb600ac96e8774116b59fcac2eb3c101b5105ff4"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-linux-x86_64"
      sha256 "3d16e274fa55566e03d94721efa0aab63567c3998450955c5af812d1ff99e88d"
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
      sha256 "c03972598322f87f3971be9b1af9a5c873e01633602055359524e656578933ed"
    end
    on_intel do
      url "https://github.com/xibe-ai/xibe/releases/download/v#{version}/xibe-macos-x86_64"
      sha256 "380de448f45bfeb66774fdaf1297a3c75d2715e141fe4cea0940a27d1ba5c07e"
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
