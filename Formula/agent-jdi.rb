class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.633.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3450c8c1fe02630aa1dbdf0aa9eb4a0cb09c254ad38d678bbca044b9c9c8c615"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "874b9f3f492020a94550dd9da6c2263b8b7771cbe8e71d6325eac5e0a5ac3bb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "53049fe39d54b6615fbd1801ed9507e00b6d325e0599781cebeaf8f7985f4697"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "158b6fe21cfa48e2df4ae52359bfe0f1be6f2708c59fef11c1796aa337d5ad02"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
