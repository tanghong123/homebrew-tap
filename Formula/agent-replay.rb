class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.597.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9d180e3eedc94e2af6f4f122be602b996c6e03d0c62550d41ca870d9803166aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "b7b05da0a8921a69350b369f280e9bad8d9d7db3f01df90765335204b60b2f47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57d6c2d9bfe6ad5f24023cd1c1a58a078956a1d80002e2ed3be19a1bbc382517"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17367630a8b6d56f101e3dbc9fe9a9c1b053577a951de1495381ae044dc6a9e5"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
