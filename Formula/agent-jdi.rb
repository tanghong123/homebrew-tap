class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.625.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "25fde14aaf9006486a629243d25a8411971f83905d743e406957c8e5a1b5a032"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1795cdbe9358de8ba1d19222691f707fa5ab06b67b8c94b82265b0244164be85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4141cfc503908163cf01406234e000d5a6836d3355092565e359d0f0f4ab556a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d16ec61b93af468199bc690c67290e08db80d2f2f5bbb8503a8e339098ddce5"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
