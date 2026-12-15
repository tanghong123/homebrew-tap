class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.665.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "cd93fde226ca2365c9778f01ee1c1f88b37bfd678ac0e12729c8cd48e826597d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "84da4b54c7a50f384ea4607f9964da5e8ee7e4274fe6dfc0824153cc95600df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a833f5218d1b63dc9b7b60726904cbfe486e7cb7e07f79e8beb3a4d74397d9e5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2df4745e8e67c570a8e75921d0e06e3a215b9e9d05c34207b42fe1e0d32f9fe"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
