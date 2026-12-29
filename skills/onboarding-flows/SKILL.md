---
name: onboarding-flows
description: Design, build, or audit mobile and web onboarding flows. Use when creating first-run setup, onboarding quizzes, personalized plan screens, permission pre-prompts, or Day-1 activation checklists.
---

# Onboarding flows

Evidence-backed patterns from Mobbin's 1,460-flow study (986 apps and websites). Optimize the first-run journey to reach the aha moment, then convert that momentum into a Day-1 habit.

## Core sequence

Follow `Signup -> Setup -> Aha Moment -> Habit`.

1. **Sell the outcome and show live product action.** Demonstrate the core loop before asking for an account or billing (Timo workflow previews, Runbuds loop animations, Alma logging a meal before signup, Superhuman outcome plus social proof). Write human, conversational microcopy (Dollar Shave Club lifted subscriptions by 5.24% with conversational quiz copy).
2. **Split dense forms into focused single-purpose steps.** Optimize for the aha moment rather than minimum screen count. The average onboarding flow runs 25 screens, and finance averages 48.1 screens. Splitting one dense form across focused steps raised Houzz conversions by 15%. Keep progress visible with step indicators and small quick wins.
3. **Personalize with multi-intent choices and style ownership.** Let users pick multiple goals or triggers instead of a single radio choice (Headspace lifted free-trial conversion by 10% with multi-select goals). Offer an early visual or theme choice so the app feels personal immediately (FocusFlight map styles).
4. **Reflect every answer back as a personalized plan.** Every quiz answer must produce a visible output before the paywall or home screen. Calculate a realistic projection such as monthly or yearly savings, an exact goal completion month and year (BitePal), tailored starter shortcuts (Brilliant), or a short milestone forecast (Speak). Keep every displayed count and badge exact to the backend creation logic so the plan screen matches what lands on Home.
5. **Pre-prompt OS permissions with a live preview.** Before calling the system permission dialog, display a realistic in-app preview card showing the exact notification or reminder and why it helps, paired with an opt-in switch (Brilliant, Centr). On Android 13+, request `POST_NOTIFICATIONS` when the user toggles reminders on instead of silently saving an enabled flag without OS permission.
6. **Segue naturally into an optional pay ramp.** Show an onboarding paywall only after the personalized plan reveal, tied directly to the user's stated goal, with a zero-guilt free exit. Skip the paywall step automatically in replay mode or when an active entitlement is present, and clamp `currentPage` whenever total step count shrinks asynchronously so step counters never overflow. Read `~/.agents/skills/paywall-design/SKILL.md` before building or editing the paywall step.
7. **Replace blank Day-1 empty states with a persistent checklist.** Seed the first-run home screen with a 3-step activation checklist and live progress indicator instead of empty placeholders or pop-up tours (Mural drove a 10% relative lift in 1-week retention; Things 3, Notion, Todoist).

## Hard guardrails

- Pair every quiz question with a concrete reflection on the plan screen or home state; delete any question that changes nothing.
- Keep replay mode non-destructive so existing user data, goals, and cosmetics stay intact.
- Size every interactive chip, toggle, and text button to at least 48dp (Android) or 44pt (iOS).
- Defer legal terms consent to purchase or cloud-sync intent rather than blocking initial local exploration.

## Completion criteria

Before finishing an onboarding change, verify every item on a clean profile (`pm clear` on Android or a fresh simulator install):

- Every step renders without clipping at compact phone height and 1.5x font scale.
- Plan-screen numbers and counts match the exact records created on Home.
- Toggling reminders on Android 13+ or iOS triggers the real OS permission prompt.
- Replay mode and active-subscriber states skip the paywall step cleanly without index overflow.
- Day-1 Home displays the activation checklist with live state updates.
