class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.647.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "095109452683afdb7c03769e247ecb7922a15eae8cc0ded51d934531071a0086"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5d0a2a494a00dfff79cbd1f732138e3fa2b24f93929001d02ba29d4707cf456f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb35f4ba0a7c347effd8eb8fb9ecb359be1e04d9ce837d73a86f67f5e68abcc8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "607710de96d7bd1fb1573df7f272342e8bd97bcb908177ac9b7df3b460b8e9cb"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
