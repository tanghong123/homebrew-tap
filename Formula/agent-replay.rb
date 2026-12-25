class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.711.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ec5573915e946193e7f272b206988ea8d3fff3b3452f5e63a76b035c64845337"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "6fc18878856a706f846dbe1ccc25fe604d0c13e9217a526aae9723b231e5fd2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b8867fae6d830df4dc40fab1369a7af7f8920271b19a7193fc0beb595db79bac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8a6cf1f393aae05d31b6b5ef53c34d8084ab7205da67751e79f72ab7950f971"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
