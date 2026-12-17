class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.673.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "bd9b6791d7ad96bf7afd0cfb98718ca4f9e0a93fb8e0853e0cc25002e32bb933"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c7832e1dac7808a2e31c06b5b6eb77347ea28d4978358e21ad785c0d484967b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c56f695ca92f73d212ad0795014fe65194ef9eb2c35c524088722732fa4e75c2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "616ce61be7bcee35127d8d6aecb0e091cbbe3eb1f473d732b002c956b73b9140"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
