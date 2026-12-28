class ForgeplanMcp < Formula
  desc "MCP server for Forgeplan — expose artifact tools via Model Context Protocol"
  homepage "https://github.com/ForgePlan/forgeplan"
  version "0.39.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.6/forgeplan-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "5bb64dd756d25ab08a4099621c8d1bcb4b0ed2c591c1f3db442af0657ac3e67d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.6/forgeplan-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "7406b4f2005fb95dc707f73690825658bff3eadd12a66f9dbcbe4d1b6d889cda"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.6/forgeplan-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "60fbefca7cf4096cc5474bab18c802df21ebb193d17587fd2b633b8d7dc1905c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.6/forgeplan-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "567a211a36b43e6c87556249691ee14031a8b17c1a00e7a230e55fa8df64f28a"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {
      forgeplan: [
        "fpl",
      ],
    },
    "aarch64-unknown-linux-gnu": {
      forgeplan: [
        "fpl",
      ],
    },
    "x86_64-apple-darwin":       {
      forgeplan: [
        "fpl",
      ],
    },
    "x86_64-pc-windows-gnu":     {
      "forgeplan.exe": [
        "fpl.exe",
      ],
    },
    "x86_64-unknown-linux-gnu":  {
      forgeplan: [
        "fpl",
      ],
    },
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "forgeplan-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "forgeplan-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "forgeplan-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "forgeplan-mcp"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
