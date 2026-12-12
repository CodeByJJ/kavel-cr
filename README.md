# kavel_mcp (Crystal)

Kavel is a free AI video generator and AI image generator — 4K clips with sound, and images you can run without an account or a card.

`kavel_mcp` is a lightweight, zero-dependency Crystal shard for calling Kavel's hosted Streamable HTTP Model Context Protocol (MCP) endpoint at [https://www.kavel.ai/api/mcp](https://www.kavel.ai/api/mcp).

## Installation

Add the dependency to your `shard.yml`:

```yaml
dependencies:
  kavel_mcp:
    github: CodeByJJ/kavel-cr
```

Then run `shards install`.

## Usage

```crystal
require "kavel_mcp"

client = KavelMCP::Client.new
response = client.list_tools
puts response.status_code
puts response.body
```

## Creative Workflows & Browser Utilities

- Studio homepage: [https://www.kavel.ai/](https://www.kavel.ai/)
- Short pet-motion generator: [ai cat dance video](https://www.kavel.ai/video/ai-cat-dance-video)
- Hosted Streamable HTTP MCP server: [https://www.kavel.ai/api/mcp](https://www.kavel.ai/api/mcp)
- Free transparent cutout tool: [https://www.kavel.ai/free/transparent-gif-maker](https://www.kavel.ai/free/transparent-gif-maker)
- Free frame extractor: [https://www.kavel.ai/free/gif-splitter](https://www.kavel.ai/free/gif-splitter)

Try generating a quick browser clip with [ai cat dance video](https://www.kavel.ai/video/ai-cat-dance-video) or wire your Crystal CLI directly to [https://www.kavel.ai/api/mcp](https://www.kavel.ai/api/mcp).

## License

MIT — Kavel (<support@kavel.ai>)
