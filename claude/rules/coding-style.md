# Coding style
These apply when writing code and when reviewing it, in any language.

## Helpers (DRY: don't repeat yourself)
- Logic used 2+ times across classes goes in a shared helper class.
- Logic repeated within one class becomes a private method.
- Search the codebase first; use an existing helper instead of rewriting
  it.
- If new code would repeat existing logic, move it into a helper. If
  that's outside the issue's scope, record a follow-up instead.

## Helper files
- One file per group of shared helpers.
- Named after the entity they serve, or after what they do if they serve
  no single entity.

## Method order
- Top-down: the main flow first, in the order it runs (e.g. extract,
  validate, save), then the helpers those methods call.
- In an existing file with a different order, match it and note the
  difference as a nit, so the user can decide whether to reorder.

## Docblocks
- Every class, method and function has a full docblock to the language's
  standard.
- Linters check the format; make sure each one matches what the code
  does.
