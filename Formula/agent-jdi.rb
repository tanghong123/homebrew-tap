class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.740.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ceb09218ae0113a6192b1b4959595f02888bf2bb099145149255aaab9e965be2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9eb35051a6f3cd307d7691cc81b1ccac297828a27cce739a431a36e3c361dbfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "18e4e113d3c502d7b2f3feefe428166465d37e384276bbaec0e0f01e4b422a53"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d59665f7aec22b18993eb07f958de2e3456b095b0d208d58da47cc106a72d9f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
