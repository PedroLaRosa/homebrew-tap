class Tabsmith < Formula
  desc "IDE-style autocomplete for your terminal: dropdown menu and inline ghost text"
  homepage "https://github.com/PedroLaRosa/tabsmith"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.1/tabsmith-darwin-arm64"
      sha256 "c7511d9d84fd950c41f8e1928d83931d396e1ba4380a9820fa90646873705f96"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.1/tabsmith-darwin-x64"
      sha256 "b7cddf154edb2ad073144a1cedc4853ffc651ad5d6555f2a58ecb060b8623df1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.1/tabsmith-linux-arm64"
      sha256 "8ecb43f99fdea744223d19929876118bde5da37f398885b05710e2aae3ad3605"
    end
    on_intel do
      url "https://github.com/PedroLaRosa/tabsmith/releases/download/v1.3.1/tabsmith-linux-x64"
      sha256 "ad72da60c5da1956d745a0f4b5b97308e1c0c0daff4cfaed8c585e58b0beeda5"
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
