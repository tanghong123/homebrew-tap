class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.679.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "dbbb7af2c180c7dd75b1525f81300ffd5184ae3344e312e355af6772d169ca69"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "219b93332f258f833589cd54078f27651a48f9c265a6b5c75a4f2dd66466bf66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa479da715e2d462fa04b7a8db018a9e22028c3166f59b6d486fe3f343baa330"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee46b739fe94a8762c81a8f414d34ef9713419b07ec5855c9be29747d14fd5e3"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
