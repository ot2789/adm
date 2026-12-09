**Expect:** open `deploy_car`, step `Authenticate deployment`. I'm not certain of the result, so this is the real test.

- **Likely masked:** I believe the runner also masks common encodings of a secret, including base64, so the `Base64:` line may show `***`.
- **Likely leaked:** hex, reversed and spaced aren't common encodings, so those three should print the token in a readable form. Hex is two digits per character, `6d792d73...`.
- **What to point out:** masking is a text match on the exact secret, not a guarantee. A secret can still be exposed by transforming it before it is printed. That's why you never print secrets or anything derived from them.
- **Not a real secret:** this is a training value. If you ever try this with a real secret, rotate it afterwards.

This commit is only a demo. When we go on to Step 2, I'll build on this state, and I can remove these four lines first if you'd rather.
