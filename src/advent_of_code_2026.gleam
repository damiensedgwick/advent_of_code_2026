import gleam/bit_array
import gleam/io

pub fn main() -> Nil {
  io.println("Run ./aoc --help for day setup and part commands.")
}

pub fn run(part1: fn(String) -> String, part2: fn(String) -> String) -> Nil {
  case arguments() {
    ["1", path] -> run_part(path, part1)
    ["2", path] -> run_part(path, part2)
    _ -> fail("Pass a part number (1 or 2) and an input file.")
  }
}

fn run_part(path: String, part: fn(String) -> String) -> Nil {
  case read_file(path) {
    Ok(bytes) ->
      case bit_array.to_string(bytes) {
        Ok(input) -> io.println(part(input))
        Error(Nil) -> fail("Input must be UTF-8: " <> path)
      }
    Error(_) -> fail("Could not read input file: " <> path)
  }
}

fn fail(message: String) -> Nil {
  io.println_error(message)
  halt(1)
}

type FileError

@external(erlang, "file", "read_file")
fn read_file(path: String) -> Result(BitArray, FileError)

@external(erlang, "aoc_ffi", "arguments")
fn arguments() -> List(String)

@external(erlang, "erlang", "halt")
fn halt(status: Int) -> Nil
