import advent_of_code_2026
import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub fn main() -> Nil {
  advent_of_code_2026.run(part1, part2)
}

pub fn part1(input: String) -> String {
  input
  |> most_frequent_ids
  |> multiply_ids
  |> int.to_string
}

pub fn most_frequent_ids(input: String) -> List(String) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.fold(dict.new(), fn(acc, id) {
    let count = dict.get(acc, id) |> result.unwrap(0)

    dict.insert(acc, id, count + 1)
  })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.take(3)
  |> list.map(fn(item) { item.0 })
}

pub fn multiply_ids(ids: List(String)) -> Int {
  ids
  |> list.map(fn(id) {
    let assert Ok(value) = int.parse(id)
    value
  })
  |> list.fold(1, fn(acc, value) { acc * value })
}

pub fn part2(input: String) -> String {
  input
  |> least_frequent_ids
  |> multiply_ids
  |> int.to_string
}

pub fn least_frequent_ids(input: String) -> List(String) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.fold(dict.new(), fn(acc, id) {
    let count = dict.get(acc, id) |> result.unwrap(0)

    dict.insert(acc, id, count + 1)
  })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.take(3)
  |> list.map(fn(item) { item.0 })
}
