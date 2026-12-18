class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.675.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e43fced8ba7d7115ded335e790bd2ea65f27bb297d73236d9740e0574185bd27"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "e8b5632862073d6eb6b1c61f2bd753c544abca822b321d3c10feaab9e635dcf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "46726dbe7b899c219766010b56e82cb17eeba121fc4c217743023fa261654865"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "447173380dbee6bdd0d8062be3ff112f2389a14ba718963b99da2c2534846878"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
