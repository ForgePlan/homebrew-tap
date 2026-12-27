class ForgeplanMcp < Formula
  desc "MCP server for Forgeplan — expose artifact tools via Model Context Protocol"
  homepage "https://github.com/ForgePlan/forgeplan"
  version "0.39.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.4/forgeplan-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "a9b6656fdf7ef7473c961c91da875e6a018d5ee81b682bf4daf1a576f0af544b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.4/forgeplan-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "aad834d1d14eef3e919c99df0d34c7cf039393da173cb06167f4edc4b2a68521"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.4/forgeplan-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "daec1e652dc83e7e8483c156e9f357aceae00e817f4c482fdbb94bfa0906185e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ForgePlan/forgeplan/releases/download/v0.39.4/forgeplan-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "58da45f6fe1ad5f8503299c49ad52b13d168d7cdabccb7b8730edc73eec3b77b"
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
