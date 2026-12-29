# Review of OEIS A391734

## Round 1 — source comparison

Compared the draft with [A391734](https://oeis.org/A391734), [A002110](https://oeis.org/A002110), [A079276](https://oeis.org/A079276), and [A245458](https://oeis.org/A245458).

- The formula quantifies over natural indices starting at 3, matching A391734. Its definition uses the primorial at index n − 1 times the lifted inverse at index n.
- Mathlib indexes the primes from 0. The draft's subtraction of 1 gives the one-based prime index used by OEIS. The product over the first m zero-based indices gives A002110(m), including the empty product at m = 0. The other three sequences start at 1.
- The primes in the preceding primorial are all smaller than the prime used as the modulus. Their product is therefore invertible, and the canonical residue of its inverse has the same value as the lift in OEIS.
- A245458 adds 2 to the factorial before reducing modulo the primorial. The factorial argument uses exact natural-number subtraction because every prime is at least 2. From n = 3 onward the numerator is 2 modulo 3 and the primorial is divisible by 3, so the remainder is positive as specified by OEIS. The first two remainders are 1 and 3.
- A391734 is positive since both the primorial and the lifted inverse are positive. Consequently, subtracting 2 in the natural numbers gives the same equality as subtracting 2 in the integers, including when the minuend is below 2.

Lean built MathsFactory.OeisA391734.Statement, including its opening-term checks. Lake printed a module-system suggestion for the Mathlib import and completed successfully. The lock tool confirmed the build and recorded the reviewed statement hash.
