class MetahubCli < Formula
  desc "Local-first typed knowledge base with CRDT sync for AI agents (CLI)"
  homepage "https://github.com/Tensorix/metahub-core"
  version "0.6.4"

  on_macos do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.4/metahub-darwin-arm64"
      sha256 "c7a45a512f4e807f86903474070089783bd367a424679b63d98987516325f8f9"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.4/metahub-darwin-x64"
      sha256 "fd4e8d6ea4bdacb781f40cce87ec8379718981a89021c74a939e8cf2402f9cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.4/metahub-linux-arm64"
      sha256 "8f91d40f034edb3ff7d7d4286de465d3ce856a5055fec8bda745230bc5159673"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.4/metahub-linux-x64"
      sha256 "89abf326746363f706485ccbecea1b70c3e0526ffb0108c3d6235965172111af"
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
