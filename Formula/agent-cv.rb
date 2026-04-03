class AgentCv < Formula
  desc "Generate technical CVs from your local project directories using AI"
  homepage "https://agent-cv.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-cv/agent-cv/releases/download/v#{version}/agent-cv-darwin-arm64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "agent-cv-darwin-arm64" => "agent-cv"
      end
    else
      url "https://github.com/agent-cv/agent-cv/releases/download/v#{version}/agent-cv-darwin-x64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "agent-cv-darwin-x64" => "agent-cv"
      end
    end
  end

  on_linux do
    url "https://github.com/agent-cv/agent-cv/releases/download/v#{version}/agent-cv-linux-x64"
    sha256 "PLACEHOLDER"

    def install
      bin.install "agent-cv-linux-x64" => "agent-cv"
    end
  end

  test do
    assert_match "agent-cv", shell_output("#{bin}/agent-cv --help")
  end
end
