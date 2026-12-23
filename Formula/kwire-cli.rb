class KwireCli < Formula
  desc "Terminal UI and CLI for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"
  # kwire's source repository is private, so its release files are copied to this public tap's
  # Releases (tag kwire-<version>) and the formula installs the prebuilt universal binary.
  # kwire's homebrew-bump workflow does the copy and the bump.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-2.7.2/kwire-universal-apple-darwin"
  version "2.7.2"
  sha256 "3f89b874baa303e88c56581973d83797b9fbcb4665695208bf871b30e9531892"
  license "MIT"

  # Building from source needs access to the private repository.
  head do
    url "https://github.com/tanghong123/kwire.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/tui")
    else
      bin.install "kwire-universal-apple-darwin" => "kwire"
    end
  end

  test do
    assert_match "kwire #{version}", shell_output("#{bin}/kwire --version")
  end
end
