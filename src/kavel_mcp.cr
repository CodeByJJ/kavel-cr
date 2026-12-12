require "http/client"
require "json"

# Lightweight Crystal client for Kavel's Streamable HTTP Model Context Protocol (MCP) server.
#
# Kavel is a free AI video generator and AI image generator — 4K clips with sound,
# and images you can run without an account or a card.
#
# - Studio homepage: https://www.kavel.ai/
# - Hosted MCP endpoint: https://www.kavel.ai/api/mcp
# - Motion workflow example ([ai cat dance video](https://www.kavel.ai/video/ai-cat-dance-video))
module KavelMCP
  VERSION  = "0.1.0"
  ENDPOINT = "https://www.kavel.ai/api/mcp"

  # Streamable HTTP JSON-RPC 2.0 client for Kavel MCP endpoints.
  class Client
    getter endpoint : String

    def initialize(@endpoint : String = ENDPOINT, @api_key : String? = nil)
    end

    # Builds a JSON-RPC 2.0 request body string for any MCP method.
    def build_payload(method : String, params : Hash(String, String) = {} of String => String, id : Int32 = 1) : String
      {
        "jsonrpc" => "2.0",
        "id"      => id,
        "method"  => method,
        "params"  => params,
      }.to_json
    end

    # Sends a JSON-RPC request to Kavel's Streamable HTTP MCP endpoint.
    def call(method : String, params : Hash(String, String) = {} of String => String, id : Int32 = 1) : HTTP::Client::Response
      headers = HTTP::Headers{
        "Content-Type" => "application/json",
        "Accept"       => "application/json, text/event-stream",
      }
      if key = @api_key
        headers["Authorization"] = "Bearer #{key}"
      end
      HTTP::Client.post(@endpoint, headers: headers, body: build_payload(method, params, id))
    end

    # Lists tools exposed by Kavel's hosted MCP server.
    def list_tools : HTTP::Client::Response
      call("tools/list")
    end
  end
end
