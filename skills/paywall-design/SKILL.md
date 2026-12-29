---
name: paywall-design
description: Design, build, or audit subscription paywalls, pricing sheets, and upgrade ramps. Use when creating post-onboarding paywalls, contextual feature gates, trial timelines, plan comparison tables, or store billing disclosures.
---

# Paywall design

Evidence-backed patterns from Mobbin's 2,995-paywall study and Jonathan Parra (Tapas Growth). Treat monetization as a lifecycle flow across the app, not an isolated popup wall.

## Four monetization touchpoints

Keep visual and offer continuity (trial badge, value anchor, chevron cue) across every entry point:

1. **Post-onboarding pay ramp.** Trigger right after a personalized plan or outcome calculation (Breathwrk; Opal replaced a generic score with personalized life-years math plus a commitment step and lifted trials from 7% to 17%).
2. **Contextual feature gates.** Open with a headline and visual tailored to the exact locked feature the user tapped (Savee).
3. **Account and settings pay ramps.** Place a low-friction upgrade card inside settings or profile screens (Slopes lifted trial starts by 25% with a direct free-week card; Cosmos).
4. **Win-back and expiry prompts.** Re-engage lapsed or expiring users with calm, concrete progress reminders (Blinkist, Headspace).

## Layout and conversion hierarchy

- **Unfold value progressively.** Multi-page paywalls (outcome, trial transparency, pricing) outperform single tall walls (Ahead, Arrow Gold). Inside a modal sheet, pin the risk-free shield line, primary CTA button, and billing disclosure in a sticky bottom dock so conversion actions remain visible above the fold on Frame 1.
- **Show a 3-step free-trial timeline and cancel FAQ.** Display `Today` (instant access), pre-renewal reminder (`Day 5`), and exact localized charge date (`Day 7`), plus an expandable "How can I cancel?" card (Blinkist lifted trial signups by 23%, cut complaints by 55%, and raised notification opt-ins from 6% to 74%).
- **Anchor trials to the annual tier.** Restricting free trials to the annual plan lifts conversion and LTV (Moonly lifted subscription conversion by 39%, revenue per 100 installs by 47%, and ARPPU by 5%).
- **Expose the upgrade gap with a comparison table.** Use a 3-column `Free` vs. `Plus` table instead of dense bullet lists (BitePal). Give plan columns at least 72dp width and allow 2-line wrapping so localized labels never clip.
- **Anchor price and personalize progress.** Break annual pricing into monthly or weekly units or compare against routine daily spend (Tide, Ahead). Show a personalized progress pill (actual user savings or milestones) when non-zero; omit it when zero.
- **Limit visible plans to one or two.** Default to Annual for LTV. Show at most two plan cards on the main view, or hide secondary tiers (such as Lifetime or Monthly) behind an inline "View all plans" toggle (Not Boring Timer, Ahead).
- **Polish the CTA deck.** Place a shield or check icon with "No commitment · Cancel anytime" directly above the primary button, write outcome-focused button text, and add a right chevron on the CTA button. Highlight the trial and savings badge clearly at the top (Tiptop lifted direct conversions by 190% via hierarchy clarity without changing price).

## Store policy and trust guardrails

- **No free-trial toggle switches.** App Store and Play review teams reject toggle-switch paywalls as misleading. Present explicit plan cards instead.
- **No fake urgency or gamified discounts.** Skip countdown timers and spin-the-wheel popups; they erode trust and train users to dismiss paywalls waiting for cheaper offers.
- **Always show mandatory store disclosures.** Every purchase screen (including onboarding paywalls) must display exact billing cadence, post-trial renewal price, cancellation path, Restore Purchases, Privacy Policy, and Terms of Use.
- **Honor cached offline entitlements.** Check both live billing state and persisted local flags (including Lifetime ownership) so paid members never see upgrade CTAs or broken management buttons offline.
- **Pair with respectful subscription care.** Read `~/.agents/skills/cancel-flows/SKILL.md` when designing subscription management or cancellation entry points.

## Completion criteria

Before shipping a paywall change, verify every item:

- Primary CTA, risk-free reassurance, and store billing disclosure render cleanly on Frame 1 without clipping at compact heights and 1.5x font scale.
- All localized strings fit comparison columns, badges, and buttons without truncation.
- Purchase and restore paths gate through legal consent only at purchase intent, and offline Lifetime/Plus states hide purchase CTAs.
- Track retention and LTV alongside trial conversion rather than optimizing raw trial clicks alone.
