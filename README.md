# claude-email-processing

A framework of Claude skills for processing an email inbox: triage each new
email into one category, hand it to the skill for that category, log what was
done, and report it in a daily digest.

The framework holds behavior only. The rules of any one mailbox are kept
apart from it, so the same framework can run in several environments, for
example a personal mailbox and a work mailbox, each with its own rules.

## The two layers

| # | Layer | Holds | Lives in | Same in every environment |
|---|---|---|---|---|
| 1 | Framework | How a skill behaves: its steps, its safety floors, what it logs, how it asks for a ruling | This repository | Yes |
| 2 | Rules | What is true in one environment: categories, folders, destinations, retention, sender lists, rulings, ledgers, run logs | That environment's own repository | No |

The test for where a line belongs: would it still be true in another
mailbox? If yes, it is framework. If it names a folder, a sender, a number of
days, a system or a ruling, it is a rule.

## What never goes in this repository

1. Rules, rulings, sender names, folder ids or addresses from any environment.
2. Mail data of any kind: ledgers, run logs, subjects.
3. Anything belonging to an employer or to a named person.

## How an environment uses it

1. The environment's repository holds a read-only copy of this one in a
   folder named `framework/`, taken at one released version. `framework/VERSION`
   says which. That is the pin.
2. Each working skill in the environment is a short binding: it names the
   framework skill to follow and the rules file to apply. See
   `email/templates/binding.md`.
3. Runs read only the environment's own repository, so a scheduled run costs
   nothing extra and cannot fail because this repository is out of reach.
4. `framework/` is never edited in place. A behavior change is made here,
   released, and then taken up by each environment.

`CONTRACT.md` lists what an environment's repository must provide and how to
start a new one. `principles.md` lists the floors every skill keeps whatever
the rules say.

## Changing behavior

1. Change the framework skill here. Add a line to `CHANGELOG.md`. Raise
   `VERSION` and tag the commit `vX.Y.Z`.
2. In each environment, run `tools/sync.sh` to replace `framework/` with the
   new version, read the changelog lines between the two versions, adjust the
   rules files if the changelog says a slot was added or renamed, and commit.
3. Until an environment does step 2 it keeps running the version it has.
   Nothing changes under an unattended run.

Version numbers: the third number for wording that does not change behavior,
the second for a behavior change that needs no change to rules files, the
first when a rules file must change to stay valid.

## Changing rules

A rule change is made in the environment's own repository and nowhere else.
It never needs a framework release.

## Bringing a release into an environment

```
tools/sync.sh https://github.com/fossumar/claude-email-processing v0.1.0 /path/to/environment-repository
```

If an environment cannot reach this repository, give the script a local copy
of it as the source instead of the address. The pin and the changelog work
the same way.

## Layout

```
VERSION                 the released version
CHANGELOG.md            one line per change, newest first
CONTRACT.md             what an environment's repository must provide
principles.md           the floors every skill keeps, whatever the rules say
email/
  skills/               one folder per framework skill
  templates/
    binding.md          the short skill an environment saves for each framework skill
    rules/              one blank rules file per skill, for a new environment
tools/
  sync.sh               copy a released version into an environment's framework/ folder
```

## Status

| # | Framework skill | State |
|---|---|---|
| 1 | `email-handle-marketing` | Released in 0.1.0. Not yet run from this framework. |
| 2 | Triage, records, alerts, newsletters, phishing, folder maintenance, digest | Planned. Added one at a time. |

## Using and contributing

Released under the MIT License. See `LICENSE`. You are welcome to copy this
work and change it for your own use in your own repository.

Contributions are not being accepted at this time. Pull requests will be
closed without review.
