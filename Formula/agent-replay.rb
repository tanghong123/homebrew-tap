class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.666.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "1f8cc20cc23c3c40954cbab945e8b96854242ec5f9b8c2a0ec4c3baecf093473"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "bf54f5f2314264e5aadd2e49affda94e281ec5e8077b8b7477c030a059709fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb8c637b3f27f91a36574b237bbca6aa7e8a8034cc94fdbeecc74fe71991ba1e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "433a84d00dcf29f6848f05b095cf680cc1afb8adf4064dfd49cb4205cf0b860d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
