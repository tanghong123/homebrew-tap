class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.717.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1f19e523d935f23a2bb8dd53d90370cb0af3a6542c3d8c8e5f68d9f793375e99"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "8652825ad5438d93372e30763c35cb1678b7336bc717907a705638d7a2022a90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74bfb1e214f2d527bb7c572cbc2a4ca89d5b9b539afc40af4b0d4576ebcd25e1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efabbd827e5d5d449229a095f60f980c68c70bb491ab18de49ef4ea0c0aa2c51"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
