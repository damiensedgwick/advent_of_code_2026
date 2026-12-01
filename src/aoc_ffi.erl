-module(aoc_ffi).
-export([arguments/0]).

arguments() ->
    lists:map(fun unicode:characters_to_binary/1, init:get_plain_arguments()).
