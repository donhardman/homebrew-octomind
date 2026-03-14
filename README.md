# Homebrew Octomind Tap

A Homebrew tap for [Octomind](https://github.com/muvon/octomind) - Session-based AI development assistant with MCP support.

## What is Octomind?

Octomind is a session-based AI development assistant written in Rust with:

- **Full MCP Protocol Support** - Implements the Model Context Protocol for tool integration
- **7 LLM Providers** - OpenRouter, OpenAI, Anthropic, Google, Amazon, Cloudflare, DeepSeek, and native Ollama support
- **Extensible Architecture** - Configure any agent as MCP tool via config
- **Plan-First Workflow** - Multi-step planning with validation gates
- **Semantic Code Search** - Via Octocode integration with GraphRAG
- **Persistent Memory** - Via Octobrain integration with knowledge graphs
- **Zero Provider Lock-in** - Switch providers instantly with `/model` command
- **Real-time Cost Tracking** - Track AI costs per session

## Installation

```bash
# Add the tap
brew tap muvon/octomind

# Install Octomind
brew install octomind
```

## Quick Start

```bash
# Set your API key
export OPENROUTER_API_KEY="your_key"

# Start a session
octomind session

# Or use with Ollama
ollama launch octomind --model qwen3-coder
```

## Supported Platforms

- macOS (Intel x86_64 and Apple Silicon aarch64)
- Linux (x86_64 and aarch64)

## Requirements

- macOS 10.15+ or Linux with glibc 2.17+
- API key for one of the supported LLM providers

## Updating

```bash
brew update
brew upgrade octomind
```

## Links

- [GitHub Repository](https://github.com/muvon/octomind)
- [Documentation](https://muvon.io)
- [Ollama Integration PR](https://github.com/ollama/ollama/pull/14845)

## License

Apache 2.0