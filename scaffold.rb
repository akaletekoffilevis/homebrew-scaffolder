class Scaffold < Formula
  desc "CLI universel pour generer des projets dans tous les langages"
  homepage "https://github.com/akaletekoffilevis/Scaffolder-CLI"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/akaletekoffilevis/Scaffolder-CLI/releases/download/v#{version}/scaffold-osx-x64.tar.gz"
      sha256 "94c0d95b1575223e40f97be651b7d59d8edfa900e4c4ced4e801ee9714cd1caa"
    end
    on_arm do
      url "https://github.com/akaletekoffilevis/Scaffolder-CLI/releases/download/v#{version}/scaffold-osx-arm64.tar.gz"
      sha256 "d39184ee50fe329f5df9900bbf44985c2dc5ec0d9aad91b9f69902d9f5abfe4b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/akaletekoffilevis/Scaffolder-CLI/releases/download/v#{version}/scaffold-linux-x64.tar.gz"
      sha256 "7ca6cc9cbe5e36fce3779f7c6ba66013303c311abfe5a041308b0c9ebf654e3d"
    end
  end

  def install
    bin.install "scaffold"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scaffold --version")
  end
end
