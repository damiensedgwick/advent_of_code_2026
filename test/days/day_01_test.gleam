import days/day_01

const example_input = "1\n2\n3\n4\n4\n5\n5\n6\n6\n"

pub fn part1_test() {
  assert day_01.part1(example_input) == "120"
}

pub fn part2_test() {
  assert day_01.part2(example_input) == "6"
}
