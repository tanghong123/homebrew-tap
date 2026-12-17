class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.671.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "eb83f64c19ad414fe872d6119c93d1418d4f3407f9b970430a12937ac631f5a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "0d19ec1615e6d54e2773daee8a49d1c5cb41a9e1a22ec7849a3d370fd3befcef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6e2eeff3b4b624f59de4c4853a6eaf915cb2e81f896526169f00e9a0d33abb42"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba83e69c7f3325f6238d4532f41a1a312bb608baaeecd886bb611fec28155bbf"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
