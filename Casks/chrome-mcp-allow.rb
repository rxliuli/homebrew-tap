cask "chrome-mcp-allow" do
  version "0.0.3"
  sha256 "60b342edc5ee49db9243ff37f945b471ebd2dea815728a03f1a5cb9af1172852"

  url "https://github.com/rxliuli/chrome-mcp-allow/releases/download/v#{version}/ChromeMCPAllow-macos.dmg"
  name "Chrome MCP Allow"
  desc "Menu bar utility that auto-approves Chrome remote debugging prompts by client ancestry"
  homepage "https://github.com/rxliuli/chrome-mcp-allow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ChromeMCPAllow.app"

  zap trash: [
    "~/Library/Application Support/ChromeMCPAllow",
    "~/Library/Logs/ChromeMCPAllow.log",
    "~/Library/Logs/ChromeMCPAllow.log.1",
  ]
end
