class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.598.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "53fe77402b347be79ca876f8d561f4979db540ee56aa54805bf6bb3794efd231"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ce7fe6fb61f36862ff2267b03afa39cf063d74dc611d66dba2a03b8c52f43b8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be5e7f35078fa414881534a225cb8b19421a4438e6a8d72cbdc8001640a6042f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7cbb5036115874fceb5674c78933be75f76c35e4c4296116ea29470002a69ff"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
