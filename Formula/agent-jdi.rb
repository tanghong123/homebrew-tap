class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.615.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d015009f867e6c79836961fa9e761a5c4d09cbc01669aceb5471154a3c327bd4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "3bb50e1ef78db24c0c7d76cedbd8f3b95beba66644aece9715ae721f3d00a316"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fdb2b1517863deba9968d8be7729800677b179220df5e1a426a9fbde755bc75c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8759ab74fad5cfa8d5e8dfd9663303a987118c101eba51e75e96d28195750a4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
