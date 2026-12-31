class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.736.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1778f7cf9cb3efe9b8098f697e2dfd2af6a248cfeafb8f713c80e4a446ae6d07"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c0ebe6c1750df41074e77a77ece8264e07dba549b0dfbbec6474db8c26fd1d4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57e4edb5e0f3f234d1d7b4c616d6cc648184ee79fe897e2c0a538fd352ac6374"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d201bbd8399cbff65225ea4d879f6c9d1115a0d2af4854d479517e564678bc0"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
