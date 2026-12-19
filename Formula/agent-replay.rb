class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.681.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "50ed66db89ee89083d934da6e1767b0f8aed3cbb827bdd510af68416ed82205f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "4954dc948e3c7b22118cbfdc56cdacc0fe7a4439ce2b68b94244b03bfc56e47d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78a2bab386626ab8228a6df5ec99c467931d98a3054b33eb95165cef0a6e3b90"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1a84e4260923a0895d33cc2ad33f2091eadb10ba636eb97bbe689a140fcaf1f"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
