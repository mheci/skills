---
name: cancel-flows
description: Design, build, or audit subscription management, cancel flows, and churn-prevention sheets. Use when building cancellation check-in surveys, pause or downgrade offers, win-back recaps, or Click-to-Cancel compliant subscription screens.
---

# Cancel flows

Evidence-backed patterns from Mobbin and Churnkey's 393-flow study (12M cancellation sessions, 500M billing events). Respect the user's exit while matching their real reason to one fitting alternative.

## Core structure

1. **Keep cancellation one tap away on every screen.** Place subscription management where users expect it and keep a direct cancel or Store Subscriptions button visible on every step. Click-to-Cancel compliance builds trust and does not lower save rates. Never bury cancellation behind support tickets or multi-screen mazes (Adobe, ClassPass).
2. **Show a personalized, non-zero value recap.** Display concrete personal milestones the user earned (money saved, sessions logged, active streak, like Foodpanda, Wolt, Canva) instead of generic averages. Omit any metric equal to zero (never display `$0 saved`). Reassure the user that their data stays safe.
3. **Run a sharp 4-to-5-option single-select check-in survey.**
   - 86% of cancelling users answer, and every extra question drops save rate by 6.7%. Keep it to one question.
   - Use single-select radio choices only so the flow can present one matched response.
   - Omit "Other" completely. Around 20% of users click "Other" to escape, and offers matched to it convert worst.
   - Frame budget neutrally ("Doesn't fit my budget right now" rather than "Too expensive", which blames the product).
   - Frame low usage gently ("I'm taking a break" rather than "I don't use it anymore", which sounds final).
4. **Match each reason to one of the four proven retention offers.** Ranked by Churnkey durability and acceptance share:
   - **Switch or downgrade plan** (7.72% share, +7.3 months LTV, ~30% still paying at 1 year, highest durability): Offer a lower tier, annual switch, or one-time Lifetime unlock for budget reasons (Spotify, Netflix, Revolut).
   - **Pause subscription** (22.32% share, +5.5 months LTV, 16% still paying at 1 year): Cap pauses at 3 months max and display exact start and resume dates (Claude, Hers, Disney+), or guide mobile users to Google Play or Apple Subscriptions pause controls.
   - **Bounded discount** (62.49% share, +5.1 months LTV, 8.7% still paying at 1 year): Cap at 40% off for up to 3 months. Segment users so nobody can stack or re-claim cancellation coupons each cycle. Avoid 100% off because it destroys LTV.
   - **Trial reassurance or short extension** (7.47% share): Half of trial cancels happen within 3 minutes out of fear of forgetting; offer pre-renewal reminders (Duolingo) or a brief trial extension (Codecademy).
5. **Celebrate success and personalize the goodbye.** When a user leaves because they reached their goal, celebrate the win and invite a store review (Alan, Happn, Hinge). Address the user by name when known (40% read confirmation copy: Hulu, HelloFresh), confirm the exact access end date, and keep returning one tap.

## Mobile store billing guardrails

- **Prevent double-billing on Subscription-to-Lifetime switches.** On Google Play (`SUBS` vs. `INAPP`) and Apple App Store, purchasing a non-consumable Lifetime unlock does NOT cancel an active auto-renewing subscription. Whenever offering a Lifetime switch inside a cancel flow, explicitly instruct the user to cancel their old subscription in Google Play or Apple Subscriptions right below, and keep that link accessible.
- **Handle external link failures cleanly.** Show a user-facing error toast or fallback message if opening the store subscription URL fails rather than failing silently.
- **Avoid locale-sensitive string bugs.** Use `Locale.ROOT` for internal tag or key casing and never hardcode English unit suffixes (such as `"d"` for days) next to localized stat labels.

## Benchmarks and completion criteria

Target a 20% to 36% cancel save rate (fintech averages 22.3%; above 50% signals over-discounting) and 40% to 70% saved-user reactivation. Before finishing a cancel flow, verify:

- Zero metrics are hidden (no `$0` or `0` stat cards).
- Exit survey is single-select with 4 to 5 sharp options and zero "Other" option.
- Every reason maps to one tailored card, and the direct cancel or store-subscriptions button stays clickable on every state.
- Any Subscription-to-Lifetime switch clearly warns the user to cancel their recurring store subscription.
