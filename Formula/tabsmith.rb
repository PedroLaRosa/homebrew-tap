class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.3/tabsmith-darwin-arm64"
      sha256 "a0d44c18a743cf0be31d6aeb51791ec9c79b84a20e8d49b7ad16794c0675d2d0"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.3/tabsmith-darwin-x64"
      sha256 "aa8c5ac08b5158615c5e16dafffb5c9943e384dcebbe12acf9da7cababd9cec3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.3/tabsmith-linux-arm64"
      sha256 "dc4ce8bf332a0f793d370f741b37c9110fb4b7998a2927d6ca3fec904bc6b742"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.3/tabsmith-linux-x64"
      sha256 "658da002fb56ed2718e21efecdcc88190bc9a31166cd9f8d02f024d9ae6382d5"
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
