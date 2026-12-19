class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.686.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9f91e20f319c547113fe25435af969bdf301cda65643df3438b6d8058b235d75"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "88af71cd84071ee65528f85d0b6f050ac448c37906355108cd9fca803e03c752"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11d871660fa14342b653158b283774d5c0f62a3ff51b17c20b4f29bd4acc95ae"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c81f1766fcf919f6b5c8209e74df07e40ef4eb6b35e297a0d29e5eeab364d6ed"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
