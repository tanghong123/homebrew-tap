class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.670.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a43bfe399b9949e2f2bb4bd7c2e3002821b56a511ef88fb2446846ab38253f82"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "fc837df421db665ea0c749dc069ebe7729eff31440f067b8937b0bdf99385afb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1581d84b2ae83864244deef5fc73226e87fabdb97b1811b4505e242893bc6d4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "150599ba8abb1c20239ff811773c578985d1b0185adec5a4387c64752e139db6"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
