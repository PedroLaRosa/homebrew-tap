class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.1/tabsmith-darwin-arm64"
      sha256 "85ba5b8487d4813bafbb5990d0d67934ab8b778df676e9236b474674a3a92ffd"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.1/tabsmith-darwin-x64"
      sha256 "97e76ded3d71408c30332ccb74c954e9671eac6618fd2efa9acaee01be3c7535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.1/tabsmith-linux-arm64"
      sha256 "094f5612095094746aa47d31f4c0b11297e8b8a3be4501c4ef2fb441700a18f5"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.2.1/tabsmith-linux-x64"
      sha256 "bef0a30d2d11a257902ad650d9d45dd60068e8e168dbc349021ec788cbd525da"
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
