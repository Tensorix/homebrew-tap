class MetahubCli < Formula
  desc "Local-first typed knowledge base with CRDT sync for AI agents (CLI)"
  homepage "https://github.com/Tensorix/metahub-core"
  version "0.6.6"

  on_macos do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.6/metahub-darwin-arm64"
      sha256 "d93bd3d90f1038e0db3a3d67fe480d6228ffbee3e958b1f8c299dabfc2738635"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.6/metahub-darwin-x64"
      sha256 "1bd8008079b7e663c1b8a7b48927a94fa9e16d6918e4f033f8217a3b04ff281b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.6/metahub-linux-arm64"
      sha256 "77bad51b4c415cda70e5a82d626beb386ec0293265f5a8b64523819a9dd21f92"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.6/metahub-linux-x64"
      sha256 "18968a99ec99d0db63c151d3e9f8f0584dd6a9fb6e2787dd75a428bc9a1046bf"
    end
  end

  def install
    # The release asset is a single self-contained binary; install it as `mh`
    # with a `metahub` alias (both bins the package.json declares).
    bin.install Dir["metahub-*"].first => "mh"
    bin.install_symlink "mh" => "metahub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mh --version")
  end
end
