class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.604.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2d26a09c698503ff4f72ce1f34dc942dfe3b8d36dcb180adb41dba7d8f83350e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d613bd825739759cc59927b3c1b7b8689b05e8d3756a1f4fc5746d8cda9026c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4e12615f94053919f175417927cfc307f4cfbf12e655e95ef82379b1fa1d8223"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34d1b24f64a108d6b85d2004af65ffe13217fa0c4e163e3c68fce52a1b3baf7c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
