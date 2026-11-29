class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.580.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "af26bbe58f46e152aff50316d93302ef3aa6031af857e804bb709a4eefd9141f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "da4dd1b57634d9735d89b9ff8e3bb21d9021fa69d00660a60dd4960d5a863739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f74ffcc4e2153203f49a2a6dff47b4a340bc7a6c9fed681a4b46261f0c646c15"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b641b7b51f913e7d231f3598fb7a156c977305f05c2033e331c1dc264a91369c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
