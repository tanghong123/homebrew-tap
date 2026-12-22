class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.694.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "762e23ebff02bb83ac544d7c628c0670cbf2b6e0fc1f1325809d1afbd04fcbb2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "90e1ff7101a4a0557624db66ac251f8c672696f9e1d573518388fd17d4346b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2381e4c4c818c64b3464b157a008154b94953c635ba697d8c7b0fd7a491ae8ef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dff5494114d4d6b85798cce4b4f065e4a129ec5737110d8384ce8a7ce191d027"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
