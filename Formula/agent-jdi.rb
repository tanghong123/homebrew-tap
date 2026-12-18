class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.678.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "337356910c80ff3380ab5308640b9094e5f375823f2a7b552237eba3f01b7a56"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "a87cb22fdfc684a69c94f403f047cc05327973106dc60cf98b38af8e5446646a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f768a94245e2c1fc309f4574caf628cceaef09cd1cd78cf75808bbcb4878d54"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b625811e4819d214d058c8bbeab8173bb64463b4d4a75929c0d33652802fdb99"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
