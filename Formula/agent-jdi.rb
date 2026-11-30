class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.588.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "49a225a36694942daea8e08ed74cab272976651189d2efe4cb8337f0058a799e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "674a50e1f481cfc498c82af9ddcbb4a057c058f4a902b8302cd45eb91f7299ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cac77a10a3d9ea372b58406b47827767fb887b997499fdb562c8d96626f4cde0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cacaee876ad8c939e91fe18a1aa1052569e740e90ddd4971a96d44643b1f7996"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
