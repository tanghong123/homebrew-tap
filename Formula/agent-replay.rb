class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.629.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "f014655eddccf5777150efb1f097a3cf27bcd7049809cc965863f54638a8dbda"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "808a1cbf8b48d93dedc88d95f87c3b16e836c7ffc3b3798413a51d7469ab6c25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a70b58c545e96843c8ae65a5157b307893af30472007755af84e7bf593ad3713"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a2c376f1da8f7457d7c21916bacc2d9c8d2e68b320042471a3719501d89cd73"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
