class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.719.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "345ab76df082c89b56390ac7b39a2b4144b3838b424a22c354644d7b1dc222a2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "ea19f0fbc62f6cf9538120354573f61d6b9841fb403a97fc92713b7797384848"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e2a5305d15b0b6ad0b0d3db4945835f414bb3524b4253944547fde957517106c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac93f81692133629e0a8d565d33810f3610d463d078fffbf2620cd9ae7dc2896"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
