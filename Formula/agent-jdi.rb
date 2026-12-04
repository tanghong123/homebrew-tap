class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.611.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "349fc7388735ce8bf940c1699114b18b72130ae26d19ba1bc9d141b392883ec1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "66320cdfd2e70014d4c063d1c4d865ab96d5aea34b081aff7b66a82a834d25e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72765f6abb8e557c239ca8b5cad8d030b1c411f9e0a3584862e2c41673671dc2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b7fbf7a6f89b7a20e79b7e8e4d1b654d1ad48b070c9297837b2f678a5184a16"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
