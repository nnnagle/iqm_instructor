# Planning documents

Living reference for instructors, TAs, and future agents. These describe the
*intent* of the course; they are **not** student-facing lab instructions.

- **`GEOG415_Lab_Sequence_Instructor_Semester_Map.md`** — session-by-session
  map: for each lab, what to assume students know, what the session must
  accomplish, and what should exist when they leave. One graded deliverable per
  module.
- **`geog415_semester_rating_project_plan.md`** — the design document: the
  cumulative Community Primary Care Priority Rating project, the six-module
  architecture, the twelve-lab sequence, data sources, and the constraints on
  what the course should *not* become.
- **`syllabus_outcomes.md`** — the course-content part of the syllabus
  (learning outcomes, module questions, take-homes, main material). Check labs
  against it.

These Markdown files were converted from the original Word documents; the
`.docx` remain the authored source of record. (The planning docs' lab numbers
have been rewritten to the 1A–6B scheme below.)

When these change, the build in this repo should follow them — not the reverse.

## Decisions that override the planning docs

Made by the instructor after the documents above were written; the build
follows these where the documents disagree.

- **Lab naming:** two labs per module, named 1A, 1B, 2A, 2B, … 6B (repo folders
  `labs/lab1a` … `labs/lab6b`).
- **One lab assignment per module**, turned in at the end of the B lab. A labs
  end with a checkpoint, not a submission.
- **Rating v0.1 is need-only** (Lab 2B). The project plan's
  "need + poor access" is not used: access measures are compared against the
  rating, not included in it.
- **Module 3 follows the project plan's split:** Lab 3A = ACS margins of error,
  uncertainty maps and rating stability (light simulation); Lab 3B = one
  external outcome (CDC PLACES) with effect size, interval, t-test, power and
  multiple comparisons. The semester map's 3A/3B wording differs.
