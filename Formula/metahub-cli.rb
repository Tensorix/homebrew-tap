class MetahubCli < Formula
  desc "Local-first typed knowledge base with CRDT sync for AI agents (CLI)"
  homepage "https://github.com/Tensorix/metahub-core"
  version "0.6.5"

  on_macos do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.5/metahub-darwin-arm64"
      sha256 "1ab603f8c3c3d0e10fad010f1f0a828f067891c1039a8586e00618fd7fead66c"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.5/metahub-darwin-x64"
      sha256 "24c502563360565107ed042495672adbfab7d86624b5529306b34b96c8fbca8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.5/metahub-linux-arm64"
      sha256 "0258ee59bd36953f4a52940db40bd5cf36667dac949bac5db84f20be53680131"
    end
    on_intel do
      url "https://github.com/Tensorix/metahub-core/releases/download/v0.6.5/metahub-linux-x64"
      sha256 "47748ffe2ae5a7ea58dd888bdbee11ac60c2edbff3725440b57deadcd5551374"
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
