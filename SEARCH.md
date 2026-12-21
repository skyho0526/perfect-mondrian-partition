# How the 42 rectangles were found

This note describes the search that produced the example in `PerfectMondrian/Final.lean`. The proof in
this repository does not depend on it: Lean checks the 42 rectangles directly. The note is only here for
readers who wonder where a square of side 1,366,041,600 comes from.

**Who did what.** The formulation and the three scripts in `search/` were written by a language-model
agent (OpenAI GPT-6.3 Astra, run through the Codex CLI, under an hour of wall-clock time). The submitter's
pipeline selected the open problem (from arXiv:2612.12915), ran the agent, and had the result checked
independently. The scripts
are the agent's own and are published unchanged. No human mathematician has reviewed this note or the
method. I read the scripts and re-ran them (below); I did not prove that the search is complete or that
it must succeed.

## 1. Reduction to a problem about intervals

Take the rectangle `[0,1] × [0,k]` and tile it with `k` rectangles of area 1. A tile with horizontal
extent `[s,t]` then has height `1/(t−s)`, so a tile is determined by its interval. Two tiles with
different widths can only be congruent through a 90° rotation, and that case is excluded by one more
condition (no two widths may have product `1/k` once the rectangle is rescaled to a square, which
`layout.py` checks). A rational tiling with `k` distinct widths can be scaled to
integer sides and made into a square. The 42-rectangle example comes from `k = 42`.

Tilings of this kind are the same objects as the electrical networks in the classical squared-rectangle
theory of Brooks, Smith, Stone and Tutte: the vertical lines are nodes at potential `x`, a tile is a
resistor, and the tile of width `w` carries current `1/w`, so every resistor dissipates the same power
(voltage `w` times current `1/w` equals 1). That is why the first line of `search/trip.py` says "equal
power networks". The law that the tiles ending at a vertical line have the same total height as the
tiles starting there is Kirchhoff's current law at that node:

    sum over tiles at x of 1/(x − z) = 0     (z is the other end of the tile's interval)

I have not checked whether this exact equal-power variant appears in earlier work.

## 2. The search (`search/trip.py`)

All arithmetic is exact (`fractions.Fraction`, integers).

* The search builds **three-terminal networks**: sets of intervals in which every node is balanced
  except three terminals `x0 < x1 < x2`.
* The seeds are small networks indexed by coprime integers `(u, v)`: terminals at `−uv`, `u(u+v)`,
  `v(u+v)`, each joined to a central node at 0.
* A step picks a terminal `x_i` with current imbalance `I`, adds up to two intervals joining it to the
  other terminals, and adds one interval to a new point `x_i + 1/I`, which moves the terminal and
  balances it. A network is kept only if all its interval lengths stay different.
* Each network is stored under the key (position of its middle terminal, imbalance there). The run ends
  when two stored networks can be glued so that the imbalances at the middle terminal cancel, optionally
  with extra intervals from there to the outer terminals, and the union still has all lengths different.
* The command line is `trip.py M N`. `M` bounds the integer size of the reduced terminal gaps and
  loads, and `N` the number of intervals in one network. The run used `M = 200`, `N = 30`.

In the recorded run the glue joins a network of 22 intervals and one of 18, plus two intervals from
the middle terminal to the two outer terminals. The union has **42 intervals in `[0,1]`** (the last
line of `search/expected/trip42.log`). The whole search takes
about 0.2 seconds of CPU on one core.

## 3. From intervals to a tiling (`search/layout.py`, `search/make_table.py`)

`layout.py` asserts that every interior node is balanced, then does a depth-first search over the
orders in which the tiles that start at the same vertical line can be stacked. It checks, in exact
rational arithmetic, that the tiles have no overlaps, total area `k`, and no two widths with product
`1/42`. It then multiplies by the common denominator: the square has side **1,366,041,600** and every
tile has area **44,430,229,831,680,000**. `make_table.py` divides out the common factors of the two axes
(3584 horizontally, 605 vertically) and writes the table of 42 rectangles and a sweep table of the 23
vertical lines where tiles change.

`search/compare_with_lean.py` checks that these 42 rectangles are exactly the ones in `exampleRects`
in `PerfectMondrian/Final.lean`.

## 4. Reproducing it

    sh search/reproduce.sh

It needs only Python 3, runs in a temporary directory, and takes well under a second. It re-runs the
three scripts, compares the output with `search/expected/` (apart from timing columns), and compares the
rectangles with the Lean file. On the author's machine it reproduced the recorded files exactly.

## 5. Logs of the run

`logs/` holds the records of the agent run that found the example: a readable transcript of all 43 shell
commands and 8 status messages, the raw event stream, the instruction given to the agent, its own final
report, and two model referee reports (`logs/README.md` lists them). The raw chain of thought was not
saved, so the design of the search cannot be read off the logs; they show what the agent ran, not why.

## What is not claimed

* The search is not claimed to be exhaustive, and 42 pieces or this side length is not claimed to be
  smallest.
* The search output is not the proof. The proof is the Lean development, checked by Comparator.
* The method has not been compared with other approaches, and the success of one run says nothing about
  how often such a search succeeds on other problems.
* The agent's own write-up of its search (a short report) matches the structure above, but it is the
  agent's account; this note rests on the scripts and their output.
