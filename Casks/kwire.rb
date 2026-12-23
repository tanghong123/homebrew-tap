cask "kwire" do
  version "2.7.0"
  sha256 "2037b351a861150c8a54f9b3f93f9984a203294c0684b58994b7613a1737e0a6"

  # Copied from kwire's (private) release to this public tap's Releases, as Crux's are.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-#{version}/Kwire_universal.app.tar.gz"
  name "Kwire"
  desc "Desktop app for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"

  depends_on macos: :big_sur

  app "Kwire.app"

  zap trash: [
    "~/Library/Application Support/Kwire",
    "~/Library/Application Support/kwire-tui",
  ]
end
