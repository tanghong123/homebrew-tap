class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.619.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "fa2918212f70c545d0adeaeabaf52b1886a55916fa037c7ccfa3b3a387a9327d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "a937e0ce16648f7fa0012ab2f778de257976d8ffb5ec31c04bde1e1451ead96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e3eb1c4e19c912e030d6f2d25a7d93e53d68ca932d4b73028b53b5fbc49e927"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b200da043c9ff55addbfb7d469d47f21f49ee5d5406d8dc431c08e272634d14"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
