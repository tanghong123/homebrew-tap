class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.641.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "891c18a8092a70d772bf4ff9367c8fdba6a8e49b54e5c73b3898f154b5d1705f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9b542f5e09f230d59f90c4be6823514298c02402e20208b6f62b87d161e40677"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85e20d266603be3abe8f42f542b0aaebd75fd3fd54c50731c24afc286167a34d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a59bc694dcde1a8c894d3c2a31fb5dc34056f9c3408b74fd7f32316de271f9f4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
