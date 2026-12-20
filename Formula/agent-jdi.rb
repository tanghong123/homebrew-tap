class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.691.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "daeb45cd6b9cd5bdd0777ea1a213c90253921d109a3ec1141ae1cfb9fd45b3d1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2f93c60324a432377678c3785448174872bfe116d52094d3c2cac59c82891075"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "333d6ab12502ab74fd3f5a929d50196556bf9c6146bdcf42dc2fcea4125d5250"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c9781c4aba92152f845dd9da90a771daf76e0e33e42c3583ad11f12171ab870"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
