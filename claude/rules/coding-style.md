# Coding style
These apply when writing code and when reviewing it, in any language.

## Helpers (DRY: don't repeat yourself)
- Logic used 2+ times across classes (or the language's equivalent)
  goes in a shared helper class.
- Logic repeated within one class becomes a private method.
- Search the codebase first; use an existing helper instead of rewriting
  it.
- If new code would repeat existing logic, move it into a helper. If
  that's outside the task's scope, record a follow-up instead.

## Helper files
- One file per group of shared helpers.
- Named after the entity they serve, or after what they do if they serve
  no single entity.

## Function order
- Top-down: the main flow first, in the order it runs (e.g. extract,
  validate, save), then the helpers they call.
- In an existing file with a different order, match it and note the
  difference as a nit, so the user can decide whether to reorder.

## Doc comments
- Every class, method and function has a full doc comment to the
  language's standard (docblock, docstring, etc.).
- Linters check the format; make sure each one matches what the code
  does.
