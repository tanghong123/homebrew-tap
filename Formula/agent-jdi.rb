class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.640.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "260d6053ea975d6f1de925ec0321de5589366194cacb26bcc235ee11ba4e05ba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "3c03d56cd36e6f644c1c732211303c8a7cc39f1e3d7250c258fdb5925a6c4855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d72c1826404b4b9e7f28bae38e183446064889d8a584568d1d0241a521e8588"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db78a67d3e89bd893dadcc465639eb3c3ee3bc5a5dfb4f816427d9d4b0625d48"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
