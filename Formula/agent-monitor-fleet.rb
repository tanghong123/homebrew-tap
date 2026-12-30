class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.733.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "8fc904c67fa33fef95cb152f26981568cd0f0c3158b2a68f92194edba44c7eea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "aadd4c1ac6d46cb871be8842039b96eb0113500b6e71fa002cdf2e47160f8f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1d52a5876775e29665c27df5000e19d7de4351c169fa32a7b8c07a00c3df8251"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bfd3740fbc40aae840a1d0995bee0d35cf17b961d5a411daeb5c3f66d401df7a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
