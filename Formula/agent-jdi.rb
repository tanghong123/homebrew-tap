class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.682.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d0770ad52416150412d784ce927cbc6b3188585ba3bfb5b8f4d9ba6db1808bd1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4ebfcd7b4bc8ef40e2b90632198a04d4e137a70a0705324d7685c4be4bc8cc12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9158ea8383a0db7a575c7bb4f4f8a7ca2c7b40f503ace142756a19ca22e71003"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a456ae558280ddee0aec4edc942d8b0f3955f162de5c271aca2d73834747137d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
