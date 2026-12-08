class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.0/tabsmith-darwin-arm64"
      sha256 "6f74bbda5247a5462ede9c12fc71896bc8e76c2e2e119e43fb85846f602f4bdb"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.0/tabsmith-darwin-x64"
      sha256 "fa87dfa6e1e70a89cd6e0aa6f54959e5406854d76c3e2261d71b57f43cb79e62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.0/tabsmith-linux-arm64"
      sha256 "06d165c86b46e1b1f25e7fbce112e0fbd455b6203276da69c5bb3b882e4b0f4f"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.0/tabsmith-linux-x64"
      sha256 "16e8222949255e9305f6c01d89654efc20ac0e6f4938f019a8231245f16ab1c7"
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
