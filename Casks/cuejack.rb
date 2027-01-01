cask "cuejack" do
  version "27.101.1-beta"
  sha256 "27c255f1210af8fec441c0f041d737c8e65ff720d2c5d9e0f950a8846f71e060"

  url "https://github.com/cuejack/cuejack/releases/download/v#{version}/Cuejack-#{version}.zip"
  name "Cuejack"
  desc "Lets one coding agent give work to another"
  homepage "https://github.com/cuejack/cuejack"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Cuejack.app"
  binary "#{appdir}/Cuejack.app/Contents/MacOS/cuejack"

  # No uninstall stanza: Homebrew runs it at each upgrade too. The daemon sees that
  # Homebrew's folder for this cask has gone, and takes the setup out by itself.
  # The script waits for the daemon's end and must succeed, else nothing goes.
  # launchctl is for --force with the app gone, when Homebrew skips the script.
  zap early_script: {
        executable: "#{appdir}/Cuejack.app/Contents/MacOS/cuejack",
        args:       ["setup", "--remove"],
      },
      launchctl:    [
        "dev.cuejack.daemon",
        "dev.cuejack.menubar",
      ],
      trash:        [
        "~/.cuejack",
        "~/.local/share/cuejack",
      ]

  caveats "Open Cuejack.app to set it up, or run: cuejack setup"
end
