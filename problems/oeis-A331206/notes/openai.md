# OpenAI review notes

## 2026-12-30 — Round 1, statement review

Reviewed the Claude draft against [OEIS A331206](https://oeis.org/A331206) and [OEIS A053985](https://oeis.org/A053985). The draft's use of `Nat.digits 2` and base `-2` gives the correct place values for A053985, whose input offset is 0. The set of positive natural numbers with integer divisibility matches A331206's offset 1, initial data, and divisibility test. Quantifying over the set covers every term once, and the divisor is nonzero on that set because a positive integer cannot be divisible by zero.

The conjecture in the source puts A053985(a(n)) in the numerator and a(n) in the denominator. The draft deliberately reverses them. The entry's own example gives a term 15 with A053985(15) = -5. The printed ratio is -1/3 for that term, whereas the draft's ratio is -3. Exact integer division in the draft is valid for its chosen order, but it represents a different assertion. The draft's quotation of the A053985 title also substitutes i for the source's exponent k.

Outcome: statement rejected. Under the literal-source rule, the next draft should state the printed ratio as a rational number. The published example then gives a case for a separate Lean disproof. A claim about the reciprocal would require a separately sourced or explicitly authorized formulation.

## 2026-12-30 — Round 1, review of the revised draft

Compared the revised `Statement.lean` with [OEIS A331206](https://oeis.org/A331206) and [OEIS A053985](https://oeis.org/A053985). There is no upstream Lean file. `Nat.digits 2` lists the digits from the units place upward, and `Nat.ofDigits` evaluates those digits at base `-2` in the integers. This matches A053985, including input zero. A331206 starts at index 1 and lists positive integers `a` with `A053985 a ∣ a` in the integers, as in the source's divisibility test. Quantifying over that set covers exactly the listed terms and keeps the denominator positive.

The revised `Claim` puts `A053985 a` in the numerator and `a` in the denominator, taking the quotient in `ℚ` and retaining the four values in the printed comment. The source lists 15 and gives its transformed value as −5, so its example gives a printed ratio of −1/3. That illustrates why exact rational division matters when transcribing the comment. The Lean examples also check the source values for 6, 9 and 15, membership for 15, and nonmembership for 7.

The revised draft is faithful to the printed conjecture and is suitable to lock. The plain-English section of `problem.md` quotes the printed conjecture but still describes the reciprocal as the intended claim. A later proof session can check the disproof of the literal statement.
