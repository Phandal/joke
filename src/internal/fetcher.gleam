import gleam/dynamic/decode
import gleam/http/request
import gleam/http/response.{type Response}
import gleam/httpc
import gleam/json
import gleam/result
import gleam/uri
import internal/core.{type Joke, Joke}

pub type Fetcher =
  fn(uri.Uri) -> Result(Joke, String)

pub fn joke_decoder() -> decode.Decoder(Joke) {
  use id <- decode.field("id", decode.string)
  use value <- decode.field("value", decode.string)
  decode.success(Joke(id:, value:))
}

pub fn parse_http_body(body: String) -> Result(Joke, String) {
  json.parse(body, joke_decoder())
  |> result.replace_error("failed to decode body")
}

pub fn http(url: uri.Uri) -> Result(Joke, String) {
  case send_request_from_url(url) {
    Ok(resp) -> parse_http_body(resp.body)
    Error(e) -> Error(e)
  }
}

fn send_request_from_url(url: uri.Uri) -> Result(Response(String), String) {
  case request.from_uri(url) {
    Ok(req) ->
      case httpc.send(req) {
        Ok(resp) -> Ok(resp)
        Error(e) -> Error(map_httpc_error(e))
      }
    Error(Nil) -> Error("could not parse url")
  }
}

fn map_httpc_error(e: httpc.HttpError) -> String {
  case e {
    httpc.InvalidUtf8Response -> "Invalid Response"
    httpc.ResponseTimeout -> "timeout"
    httpc.FailedToConnect(ip4, _) ->
      case ip4 {
        httpc.Posix(_) -> "failed to connect"
        httpc.TlsAlert(_, detail) -> detail
      }
  }
}
