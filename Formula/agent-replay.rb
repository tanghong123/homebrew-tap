class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.621.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "f5c084c516da23c59bdff235944f7b2569940bee2f3e7db6346fbda7b3f7b11d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d756231aaee933ba80df83498830539bcbc2e405dd521f6ac5c3e1dbf924633e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59a73d2f24210553b09297b92e5280637d1721a3549dba74a99c12d3701170b1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99232c0437b5b5ff283990162f88ca74b7a773aaf49afc94ca0d3faf9bbe88de"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
