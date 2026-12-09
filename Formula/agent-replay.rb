class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.636.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9ce6c753d6f2accf24d40c5e931fd398c333fa3f231518dd9ea30cd7473e1a7e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "7f385616931039f46d65307efbe743e51339f7099b0d844eb5b4c75c63a69180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "373abe096286c2d4cac3ca9c2d4e07e58f992b701f38961c09ddd46ab67df8fc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "570bc7cf0d4c536bd20b03f8c66b562034dfdb698a9040009cb7341ac2865c2c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
