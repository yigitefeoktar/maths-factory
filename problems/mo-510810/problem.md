---
id: mo-510810
title: Does a simple save/bump rule always give one cycle of length m^3 on (Z/mZ)^3?
kind: open
status: promising
priority: 5
score_obscurity: 2
score_small: 1
score_speed: 2
score_penalty: 0
source: MathOverflow 510810
source_url: https://mathoverflow.net/questions/510810/does-this-rule-always-produce-a-cycle-of-length-m3
upstream:
upstream_theorem:
lean_module: MathsFactory.Mo510810
answer:
statement: locked
statement_sha256: 8ca8ca5295c43431761d1a1c760c7f8b351c151077d93555b519be01f32e93d5
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-31
---
# Does a simple save/bump rule always give one cycle of length m^3 on (Z/mZ)^3?

## The problem in plain English

Quoted from the question: "Work over (Z/mZ)^3. We define a rule on triples (a,b,c). At each step we drop the first entry and append either a or a+1. Thus, the next state is either (b,c,a) or (b,c,a+1). The choice will only depend on the visible pair (b,c). So, define an m x m matrix, whose cells of the form (b,c) tell us what to do with a given triple, when its last two entries are b,c. A marked cell means we're going to 'append a'. An unmarked cell means 'append a+1'. Now, for the marking rule: set h = floor(m/2), mark every cell with 0 <= b < h and h <= c < m and mark the cells (b, m-1-b) with h < b < m. If m is odd: unmark (0,h) and mark (m-1,h) instead. Define T_m by T_m(a,b,c) = (b,c,a) if (b,c) is marked, and by T_m(a,b,c) = (b,c,a+1) otherwise. This gives a permutation T_m of (Z/mZ)^3. The question is: does this simple 'rule' / permutation always give one cycle of length m^3? More concretely: starting from (0,0,0) and repeatedly applying T_m, do we visit every triple in (Z/mZ)^3 exactly once before returning to (0,0,0)?" Claim to formalize: for every m >= 1, the orbit of (0,0,0) under T_m has exactly m^3 elements (equivalently T_m is a single m^3-cycle).

## Context

Asked 2026-04-30 by Sergiu Alexandru Bîsceanu on MathOverflow (no answer, no comments when fetched); the asker checked m up to 100. T_m is a Hamiltonian cycle candidate in Knuth's shift-and-save-or-bump digraph SB(m,3) (TAOCP Pre-Fascicle 8a, Ex. 223-225; Ex. 225 [46] asks for a Hamiltonian cycle of SB(m,3) for every m>1). The EXISTENCE question was proved in Lean with a DIFFERENT rule (k=floor(m/2)+1, save when y>=k and z<k, or y=0 and z!=0, or z=1 and y>=2, with an odd-m exception): github.com/borkchop/mod6-weak-or PR #229 (merged 2026-12-26) and sciencejournal.ai. That proof does not cover this rule: experiments/mo-510810/claude/compare.py shows the two marked sets differ in size for every m=3..20 and are not related by the symmetries of SB(m,3) (translating all symbols, reversal with negation). So the question about THIS rule is still open as far as we found; the return-map method of that proof (reduce to the section x=0, then the slice y=0) is the obvious approach. Probe: experiments/mo-510810/claude/cycle.py confirms a single m^3-cycle for every m=1..60.

## Provenance

- Source: MathOverflow 510810 https://mathoverflow.net/questions/510810/does-this-rule-always-produce-a-cycle-of-length-m3
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Precise, elementary open claim (MO, 235 views, unanswered); a sibling rule was just proved by return maps, so the method should transfer; finite cases are decide-checkable.

## Status history

- 2026-12-31: added, status `untried`.
- 2026-12-31: screen (blind) by MahirApi / claude-opus-5-5: partial, status `untried` -> `promising`. Round 3 (blind screen). For every m from 2 to 80, a computer check finds that the return map of T_m to the m-point slice {(0,0,c)} follows an exact formula, in three cases: m even, m ≡ 1 mod 4, and m ≡ 3 mod 4. That map is a single m-cycle, and the times between visits to the slice add up to exactly m^3, so the claim holds for every m ≤ 80 by computation (script slicepat.py). Lean has proved the claim for m ≤ 12 in ClaudeSmall.lean, from round 2. Lean has not checked m = 13–80, and there is no general proof yet. Statement.lean is still a draft and needs another model family to review it. Nobod
- 2026-12-31: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Checked the Lean draft against MathOverflow 510810 and locked it after the statement and examples built.
