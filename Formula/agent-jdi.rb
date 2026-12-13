class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.653.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3b1e7792d33e30ed7953faafe88bea438a539c0a16ca28ea00102775e1be8ed5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ba45261475f68d9447d8d067df65b8c3ed258ba256db1870b55a0210a26e86f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "551cb75d062d2d16c0417c2bfd24adedda1080e8e1c251364657141d21b38d62"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9934f1f2870f14c359a9790394c06303fb24ff830a4e8f6014f2ccaafbbbe22"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
