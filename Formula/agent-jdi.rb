class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.654.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ca11a0ed2f6237e03dd2033265e80879367501aa517e14af1ae92cfa1b07ed24"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "11bd3de10e039b41e74c370cdabd0a7226cfc97989b5d0b196f42f1bbd1c2739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "431b93a844b627ba47c40f88d8922d0842949dc91124d8b1d1600075bcc11bcb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b14bc6355eb3a24a7fca8fe687104100fe8b7bfdd93c349ce1c8ff03fd574a41"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
