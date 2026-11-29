class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.2/tabsmith-darwin-arm64"
      sha256 "de0b27ba121e91c885d9ffad535c803775cafd3e872605859957f546e514a02f"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.2/tabsmith-darwin-x64"
      sha256 "e42d2f370e69b4472692d13144aae7aad1950c32076c3b3544f9e19803a31d55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.2/tabsmith-linux-arm64"
      sha256 "482b67f431634468339983c6eb0d7ff506d95d36a95587f3981614514024ea8d"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.2/tabsmith-linux-x64"
      sha256 "f676845356c3bb69fa3c28cd21415a16e061ef8f65a5400823c70d3408879562"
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
