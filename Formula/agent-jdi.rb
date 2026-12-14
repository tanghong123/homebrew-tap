class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.659.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "fb69dcf48f4714a495609dcda18d69df9c29e7e11ef17f15785b6f033a38b393"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "0e9ed27812f821b2415a9046407c0a3871dad1873aa169bce1503efde6f65502"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8609f73c1cc26aa8c28f9cacb7d6b2ca29e5aa42be19b26cd934326ed7c9917d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec0949614074e70728ab53d1b9987ae3a2716128c52e40a721f4a379f0eda9e4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
