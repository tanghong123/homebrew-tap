class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.611.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "6dd06804d711df9ac548fbf7ace279d20523c8905ec778ff929bef5ce40eee9e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "03fd5aad7776a7573a7386b1ee5c3477626fd21c0d2d1050944d43db0765f1e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "337311de07859b9d387006ba17c4a16b54aa72a354d494ad084db8046127043d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0feeac284badd546700d0334da00deafa037a888c10e32314a20374bffd93da1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
