class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.2/tabsmith-darwin-arm64"
      sha256 "6de7845e5d5e356aef3a7cd6117285882cb5a0c24540fbc1031ab5ede5235939"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.2/tabsmith-darwin-x64"
      sha256 "be9faa70ed0afd8aa8021f0de66ba3cb0d186ec90b222d3e4f1b62a9f4cd7cff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.2/tabsmith-linux-arm64"
      sha256 "c8c52a5d55ba7d9d3b881c65d4ca9065c77f083e8dfcd4d8a0b261197210fe7e"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.2/tabsmith-linux-x64"
      sha256 "38a0f3c3b5fb5d01347c993cd61dd44dacbd31019b2ebfdcd027afb362255fc3"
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
