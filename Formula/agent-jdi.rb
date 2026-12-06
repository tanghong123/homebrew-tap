class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.617.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ad5a9fbc4f748a8c715a844190c8d96dee5b677761593cfdf83d6520eebbb53b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "251b7282af780b37458ec83edb89b2b53af7e0c8cc1cab123bf9ef846b7fab57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8bdc9f6ff0afe53a3ff870a54d24a196fd7ada5b1466bf7e9c305f0a09a08df7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae373ba4a54d7abee584505e7f7900fd120524f1b1c9b073f171313fdaa66df7"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
