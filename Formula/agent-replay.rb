class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.645.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "dd5695053f8ab4250104b8919ec687290c2ba39db74f2b7ff44dd3529877b980"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d11871463111ce9b25d6f4241d9f18e28cdacac38479d62fa0ce9143c91131b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed8ddd11f14b12907171d9d2c3341e98827c351e5409bfafa7bc456269f4de7e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06012e38405800e7499db65866bfeba613bd1d30aaee6862f35c458c73ae77d9"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
