class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.667.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1cde923b9b57e60826c2058f476548b9867457c5a46d9bf6890d9ed0828a0b3e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "d30a6ab8f08ce9f8803104598c0ba6f5d9fa3105614ba0158a376bff6420650d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7dee61e3b362de16a7a8252f63092c60cb074e8243775b35369e72d5d98e57cf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c208bd87a98592aefb1ecb8e8a1b8044cb22bfa26e271fa0fa1e58a687bba5a"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
