# Assignment · Sign in with a magic link

> An example, to show what an assignment looks like. Delete it when you start.

- **To**: /developer
- **From**: orchestrator, 2030-01-07
- **Task**: T-012 (milestone M3)
- **Due**: 2030-01-21
- **Status**: to do

## What

Let people sign in with a link sent to their email, instead of a password:

1. The sign-in screen asks only for an email address.
2. The link works once and expires after 15 minutes.
3. An expired or used link explains what happened and offers to send a new one.

## Why

D-004: no passwords in the first version ("I don't want to store anyone's password", the human,
2030-01-05). It's the last piece missing for the private beta (M3).

## Done when

The human signs in on their own device with a link from their inbox, and an expired or used link shows
the right message. The tests cover the three cases.

## What the human does

- Create the account with the email service and accept its terms, with the steps from
  `/infrastructure` (T-010, by 2030-01-12).
- Put its key where the app reads it locally: never in the repository or in the chat.

## Good to know

- The email service and its settings are `/infrastructure`'s: ask there for what you need.
- The wording of the email is `/marketing`'s: leave a placeholder and say so in "How it went".
- Out of scope: signing in with other accounts.

## How it went

<Filled in by the developer: the branch, what's done, what's left, the questions.>
