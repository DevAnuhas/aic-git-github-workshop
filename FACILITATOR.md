# Facilitator repository setup

## Before students arrive

1. Confirm the repository is public and the default branch is `main`.
2. Invite one nominated GitHub account from each of the eight groups with write access.
3. Protect `main`:
   - Require a pull request before merging.
   - Require one approving review.
   - Do not require branches to be up to date before merging.
   - Do not dismiss approvals after new commits.
   - Disable force pushes and branch deletion.
4. Enable **merge commits** and disable squash/rebase choices for the session.
5. Add an annotated tag named `workshop-start` to the prepared commit.
6. Test a public clone on one clean Windows lab computer.
7. Run `powershell -ExecutionPolicy Bypass -File scripts/preflight.ps1`.

## Activity control

- Task 1 is complete only when both paired PRs merge.
- Release Task 2 verbally after checking both PRs.
- Odd pairs merge Crew A's Task 2 PR first; even pairs merge Crew B's first.
- Move both paired groups to the blocked PR workstation for conflict resolution.
- The reviewing crew must verify that the final sentence preserves both requirements.

On the blocked branch, use an explicit merge pull so a fresh Git installation does not stop at the divergent-branch preference prompt:

```bash
git pull --no-rebase origin main
```

## Expected conflict resolution

```html
<p id="release-status">Release status: Launch approved for 22 August at 11:45 AM in Cloud I - Demo link ready</p>
```

## Recovery

- Wrong directory: `pwd`, then `cd` to the repository.
- Wrong branch: commit or stash unfinished work, then `git switch BRANCH`.
- Rejected push: confirm the student is on the nominated collaborator account and pushing the assigned branch.
- Dirty start for Task 2: finish or stash Task 1 work before switching.
- Accidental edit on `main`: create the assigned branch immediately; the uncommitted edit follows to the new branch.
- Broken pair directory: compare against another pair directory or the `workshop-start` tag.

Never repair a student machine with `git reset --hard` during the workshop.
