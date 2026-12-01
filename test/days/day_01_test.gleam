import days/day_01
import simplifile

pub fn part1_test() {
  let filename = "inputs/day_01.example.txt"
  let assert Ok(input) = simplifile.read(filename)

  let ids = day_01.most_frequent_ids(input)
  let result = day_01.multiply_ids(ids)

  let expected = 186_276

  assert result == expected
}

pub fn part2_test() {
  let filename = "inputs/day_01.example.txt"
  let assert Ok(input) = simplifile.read(filename)

  let ids = day_01.least_frequent_ids(input)
  let result = day_01.multiply_ids(ids)

  let expected = 193_050

  assert result == expected
}
