class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.679.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d357eaec1b9218a3deb40e48fff78081be3b3f2e38f3bc8fbd4d40391c4d4b19"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "d812e9172bb105103bc6346716ccd342f8a443297eeaf9a2ebae64b984190cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6be0adab994d5db8d523b51218751f9475e32f9a9c8f2add1e70f20baf8b33b0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a347f30d97c5e95b4b3e4b4a6fe8ed3773bd3db80701ade07312f493dbf14b6d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
