class Qaly < Formula
  desc "MCP-first Android testing tool for AI agents"
  homepage "https://qaly.dev"
  version "0.3.1-alpha.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qaly-dev/qaly/releases/download/v#{version}/qaly-aarch64-apple-darwin.tar.xz"
      sha256 "0ec7f75ca40c70e4ccfdf1ec2e48cb61b223bab31d9ff94fcc1b995f76d7f064"

      resource "daemon" do
        # TODO: update sha256 when qaly-core-releases first release is published
        url "https://github.com/qaly-dev/qaly-core-releases/releases/download/v#{version}/qaly-daemon-aarch64-apple-darwin.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000"
      end
    end

    on_intel do
      url "https://github.com/qaly-dev/qaly/releases/download/v#{version}/qaly-x86_64-apple-darwin.tar.xz"
      sha256 "23dbf4f0414716879b4487d083fd6724b994f914c71680a09b316f1989caf6c2"

      resource "daemon" do
        # TODO: update sha256 when qaly-core-releases first release is published
        url "https://github.com/qaly-dev/qaly-core-releases/releases/download/v#{version}/qaly-daemon-x86_64-apple-darwin.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/qaly-dev/qaly/releases/download/v#{version}/qaly-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "414470b432dc1858b56264b074afd322ff5be96a291e7003fdb9920ef52aa86d"

      resource "daemon" do
        # TODO: update sha256 when qaly-core-releases first release is published
        url "https://github.com/qaly-dev/qaly-core-releases/releases/download/v#{version}/qaly-daemon-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000"
      end
    end
  end

  def install
    bin.install "qaly"
    bin.install "qaly-mcp" if File.exist?("qaly-mcp")

    resource("daemon").stage do
      bin.install "qaly-daemon"
    end
  end

  test do
    system "#{bin}/qaly", "--version"
  end
end
