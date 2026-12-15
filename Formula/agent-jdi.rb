class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.664.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "799ea3a82c3224fabc7976095e49fce8b3d129af783c9118bc8e2aaf9a59774a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9b2829502c01f725e2165e5a71249a7829d75e0cb48b986de6e1fce5b550e0e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17a35ab894701ba3d5e244bee0cb581a898d4b5601fd5cf1cf4dc3a41d9ef012"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e9d102c93dcf20c74f118becb13022d158b767ebada7547a6d782c7efff4053"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
