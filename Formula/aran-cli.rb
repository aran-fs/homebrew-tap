class AranCli < Formula
  desc "Local cache client for Aran MetaServer (WebDAV, SMB2, NFSv3, P2P, tray)"
  homepage "https://aran.ivjn.us"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.2/aran-client-darwin-arm64", using: :nounzip
      sha256 "ff3a14a26ea0c156cf0c0403d3dbcb405458326dd2856aa661c533bc5c92a388"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.2/aran-client-darwin-amd64", using: :nounzip
      sha256 "c30f01ee36c49a4f04f6b6bdb097c6bbc15cc7496f080f583761929253d74014"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.2/aran-client-linux-arm64", using: :nounzip
      sha256 "12aa0074329731df58e2b76114fcccb3f960fc1536532eec80d81f7c5dfa5317"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.2/aran-client-linux-amd64", using: :nounzip
      sha256 "84bd801b5e19920fd8e573bdf15ddb0e33f33e85b439b9b383cbdbac34d8b58c"
    end
  end

  def install
    bin_file = Dir["aran-client-*"].first
    bin.install bin_file => "aran-cli"
    bin.install_symlink "aran-cli" => "aran-client"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aran-cli --version")
    assert_match version.to_s, shell_output("#{bin}/aran-client --version")
  end
end
