class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.658.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "4efc82ab47c28c218fb34f24ac5324417279b47be0477cb38e676e97d104345f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4180ad3682a203d4282e09ce8305c1a9a0194a01fd6b9ad6540eba652c4c876d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6377e8ad0fd6ef5a8a651a609c0a67d95d686affeff1496ed147bcd85c801247"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "492ddef34d0103c6a8aaaf223bfe87b31164b47be81536ec79dce6e28302c040"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
