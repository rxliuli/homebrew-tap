cask "chrome-mcp-allow" do
  version "0.0.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/rxliuli/chrome-mcp-allow/releases/download/v#{version}/ChromeMCPAllow-macos.dmg"
  name "Chrome MCP Allow"
  desc "Menu bar utility that auto-approves Chrome remote debugging prompts by client ancestry"
  homepage "https://github.com/rxliuli/chrome-mcp-allow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "ChromeMCPAllow.app"

  zap trash: [
    "~/Library/Application Support/ChromeMCPAllow",
    "~/Library/Logs/ChromeMCPAllow.log",
    "~/Library/Logs/ChromeMCPAllow.log.1",
  ]
end
