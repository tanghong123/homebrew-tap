class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.732.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "bfa7c6d36fa5e93b46fc7d64818af14a056e7a1b924c4e759d8a827d277f87c1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1a96d8424c61256641fd88cc3d08ea2a8bfa45eeed0033057dd258c0533526fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d144a43623cf10a32052a6ad5e11a47b1095c943d9826a84f9cea63239db507"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a75fe4ebef0af13ac6d5c9c8babe7a381e2734ada4ced664dcceaab175d1048"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
