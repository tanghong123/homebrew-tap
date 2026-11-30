class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.586.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7efef02164928040b83d1411dd8162751b610a3b5959aedf163d6c0b15c960b2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "89de3a04c18dbfe937b2ef452e803a9c49fb73c5be9ad12b9578a8ff8ec1bd02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0cc8eaed625aa692582820629c778f39a3770030cf6a1ccd881f5ac41b5700b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62add0857729bc569878b5a8b63876c5d2d16980589cb207fcd6985c75d019e4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
