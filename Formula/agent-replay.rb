class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.647.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "806e5118ab29cc9dc4f1c39c4a21bfeb2424e232e23da409b8b06d71e2906c71"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "aa189712ff34a5b1e14a9b8604228d701120b7e62bd3614ff0b4fbc3e2049afa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "939bf736d89315c8984bdbf6cc9fd80a6f8da4e38f3c02337bd3f747b0bdfb50"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d0090e64b369cf9957389e6f7d57ce9f892b4604c798961769a925b96c3caf1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
