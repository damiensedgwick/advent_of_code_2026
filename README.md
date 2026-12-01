# Advent of Code 2026 in Gleam

## Start a day

```sh
./aoc setup 1
# Implement the parts in src/days/day_01.gleam.
./aoc run 1 1
./aoc run 1 2
```

`setup` creates `src/days/day_01.gleam` and an empty `inputs/day_01.example.txt`. It downloads your personal input to `inputs/day_01.txt` when that file is missing. Repeat with the next day number to create its module. Running setup again keeps your edits and reuses the cached input.

Implement `part1` and `part2` in the day's module. Each takes the full input as a `String`, including its original whitespace, and returns a `String` to print.

To try an example, paste it into `inputs/day_01.example.txt` and run `./aoc run 1 1 --example`. Use `./aoc setup 1 --offline` to create the scaffold without downloading anything. You can also save your personal input to `inputs/day_01.txt` yourself.

## Set up automatic downloads

Sign in to Advent of Code, then find the `session` cookie for `adventofcode.com` in your browser's developer tools under Application or Storage → Cookies. Create `.aoc-auth` in the project root with two lines. [Advent of Code 2026](https://adventofcode.com/2026)

1. The session cookie value.
2. An email address to include in the download's User-Agent. [Advent of Code's guidance on automated requests](https://www.reddit.com/r/adventofcode/comments/z9dhtd/please_include_your_contact_info_in_the_useragent/)

Git ignores `.aoc-auth` and the `inputs/` directory. [Advent of Code's input sharing guidance](https://adventofcode.com/2026/about)

## Development

The CLI uses Bash, Gleam on Erlang, and curl for downloads.

```sh
gleam test
gleam format --check src test
```
