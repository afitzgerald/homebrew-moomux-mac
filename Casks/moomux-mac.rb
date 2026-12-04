cask "moomux-mac" do
  version "0.7.0"
  sha256 "a8d1f521ba86e54e1bc864b98a466b0c04842e5d279cb2690d9bcb90fc5fb90f"

  url "https://github.com/afitzgerald/moomux-mac/releases/download/v#{version}/Moomux-v#{version}.dmg"
  name "Moomux"
  desc "Lists and attaches to coding-agent sessions in tmux"
  homepage "https://github.com/afitzgerald/moomux-tauri"

  # The last version of this cask. Moomux moved to the moomux-tauri tap.
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Moomux.app"

  # On `brew upgrade`, brew quits the running app and reopens the new one.
  uninstall quit: "app.moomux.Moomux"

  zap trash: [
    "~/Library/Application Support/Moomux",
  ]

  caveats <<~EOS
    Moomux moved to a new tap. This cask gets no further updates. Switch with:
      brew uninstall --cask moomux-mac
      brew tap afitzgerald/moomux https://github.com/afitzgerald/moomux-tauri
      brew install --cask afitzgerald/moomux/moomux
  EOS
end
