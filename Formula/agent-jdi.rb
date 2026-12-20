class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.690.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "026291964515e5f7a05fc5fb7715b9edf1f38b5a9531116650936019613cff5f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1e50ffd894df00a09b3a3915093dfb734222c8e02b30f9429cb741c70aa94190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1adff288c8ede1255c6b0b0e7c032b74ea443c0dcafd3d7fd17cd68604c525fb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2754ee753072025ec971382ab21e46ff0fbdbe2d3a4e3e790caa2082b20a555f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
