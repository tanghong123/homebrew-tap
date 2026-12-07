class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.621.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3437a0be32afd941d2590f71f8f7eacb3d5dd4c13c522942896dcc3f40d9f5fe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "e19e9ec5702c1f483dc5d1d2e0de436a46aac8a4b221f4571d96a21769263b57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94e405498cb74dc474657f26e2fd8fab5327d7f92325d469e942f09d6c34cd66"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "972cdb34b39d141528681976577426a958e71bce78bc49bdbf00cf4736f78f0d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
