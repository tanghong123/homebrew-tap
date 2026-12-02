class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.599.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2e01d7f363da0beadd214d00ecbf71f5aeec107f511c77e9a58abc0de8dee837"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "df8d0618b0f40e5d7a6728089324071871ef1aaa0a94a49b9debe65e84682fb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3377eef8cf82a6a4bc6c874ebca837b38c3e6fd514d2828ace9d50de81155160"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "756e0533a225b85779bc4354dc168a2b17843a8fa54c6ccbc524323ba0460f47"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
