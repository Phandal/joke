import argv
import gleam/io
import internal/app
import internal/core.{type Joke}
import internal/fetcher

pub fn usage() -> String {
  "usage: joke [OPTIONS]

\t--id <ID>
\t--category <CATEGORY>
  "
}

pub fn format_joke(joke: Joke) -> String {
  "ID: " <> joke.id <> "\n" <> joke.value
}

pub fn main() -> Nil {
  let message = case core.command(argv.load().arguments) {
    Ok(cmd) -> {
      case app.run(cmd, fetcher.http) {
        Ok(joke) -> format_joke(joke)
        Error(e) -> e
      }
    }
    Error(Nil) -> usage()
  }

  io.println(message)
}
