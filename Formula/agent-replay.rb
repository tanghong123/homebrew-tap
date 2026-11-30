class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.586.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "27b9edab14c754252e76e8474f98c26121d1ef40eecbbc007aa9d441544422be"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "fdbb47420c21ef9ea3d07464f5213bf530fa5425f62f009ffea10c12d1dd0b69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8826e275a84f3160b7d719e130293987f0f84da9e36f32f6b982ac7a64706685"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8653aa71a2a5ce1e37b3a2d4f89a4e0e9e14c000eea5a059537effe5a9015b9c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
