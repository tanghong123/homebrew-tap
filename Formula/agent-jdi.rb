class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.722.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "faf74fd3c364b283fdbfdbdb28ff7923661b2a165dd537a3fc3ba73e233f1fd3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "cfd2e5fec5e06285ecebe7b161bf35ffed0e89be22924f61e61f086a5fad91b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffc1a848d141ff65cc86402483c447ab80f58274455b1b0ef5acbf3fde3abe6c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3209dfc6cdf8bb1f583f9be977a1f91eff518b2f4ae17b63bba6e62b91b3c7e8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
