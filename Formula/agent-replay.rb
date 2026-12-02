class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.596.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "71b1588c21d79d8567c05dfc218dfe265aa0e10290bdc367d3a54d8082d770a8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "01df86abd3ccd3108fefd59d362fb06a7aa4a3a88b9aa96f4939a3c92018325d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca4b0f3bbaaf0882a2fdffe95b78794ed24d78f25536f8008a29f255573b2e54"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa321dbd96784e1b7bd2baab83aac61fe6ab1d218227b6e9adcf4fcf65c55bb8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
