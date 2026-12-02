import advent_of_code_2026
import gleam/int
import gleam/list
import gleam/string

pub fn main() -> Nil {
  advent_of_code_2026.run(part1, part2)
}

pub fn part1(input: String) -> String {
  input
  |> string.trim
  |> string.to_graphemes
  |> calculate_total_distance
  |> int.to_string
}

fn waypoint_position(waypoint: String) -> Int {
  case waypoint {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> panic as "Invalid waypoint"
  }
}

pub fn calculate_distance_to_next_waypoint(
  current_waypoint: String,
  next_waypoint: String,
) -> Int {
  let current = waypoint_position(current_waypoint)
  let next = waypoint_position(next_waypoint)
  let distance = next - current

  case distance > 0 {
    True -> distance
    False -> distance + 6
  }
}

fn calculate_total_distance(instructions: List(String)) -> Int {
  let #(_, total_distance_travelled) =
    list.fold(instructions, #("r", 0), fn(acc, next_waypoint) {
      let #(current_waypoint, total_distance) = acc

      let distance =
        calculate_distance_to_next_waypoint(current_waypoint, next_waypoint)

      #(next_waypoint, total_distance + distance)
    })

  total_distance_travelled
}

pub fn part2(input: String) -> String {
  input
  |> string.trim
  |> string.to_graphemes
  |> rearrange_instructions
  |> calculate_total_distance
  |> int.to_string
}

fn rearrange_instructions(instructions: List(String)) -> List(String) {
  let preference = ["r", "v", "b", "g", "y", "o"]

  list.flat_map(preference, fn(waypoint) {
    list.filter(instructions, fn(instruction) { instruction == waypoint })
  })
}
