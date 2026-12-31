class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.739.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a6581382f2df18b8f8d6ea3ffff35dcde40f09285be47adaf3c9c49bc78e9412"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "8a7eccfb257a27741d5d58d0a8ac950c1b4eda47a51e21c37e0e3de63e0607e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2de67eeaa3ff81a26c43f7314a1571ae85d62f41852ecab474cee6fc2bb910e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebcbe4e65403499cd35a1e9c41c36fd1ed4f599602d7799333ec2abcca13d7f6"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
