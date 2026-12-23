class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.702.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "139f496f59a1294022725e4fcee034c25233a6969d5b55ff0d33ba0c5614cc83"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "17e1bff146d6c225d08e31326aba4734855b1abafba78d3f09f0426cac046333"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e37abb113db51aeae3582b0d3d9616918f57f6c958c60874654dafc9708b5a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41ab3bbec48cb87cfb0e4ef4828f3487f2bd1cb6aa9f8ba51b4b5f5735aebcb8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
