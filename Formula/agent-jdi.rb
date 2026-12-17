class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.672.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "0befee5404fd5828d402556d45a9ad74dd3017032d7bc29b2cc3a08740a2a302"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "8d15ba58d02ec8a1f6dfd750a1f239d7463cdb27c4a7c88cc23ee3c29a47ef51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17b87c3f1c6b355aa43e8bd6dddc4066d372f906825b0af71a809f52659d6e67"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "174de4d632717f41f40682a9d02852e2592655cd33aceb81a222558c13f05a34"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
