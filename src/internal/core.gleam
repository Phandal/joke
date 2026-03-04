import gleam/option.{type Option, None, Some}

pub type Command {
  Random(Option(String))
  ById(String)
  CategoryList
}

pub fn command(args: List(String)) -> Result(Command, Nil) {
  case args {
    ["--id", id] -> Ok(ById(id))
    ["--category", category] -> Ok(Random(Some(category)))
    ["--list"] -> Ok(CategoryList)
    [] -> Ok(Random(None))
    _ -> Error(Nil)
  }
}

pub type CommandResponse {
  Joke(id: String, value: String)
  Categories(List(String))
}
