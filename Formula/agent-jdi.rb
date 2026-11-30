class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.584.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "9e6dde698ed7eb646d00e8d6c5a0ac098d66c9173c46b9c34c1b6a7d0c883ebc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "21a1af181448dc8b07da1c803ad53f60c58aec383f52e3eb4e0855b67d64cd84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4bba9b0c44b6add8e1e82e11dc734cc734246d21027247af4f1901c66fe43d4b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddb5361dc2f3f2558ba9520dc98b820dc205b72a80413c4c602c766504560aae"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
