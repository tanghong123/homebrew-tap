class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.618.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "99f0be923cda169f11cda307c2954a252ceefdb9af10f7578b1f0a5281ea0f10"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "06555775617bec4f84f40d02df7273c315ecccf5c6d2802dd661fec8b3798db7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10bddd6a49916e19cbe0f4b2ab0d62ef94c17c2a5e409b9251cb3ea3fea4fad9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d74858b18f1e5111c5018c6b8635c2341136ce99ca35420b0d992ef28220cd3b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
