class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.613.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ab860c44468e7dec064a3757f91c51898e437ab76ffd21c7c1efbe2725d4a4a8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "a52fe505b8f694540c9a45ed8e60e1452629939df3f5dcdf7b448a3208d42574"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f20fbee62867adf6149335ac308f0991d6e1d9ebd3f4ddac7b8ee6e325be82a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f7579e48cfab6c5f9b57054e1ccc1923eea0e12b6c59112272998445d5681ed"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
