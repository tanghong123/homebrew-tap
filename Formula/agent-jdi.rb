class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.593.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "4de0449b9eaccbb6c1474047af51fc471de2ef87d082f231f92e10e75439c091"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "872414ee7a0f4bf60a4f03d0e49b8055422568ebb712cda46c3c1539dfd9e6bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a35a7bef840925f56daeae38301cb28fb34612aef6e316c2ace35fcb83df5b02"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eac796449312d76711fac277aeecc57001801ec3d3b697a4ba2d304637cee518"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
