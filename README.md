# Homebrew VPN Tools

Custom Homebrew tap for VPN-related tools and utilities.

## Installation

```bash
# Using GitHub mirror (recommended)
brew tap rickoslyder/vpn-tools https://github.com/rickoslyder/homebrew-vpn-tools

# Or using Gitea (if accessible)
brew tap admin/vpn-tools https://gitea.rbnk.uk/admin/homebrew-vpn-tools.git
```

## Available Formulae

### VPN Controller Raycast Extension

A Raycast extension for controlling VPN Exit Controller.

```bash
brew install vpn-controller-raycast
```

After installation:
- Run `vpn-raycast config` to configure the extension
- Open Raycast and search for "VPN" to use the extension

## Development

To add new formulae:
1. Create a new `.rb` file in the `Formula` directory
2. Follow Homebrew formula conventions
3. Test locally with `brew install --build-from-source ./Formula/formula-name.rb`
4. Commit and push changes

## License

MIT License - see individual formula files for specific licensing.