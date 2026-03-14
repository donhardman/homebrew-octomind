# Homebrew Formula for Octomind (Pre-built Binary Version)
# 
# This formula uses pre-built binaries from GitHub releases.
# Much faster installation than building from source.
#
# Installation:
#   brew tap muvon/octomind
#   brew install octomind
#
# To update:
#   brew update
#   brew upgrade octomind

class Octomind < Formula
  desc "Session-based AI development assistant with MCP support, 7 LLM providers, and extensible architecture"
  homepage "https://muvon.io"
  version "0.20.0"
  license "Apache-2.0"

  # Pre-built binaries from GitHub releases
  on_macos do
    on_intel do
      url "https://github.com/muvon/octomind/releases/download/0.20.0/octomind-0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "ffec1aa87e94cf93180d2a5c0e77c089b85f76ee0c48aa4e902138de30f33efe"
    end
    on_arm do
      url "https://github.com/muvon/octomind/releases/download/0.20.0/octomind-0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "5806dfe0e81673077a8868a6a73aa72075d7d9f61ffa7f2b7a4354938b1634d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/muvon/octomind/releases/download/0.20.0/octomind-0.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db74dd24b6cd070f6f9f79a1b17773c2bd4de3398deafa2c380e03739e3d578c"
    end
    on_arm do
      url "https://github.com/muvon/octomind/releases/download/0.20.0/octomind-0.20.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56908f47b9a4c2280d9abe13a9f991e207a88f6e2c6ab1dea40390473b067600"
    end
  end

  def install
    # The tarball contains a single 'octomind' binary
    bin.install "octomind"
    
    # Install shell completions
    generate_completions_from_executable(bin/"octomind", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    # Test that octomind can be invoked
    assert_match "octomind #{version}", shell_output("#{bin}/octomind --version")
    
    # Test basic functionality
    output = shell_output("#{bin}/octomind --help")
    assert_match "Session-based AI development assistant", output
  end

  # Caveats shown after installation
  def caveats
    <<~EOS
      To get started with Octomind:
      
        # Set your API key
        export OPENROUTER_API_KEY="your_key"
        
        # Start a session
        octomind session
        
      Documentation: https://muvon.io
      GitHub: https://github.com/muvon/octomind
    EOS
  end
end