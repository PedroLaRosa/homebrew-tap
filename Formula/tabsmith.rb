class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.1/tabsmith-darwin-arm64"
      sha256 "5bb0bc33953737cf82de1ff3b0e996b6130e7d6e0f7942004e3e9219d006bd7c"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.1/tabsmith-darwin-x64"
      sha256 "ee8b18e126c456a80281a8002f9486ca5d13f83318dcc609f0754366cbb7de3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.1/tabsmith-linux-arm64"
      sha256 "4c226c8d0d25b490a22b701eb8d9ffcf8d78920aa11690b4862bd027c7e5c32e"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.1.1/tabsmith-linux-x64"
      sha256 "5cc84043c2c16b59990d1267dbad0b8f9818db610c5934fc9a82e0be395e5b25"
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
