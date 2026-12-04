class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.608.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "156439797813feea0b227d648cd504bb0a68e7724cfdccfd52cdbf6a4a780ec7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "93f52557b4e165c87dbfd860ffddfb48b9920e38dce6a4f99c2a38a29236debe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3af2de91fbfa03a70c5f8a2c92aace1ac3e7d4e03da136f0f8cd1206bf52d947"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc4ba30fb8e07b20c641e6af9c080e30eeac05c3b6f50ca2016bf1ecce6fc459"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
