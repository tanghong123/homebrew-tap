class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.646.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "bf228c53e54382aed898faa17fbb36c3f56971fe03fbcd418fec792186142bd3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "694294f70c5443590080bf6aa4850ce579962afcf89561533327988611a2850e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "694bbb0cebd22f0a149b410803175ff6f59ebe1fcf16d1157954b74119ce96b1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7245c82e3f650c8dbb834c49ecac289f5a48e9e380906335776ef7cc628539cd"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
