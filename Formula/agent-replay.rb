class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.690.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0849eec8844e2010d253a57747d8bf899414916999fc584c417f9c028257a754"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5a4c7ca3c798b491dee064122683fa79df52d90ef19834a876dd510f598285c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd4acf13067427912229f4583932d06d4e1f199c9613cb86f4ff620f55f07c71"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.690.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b12160883e4330589e98bcc34f13b007980d5b616fcb1dd22935343d8b915da4"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
