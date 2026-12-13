class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.657.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8ee3d5a31f7b36c49f1a7d3aad707f2349be674a684ee1fcbec21693e700b852"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9e30708febccde3be436ad136e036178013d3ea221eb93e8dddd951da25dbbab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b04e5cd5b64ea908e59ebcb2cea5b4060b29f6579b3572977d393ce81231262b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e8969e734913db6ce13e68a3a9c8e7637353de104fa9ed3ef8b3bd23f141163"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
