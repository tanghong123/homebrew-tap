class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.602.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "743daa2bee2bf389e5b0049164de00f3421bf1f8aac6f3f5abb45e9b5bb5d3bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "16fcc2494ec327fe828d249997f7ef54f3c744d5c6495967dd65ce6e38512e1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e26eedbb269fe2703bcaf9c94852ee583a5541247698dcc6fbd03525c394a34"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.602.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6daefcdbfff53ea63fc880eaed3b82824bc550c1bc0f1dd7345aa5f58f3909a6"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
