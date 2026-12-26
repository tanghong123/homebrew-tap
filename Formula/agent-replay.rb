class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.713.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "f106e0f74b366deb9c8166f8e3bcba714290e4e9fac73b5bedc9523a3a92d077"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "0c550a062d10056cf8bfa3119cd11078381af64bf657595ff6f8dd256e868fa4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54c234e2af67708b7207eab80574348d1a8559c94891ea0f1f936e1c245e0629"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07def750668d2ed1efff34350763fb892804f5f4fb73c3ce976db365ec6dd2f9"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
