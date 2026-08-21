# Workshop contribution rules

## Assigned paths

| Groups | Pair directory |
|---|---|
| 1A and 1B | `activity/pair-01/` |
| 2A and 2B | `activity/pair-02/` |
| 3A and 3B | `activity/pair-03/` |
| 4A and 4B | `activity/pair-04/` |

Do not edit another pair's directory.

## Branch names

Use exactly:

```text
pair-01/crew-a/task-1
pair-01/crew-b/task-1
pair-01/crew-a/task-2
pair-01/crew-b/task-2
```

Replace `01` with the assigned pair number.

## Pull requests

- Target `main`.
- Use one focused commit unless conflict resolution creates a second commit.
- Title format: `Pair 01 Crew A - Task 1`.
- In the description, state what changed, which file changed, and how it was checked.
- Request review from the paired crew.
- Inspect the **Files changed** tab before approving.
- Delete the remote branch after merging.

## Merge order for Task 2

- Odd pairs: Crew A merges first; Crew B resolves the conflict.
- Even pairs: Crew B merges first; Crew A resolves the conflict.

The conflict must be resolved by keeping both crews' requirements in one clear release-status sentence.
