class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.694.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "29701fc21f9d259a381779647b94598e2c93842189140f703c1cb5a01f89aba7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "ba1a757a942beb6ef06705c68cc3327030e496f77fc94ac5c96c81bca16f0aee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9bcc4ab95b041fddc0683455d48588c35aff9e860ce15146f10d978907ad589e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "edd5c32d62614a6b1a64c09304a62790131b52f1d7663425e9136c2c4ca554be"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
