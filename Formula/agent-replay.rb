class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.696.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "364ae3c08e9edf07fec7745813b3a7436750b54d4e9672bcb69091780dcb3d27"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "605cc44668dd9629b3529254d77d1eec80e87ce7c24f7801bd1205f5017022f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fbae5c6fe2f5d6b61118fa66b8757a3f04506f5b6e84cea6c4264baefb758428"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c9aa178f946ca37613bc9bf6c156d6d96472013066e74cf7b4c269f1583b4dc"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
