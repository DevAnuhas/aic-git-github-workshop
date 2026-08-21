# AIC Git & GitHub Workshop

Starter repository for **Git & GitHub: Ship Without the Panic**, a three-hour hands-on workshop for beginners at Achievers International Campus.

## Student start

1. Open Git Bash.
2. Clone this repository using the URL shown by the facilitator.
3. Enter the repository and confirm your state:

   ```bash
   git clone https://github.com/DevAnuhas/aic-git-github-workshop.git
   cd aic-git-github-workshop
   git status
   git remote -v
   ```

4. Open `docs/aic-git-github-workshop-student-activity.pdf`.
5. Work only in the pair directory and branch assigned by the facilitator.

## Workshop layout

- `activity/pair-01` through `activity/pair-04`: isolated copies of the AIC Student Hub.
- `docs/`: the student activity handout.
- `scripts/preflight.ps1`: Windows lab readiness check.
- `FACILITATOR.md`: access, protection, and rehearsal checklist.
- `CONTRIBUTING.md`: branch and pull-request rules used during the workshop.

## Safety rules

- Do not work directly on `main`.
- Run `git status` before and after every important step.
- Inspect `git diff` before staging and the GitHub diff before requesting review.
- Never commit passwords, tokens, or `.env` files.
- Do not use `git reset --hard`, force push, or delete another crew's branch.

## License

MIT License. See `LICENSE`.
