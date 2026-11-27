class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.0/tabsmith-darwin-arm64"
      sha256 "02c41cd0c240680d9143a4089c0d50437dd9bd82aa44414b51db8ef9f6478a51"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.0/tabsmith-darwin-x64"
      sha256 "2547200ab93343cf503044763aaff5b7b4efa51d18cb0a2617778f2ca8007461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.0/tabsmith-linux-arm64"
      sha256 "5976799c9ad2638e9fb59f1598a6e9781c63ad1c5d631fad3abca869fc301bd4"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.0/tabsmith-linux-x64"
      sha256 "63b16a178e98d22a5944883fc254fc17047cabc5977bdca735aa7df1aa966d73"
    end
  end

  def install
    bin.install Dir["tabsmith-*"].first => "tabsmith"
  end

  def caveats
    text = <<~EOS
      To add the shell integration to your dotfiles (it asks first), run:
        tabsmith setup
      Homebrew updates this copy (brew upgrade tabsmith); it does not update itself.
      Before brew uninstall tabsmith, run: tabsmith uninstall
    EOS
    # ponytail: tabsmith 1.0.0 wrote the versioned Cellar path into the dotfiles on Linux, so an upgrade from it, to
    # whichever later version, needs one doctor run. Delete this once upgrades from 1.0.0 are unlikely.
    if OS.linux?
      text += <<~EOS
        On Linux, after upgrading from tabsmith 1.0.0, run tabsmith doctor once to repoint the shell integration.
      EOS
    end
    text
  end

  test do
    assert_equal "tabsmith #{version}", shell_output("#{bin}/tabsmith --version").strip
  end
end
