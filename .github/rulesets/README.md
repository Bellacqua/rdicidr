# Branch protection rulesets

Apply once the repository is public (or on GitHub Pro / Team; GitHub
rejects rulesets on private repos on the Free plan):

```sh
for b in devel stage; do
  gh api -X POST repos/<owner>/rdicidr/rulesets --input .github/rulesets/protect-$b.json
done
```

Each ruleset blocks direct pushes (PR required), force-pushes and deletion, and
requires the `branch-policy` check, which allows only `feature/*` and `bugfix/*`
into `devel` and only `devel` into `stage`.
