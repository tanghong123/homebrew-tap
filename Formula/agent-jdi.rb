class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.708.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "439aec91dd8cf849be777148b2cff6844c905d9108a1611294f1481bb259515d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "bf607b055f366281c117b29863dfeb2351cf288dc6a655c68d06a71e9a5f1b03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62d739adb673257f617b0452395838dac6acb83cd4bd6c13561bf56f9772addf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.708.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17bce703f3ddf44988f45967d591468349a3729f8a057bd252979fd86872cb77"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
