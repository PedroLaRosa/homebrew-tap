class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.0.2/tabsmith-darwin-arm64"
      sha256 "3a791451df97af57a98eb7685bb0057041956525f435da8b4fba40ab9af72ef2"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.0.2/tabsmith-darwin-x64"
      sha256 "e6dea54109a4a352f935473c32880eb2b57d41323ea41553bc38c74a71075a9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.0.2/tabsmith-linux-arm64"
      sha256 "35a1db35e6dadc31d0a31825d6380724c0523319bc9bd0063f1a9f01ae9c5503"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.0.2/tabsmith-linux-x64"
      sha256 "4496b10de228b98dc98418fa83176a85eade771d972b2f0d312bdcc9d8208ac5"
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
