---
name: estimate
description: Estimate how long a piece of work takes, or how likely it is to land by a date, as a range with the basis for it. Use when the user asks for an estimate, a timeline or a finish date, asks whether a date is safe, or wants someone else's estimate checked.
---

# Estimate

First check which question is being asked. "How long will it take?" is an estimate. "How much is it worth?" is an appetite: a budget the user sets, after which the work is cut to fit (Singer, *Shape Up*). Don't answer the second with the first.

## How to build one

1. **Outside view first.** Before the details of this case, find how long similar work took: read closed tickets and merged PRs like this one from the tracker and the repo, and state that number. Starting from the details gives an anchor with little meaning (Tetlock, *Superforecasting*; Kahneman, *Thinking, Fast and Slow*). The field's base rate: surveys put 60 to 80% of software projects over budget, by about 30% on average (Jørgensen and Grimstad 2005).
2. **Break it down.** Split the work into parts, mark each as known or unknown, estimate the known ones, and add them up. Tetlock: "by breaking down the question, we can better separate the knowable and the unknowable." An unknown part gets a time-boxed spike, not a number.
3. **Give a range, then widen it.** Low, likely and high, with what each assumes. Stated ranges run narrow: when CFOs gave 80% ranges for the stock market, the result fell outside them 67% of the time (Kahneman).
4. **Run a premortem.** Kahneman, describing Gary Klein's method: "Imagine that we are a year into the future. We implemented the plan as it now exists. The outcome was a disaster." Write the most likely story of that failure. Each cause becomes a risk with an owner, a scope cut, or a wider range.
5. **Keep the numbers independent.** In one experiment, optimistic estimates led to more errors in the code (Jørgensen and Sjøberg 2001). So don't push a number down, and collect each engineer's estimate before anyone hears the date you hope for.
6. **Update small and often.** When a fact arrives, move the estimate by what that fact is worth and say what changed. Tetlock's best forecasters updated more often than the others and in smaller steps.
7. **Keep score.** When the work closes, record the actual beside the estimate. That record is the next outside view.

## What to hand back

- The range, the likely value and the date the estimate was made.
- The similar work it is based on, with links.
- The three assumptions that matter most, and what would move the number.
- What you could not measure, said plainly.
