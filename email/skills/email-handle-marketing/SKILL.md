---
name: email-handle-marketing
description: Framework procedure for emails that triage has classed as marketing. Moves them to the environment's marketing folder and keeps the unsubscribe list for the digest. Run through an environment's binding, never on its own.
---

# Handle marketing email (framework)

This is the shared procedure. It names no folder, sender or number of days.
Those come from the environment's rules file, `domains/email/rules/marketing.md`,
whose sections are referred to here as R1 to R6.

Read `framework/principles.md`, the environment's `CLAUDE.md`,
`shared/systems.md` and the rules file before acting.

This skill does not scan the Inbox. Triage does that and hands marketing over.

## What marketing is

An email whose purpose is to get the owner to buy, book, attend, upgrade,
renew early or engage with a business or brand: sales and promotions, coupons,
product or feature announcements, loyalty and rewards offers, event and ticket
promotions, "we miss you" mail, brand storytelling from a seller.

Then apply the environment's own lines:

1. R2 adds kinds of mail that are marketing here.
2. R3 removes kinds of mail that are handled another way here, and says
   where each goes. Hand those back to triage for that route.
3. R4 names the senders the owner has ruled on. A ruling on a sender is
   applied exactly as written and no further.

How to judge, in every environment:

1. Judge the email, not the sender. Any organization can send marketing, and
   the same organization's records, bills, required notices and security
   notices are not marketing.
2. An email that mixes a real record or a required notice with promotion is
   not marketing.
3. Editorial content the owner subscribed to read is not marketing. A single
   edition that is entirely offers is marketing for that edition.
4. No sender is kept in the Inbox unless R3 or R4 says so.
5. In doubt, leave it in the Inbox and log it under "Needs a ruling". Never
   guess toward marketing.

## What to do

1. Move each marketing email to the folder in R1. Find the folder by name and
   confirm its parent is the one R1 gives.
2. Never delete here. Removal is done by the maintenance skill from the
   retention row R1 points to.
3. Never unsubscribe, never click a link in the email, never reply.
4. Keep to the move limits in `shared/limits.md`: the number of messages per
   call, and calls sent one at a time.
5. Do the steps in R6, if any.

## The unsubscribe list

The owner unsubscribes. This skill says where it is worth doing.

1. After moving, look at what the marketing folder holds, which is the
   retention period.
2. List every sender with at least the number of emails in R5, most first:
   sender name, count, the span of days, and how many are marked read. A
   sender whose mail is never read is the strongest candidate.
3. Group by the sending organization, not by exact address.
4. Leave out senders the R4 file lists as kept or as already unsubscribed. A
   sender the owner unsubscribed from that still sends after two weeks is
   listed again, marked "still sending".
5. Hand the list to the run log. The digest shows it on the day in R5, and on
   any day the owner asks.

## What to log

Hand these back to the run, for the run log:

1. Moved to the marketing folder: the count, and the count per sender for any
   sender at or above the R5 number.
2. Needs a ruling: anything left in the Inbox because it was unclear.
3. The unsubscribe list.

Sender names, subjects and counts only.

## When the owner gives a ruling

Write it into the rules file, in R2, R3 or the R4 file, with its decision
number. Do not change this framework skill for a ruling. Change this skill
only when the procedure itself should change in every environment, and then
in the framework repository, not in an environment's copy.
