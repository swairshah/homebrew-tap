cask "tiro" do
  version "0.1.0"
  sha256 "f2996eedf6a827c3059453c474127bd964bb223d2b64d457a05a9879a2a7c089"

  url "https://github.com/swairshah/tiro/releases/download/v#{version}/Tiro-#{version}.dmg"
  name "Tiro"
  desc "Notes on whatever you're reading, without leaving it"
  homepage "https://github.com/swairshah/tiro"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tiro.app"
  binary "#{appdir}/Tiro.app/Contents/Resources/bin/tiro"

  zap trash: [
    "~/Library/Caches/com.swair.tiro",
    "~/Library/Logs/Tiro.log",
    "~/Library/Preferences/com.swair.tiro.plist",
  ]

  caveats <<~EOS
    Tiro asks for Accessibility and Screen Recording on first launch.

    Hold right ⇧ and right ⌥ over whatever you're reading to take a note.
    Click the pencil in the menu bar to see your notes.

    Your notes live in ~/Tiro. Uninstalling, even with --zap, leaves them there.
  EOS
end
