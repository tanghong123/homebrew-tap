class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.719.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "26a02b843b7ae54a4099778ccb4c09f0fd4d12acce7452be7ae832f01ae1bf25"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "50b2e7b3c796f698a9536a2aaf89649338bce75a0f0189816c05a703d33f3a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47ad421ef64d92224fd78bef40da029a51db628507b99e732c01a887588ea837"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "345a389cc05ea7bd420a1d57edaa2655cdad49853835686e78d6141053d7b066"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
