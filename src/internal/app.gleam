import gleam/option.{None, Some}
import gleam/result
import gleam/uri
import internal/core.{type Command, type CommandResponse}
import internal/fetcher.{type Fetcher}

pub fn run(cmd: Command, fetcher: Fetcher) -> Result(CommandResponse, String) {
  case make_url(cmd) {
    Ok(url) -> fetcher(url)
    Error(Nil) -> Error("could not parse url")
  }
}

pub fn make_url(cmd: Command) -> Result(uri.Uri, Nil) {
  use baseurl <- result.try(uri.parse("https://api.chucknorris.io/jokes/"))
  case cmd {
    core.ById(id) -> {
      use path <- result.try(uri.parse(id))
      uri.merge(baseurl, path)
    }
    core.Random(Some(category)) -> {
      use path <- result.try(uri.parse("random?category=" <> category))
      uri.merge(baseurl, path)
    }
    core.Random(None) -> {
      use path <- result.try(uri.parse("random"))
      uri.merge(baseurl, path)
    }
    core.CategoryList -> {
      use path <- result.try(uri.parse("categories"))
      uri.merge(baseurl, path)
    }
  }
}
