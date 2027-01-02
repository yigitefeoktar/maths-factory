# Scout: scout by claude-opus-5-5

Outcome: scouted. Status: untried.

## Rounds

- Round 1: Added mo-487169 (priority 7: obscurity 3, small 2, speed 2, penalty 0). joro asked on MathOverflow (2025-02-04; 116 views, no answers or comments) about a(0)=0, a(1)=1, a(n)=(n-1)a(n-1)+a(n-2) (A001040). Conjecture 1 says its period mod N is N or 2N. Conjecture 2 says the period of b(n)=a(2n) mod N is N when N is odd. Freshness: Left to Solve (statements and proofs 404, id not in the statements tree), agentic-conjectures (404), aiXiv (no hit for 487169 or A001040), GitHub code search (6 phrasings, nothing relevant) and web searches found nothing. The nearest paper, Banderier-Luca arXiv:1903.01986, studies a different sequence. Probe: experiments/mo-487169/claude/probe.py confirms both conjectures for every N <= 2000 (an earlier run went to 4000). I also found short informal proofs of both, which are not in Lean. For C1, any period p has p*a(1) = 0 mod N, and the reflection lemma a(N+n) = a(N-n) (mod N), proved by two-step induction, gives a(m+2N) = a(m). For C2, the proof reduces to an odd prime power q^e and uses a three-term recurrence for b, expanded at p = q^(e-1). Details and a suggested Lean route are in problems/mo-487169/notes/claude.md.

## Dropped leads

- OEIS: the default and extra `tools/oeis_scout.py` queries ("Apparently", "It seems", "Is there", "Are there", `keyword:tabl`) gave about 400 candidates. Nearly all were already handled by earlier scouts here, are in the Left to Solve statements tree (66,059 files on 2027-01-02), or are hard: primes, asymptotics, or "the sequence is finite".
  - A374258 is already proved on its OEIS page (Max Alekseyev, 2024). The scout tool does not flag it because the comment says "Proof of the conjecture", which its resolved-filter regex misses.
  - A386832 is proved (Kevin Ryde). A355151 (Hanna-style mod-2/4 claims about a compositional inverse) is part of a family being proved in bulk elsewhere and is hard to formalize. A387494 is ambiguous. A367190 is geometry.
- MathOverflow, unanswered questions tagged `oeis`: 516465 (unbounded 2-D city-building diagonal) is hard; 230714 and 498109 are reference requests. All the others are in the Left to Solve tree.
- MathOverflow, other questions:
  - 515837 (Stirling identities) has an accepted e.g.f. proof from 2026-10-20.
  - 513368 (powers-of-2 determinant) is settled in the comments (McKay's greedy argument; Cigler's preprint).
  - 516274 is trivial (z = x+1, w = y-1).
  - 513340 (Fibonacci-sum determinant) is popular (39 votes) and needs a structural proof.
- Pitfall for the next scout: in the Stack Exchange API, `/search/advanced?answers=0` means *at least* 0 answers, not *no* answers. Use `/questions/unanswered` or `/questions/no-answers`, and recheck `answer_count` on each question.

## Automatic checks

none

Lean decides about the proof. The statement is checked by the factory's reviewer from another model family.

## Next

Screen mo-487169. First write Statement.lean, with a defined by the recurrence a(n+2) = (n+1)a(n+1) + a(n), b n = a (2n), and "least period" stated as IsLeast of {p | 0 < p ∧ ∀ n, a (n+p) ≡ a n [MOD N]}, plus small `example` checks. Then formalize Conjecture 1 with the reflection lemma; it is the shortest route. Conjecture 2 follows with the prime-power argument in the notes.
