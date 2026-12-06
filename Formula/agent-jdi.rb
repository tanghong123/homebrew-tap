class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.620.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f8249fcbc6f0a3d137088b7d94769b4cc40a39c2e9461d432de8ef0215c26f19"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "b859fffd50c57478686119d0375301d78f1e90c6cc8278ef987da838fc0bd585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30b9f904262711556010260c4832323a9ea87a956863599fff8d4f132597cbac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dbcc7f0468485b9960826c89334875cb02dea557fe13195f62d09959c3441e6e"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
