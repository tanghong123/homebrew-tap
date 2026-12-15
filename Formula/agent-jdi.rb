class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.661.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "dd527f8d5f146847975b4a017a9baf8826ce1b7b791f10c69738ae1e30a9ebca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "6b00997ffa31e49280b0396c13da34a963d10c8867242439003efb4095e9ca93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ff8c0ca551cc7c243d4a43c07b70ad435487c78fc22fc367d00175cf6318e039"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b438d3ec74fac33708535e8a053f9a348a39dc5e2e09d306e43b3e9667a1f265"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
