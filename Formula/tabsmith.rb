class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.3/tabsmith-darwin-arm64"
      sha256 "32e2c5ed48d5fb0715bd8d11d59a75d913ac12ca5b0f65f6d731161d94d04c6b"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.3/tabsmith-darwin-x64"
      sha256 "6818562342f5180462a120c9ff468059bb5dc7c98b8b5193ca71d7bd195a188b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.3/tabsmith-linux-arm64"
      sha256 "c9de31e406ef1aba0da4306bc11fc4cf2ccf208787599da88244e8b4b3c8173e"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.3/tabsmith-linux-x64"
      sha256 "86359fb04d1e5318fd7a89296c43759bd085a52dc7097724affa091684b2b486"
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
