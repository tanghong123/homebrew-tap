class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.739.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "910af6b7e4de810ab37025e830d56e3aaab38975fdf9de7bc58fa0e888322aa1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "3880afb62a2dd5bfdf4e508464de800887c8621c3b24d7e373471367732ac1cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d35dd19d21b03c3fa79fa04ed28f93b264641c94ccca65ea9ff032920de28146"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "daf0fc37a6791fe8da613d4148c87ca54ed42f6e5317eb94b5c22dd58eee303a"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
