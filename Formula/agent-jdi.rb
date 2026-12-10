class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.639.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "718f0bb0ae2b750a2e5e6895a3de258aff647d85f2f3ca182bccfcc72e520886"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ac1cb68281229d526567c39c9be8d01a7c3d70fed963a3ebeee6327b09023a0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "228b200186a1cb689c240a3b0356dc5c6da7fe9305fac1f166d72e59db575537"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98db7aece6e7cc739a6aea4691e8b46260c9573c4aef434533a3ecfc511d0a88"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
