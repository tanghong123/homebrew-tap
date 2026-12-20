class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.689.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "5363284ddf3c779955ba8a177e62e98fde543c0ab5f0b2928c350e45385aa810"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1c00ab0701363d65423db9059b7e701f39afd45b7a1b633cef16aa59cd63aeb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c2c8a490f1cca64685c936fc0d8f255e9c36ea5abc33743d9c5f02b5171dc9c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a85203f5d520fed8956dae00a3c6cfebcae78dc1d639ec164c2e5a21bcebaac"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
