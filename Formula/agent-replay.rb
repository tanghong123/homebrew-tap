class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.593.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "8d9a279a87bda9c81e4a151a3411b55077b1ecaedd1c8bc6395c4e3b6e062e05"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "46bea88628df7427c59bef48b280b3b4c83e9820538478ed1402867cecb1a65c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c716174a33b2e06797fc50792897c05b6fa4e36940d285eef8331aec842df7f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f54d97e236ad3ca07bd85dc8cc98a9a3116acfe1474d46a5a2b63e38bc06e0b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
