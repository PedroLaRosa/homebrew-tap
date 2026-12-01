class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.2/tabsmith-darwin-arm64"
      sha256 "dd041a8626e2db244d577c9f3d947ba7d21afddab577e20a84511fa7086bfb7f"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.2/tabsmith-darwin-x64"
      sha256 "93b93ed10ff3e8fed5eeff989a7f563cae9c6c0e1c5c738cb7e0c4de0617c4f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.2/tabsmith-linux-arm64"
      sha256 "b3dd68747272a5be19100b6d488f703a890877915c3e7fc4ea6ffd234f516234"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.2/tabsmith-linux-x64"
      sha256 "cc9048e289651c7ccda1bbe501fb6a970986acff1e751f31b953479add496ab1"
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
