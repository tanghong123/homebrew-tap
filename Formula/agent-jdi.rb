class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.728.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "0354d7b3ba8e8cb5e7d749c841ace6000e3f828fdc87351e95e391fed5f94fd9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "e1b15a51e2d57b2a21522cb6b600468e07aa8b022c0f311ecfbc0961e2791d52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03c872b8033181c37062ba497600a3667dd9270dde003e68f8fbec13ca4e911d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53680f4cacd17e5e1f37b2640cf4171d4169094be9454a8bf0d4bf37519bf37f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
