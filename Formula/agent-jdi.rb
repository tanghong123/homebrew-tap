class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.714.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7218e424c221f7b399c145236fc8b52188b9b08881c038fbfce325ae0b05d5de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "87beb39e28643816732545d152ebaf7afdbfa7a93c722a677961bd27b07f091c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8698d94c1cbf8873ffadf46cd11316f2cdae91f41ac05bec39d4ed3ca7802edf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.714.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e82e0a1281116ffe3506e5f535910495a5ad8b769330ac687852b284d2e3954"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
