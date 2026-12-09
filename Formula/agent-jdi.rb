class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.637.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "02d75cbea5b55f9d6a007f0dac82f590f23fa9a35e2d9bc2823d05ab8dfbe0c9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "13c716d4b9d6be1418c0e4ad7719ef3d1a8095f113a0b823e82c7c198a0c48af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eae2571bf3588c8406e8b4e934530bb62d49c7612c38d1df5af538cb1875e609"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cad2354ad724af1a2c02e20e2dd5fc45d2a96755246bb5bb0378dd8366750371"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
