import days/day_02

pub fn part1_test() {
  assert day_02.part1("obbvb") == "16"
  assert day_02.part1("roygbv") == "11"
  assert day_02.part1("vbgyor") == "30"
  assert day_02.part1("vvvvvv") == "35"
}

pub fn part2_test() {
  assert day_02.part2("rybryb") == "32"
  assert day_02.part2("vrvbvg") == "33"
  assert day_02.part2("groovyyoyo") == "55"
  assert day_02.part2("roygbvroygbvroygbv") == "103"
}
