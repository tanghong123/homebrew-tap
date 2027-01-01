class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.741.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "5eeefe334aaa1366d0e4703b70cc6a92f5da861abb5ad2034ff752963f0529c8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4ad855288b2fab68eb1b65428335fcea84a93349f4b218500b68293d96057274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00bbee23dbfa986ac991aa09ae35168f7b5a4c285751a87a28fa2cc3033aca39"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9a990847aab1f72a46cf20d696c9240a2fd92c1b2c780d6da8adf7c26c7f2fe"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
