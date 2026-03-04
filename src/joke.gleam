import argv
import gleam/io
import gleam/string
import internal/app
import internal/core.{type CommandResponse, Categories, Joke}
import internal/fetcher

pub fn usage() -> String {
  "usage: joke [OPTIONS]

\t--id <ID>
\t--category <CATEGORY>
  "
}

pub fn format_response(resp: CommandResponse) -> String {
  case resp {
    Joke(id, value) -> "ID: " <> id <> "\n" <> value
    Categories(categories) -> string.join(categories, "\n")
  }
}

pub fn main() -> Nil {
  let message = case core.command(argv.load().arguments) {
    Ok(cmd) -> {
      case app.run(cmd, fetcher.http) {
        Ok(resp) -> format_response(resp)
        Error(e) -> e
      }
    }
    Error(Nil) -> usage()
  }

  io.println(message)
}
