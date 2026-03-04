import gleam/option.{type Option, None, Some}

pub type Command {
  Random(Option(String))
  ById(String)
}

pub fn command(args: List(String)) -> Result(Command, Nil) {
  case args {
    ["--id", id] -> Ok(ById(id))
    ["--category", category] -> Ok(Random(Some(category)))
    [] -> Ok(Random(None))
    _ -> Error(Nil)
  }
}

pub type Joke {
  Joke(id: String, value: String)
}
