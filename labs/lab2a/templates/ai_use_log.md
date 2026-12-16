# AI use log

Team: ___

The course AI policy: AI tools may be used **when an assignment says so**, and
every use must say which tool was used, how, and **how its output was
verified**. This log is where you do that. Add one entry each time a lab
assigns AI use. The log is turned in with each module assignment.

## The protocol: writing a function with AI

Every assigned function follows the same five steps. In Lab 2A you get most of
the prompt and write part of it; in Lab 3A the prompt is given; later in the
course you get only this protocol and write the whole prompt yourselves.

1. **Specify.** Before asking anything, write down exactly what the function
   must do: its name, its inputs, its output, and the rules, including what
   happens with missing values, zeros and other awkward cases.
2. **Prompt.** Turn the specification into a prompt with these parts:
   CONTEXT (who you are, what your data look like), TASK (the function's name
   and purpose), INPUTS, OUTPUT, RULES, EXAMPLE (a tiny input and its exact
   expected output), and STYLE (which packages; comments for a beginner).
3. **Read.** Read the code with your team before running it. Every line
   should make sense; ask the AI to explain any that does not.
4. **Test.** Run it on cases where you know the right answer: the example from
   your prompt, a small made-up case for each awkward rule, and the real data.
   Compare with the reference function when the lab gives one.
5. **Log.** Record the tool, the prompt, what came back, how you tested it and
   what you changed, in this file.

## Entries

The first entry is a worked example written by the course, so you can see the
standard. It is not one of your entries.

---

### Example entry (course-written): `percent_to_proportion()`

- **Lab and task:** example only. A function that turns percents (0 to 100)
  into proportions (0 to 1).
- **Tool and date:** (the AI tool's name and version), (date).
- **Prompt (exactly as sent):**

  > I am learning R with the tidyverse. Write an R function called
  > `percent_to_proportion()` that takes one argument, `x`, a numeric vector of
  > percents between 0 and 100, and returns the same values divided by 100.
  > Missing values (NA) must stay NA. Example: `percent_to_proportion(c(0, 50, NA, 100))`
  > returns `c(0, 0.5, NA, 1)`. Use base R only. Comment every line.

- **What came back:** a two-line function, saved in
  `R/percent_to_proportion.R`.
- **How we verified it:** we ran the example from the prompt and got
  `0.0 0.5 NA 1.0`, as specified. We also checked `percent_to_proportion(25)`
  gives `0.25`.
- **What we changed:** nothing.
- **What we learned:** the example in the prompt doubled as our test.

---

### Entry 1 (Lab 2A): `county_rate()`

- **Lab and task:** Lab 2A. A function that aggregates a tract count and its
  universe to counties the right way.
- **Tool and date:** ___
- **Prompt (exactly as sent):** complete the template below, then send it.
  The first four parts are written for you. Write OUTPUT, RULES and EXAMPLE
  yourselves, from the specification in the Lab 2A handout. Be exact: the AI
  can only follow what you write.

  > **CONTEXT.** I am a student learning R with the tidyverse (dplyr). My data
  > frame has one row per census tract.
  >
  > **TASK.** Write an R function called `county_rate()` that aggregates a
  > tract-level count and its universe (denominator) to counties.
  >
  > **INPUTS.** Three arguments: `data`, a data frame with one row per tract
  > and a text column `county_geoid`; `count_col`, the name of the count
  > column, given as a text string (for example `"poverty_count"`); and
  > `universe_col`, the name of its universe column, also a text string (for
  > example `"poverty_universe"`).
  >
  > **OUTPUT.** ___
  >
  > **RULES.** ___
  >
  > **EXAMPLE.** ___
  >
  > **STYLE.** Use only dplyr functions; do not load or install other packages.
  > Keep it short. Put a comment on every step, written for a beginner.

- **What came back:** ___ (save the function in `R/county_rate.R`)
- **How we verified it:** ___ (the three checks against
  `county_rate_reference()` in the handout, and what each one showed)
- **What we changed:** ___ (edits you made, or a second prompt and why)
- **What we learned:** ___ (one sentence: what did you have to say precisely
  to get correct code?)
