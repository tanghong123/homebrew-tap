class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.723.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "288b31acd917033d37de0ad279ff7d7daa061a1ba21645328d6bc71244c39770"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "93a2ce60f915aef7060641e6cd4b64ca7a0e8b4d42ec820e015d7b40ddba8d1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c3b7be557a03f4a54728cb3efa9ca997806a7198b59383013f01a14d7e8e2ee"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebee625a8da7dcc00a836d50383aef9046e3530fa3c29ae120df0e52174a7778"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
