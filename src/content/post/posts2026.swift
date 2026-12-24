let post17 = Post("/post/2026-06-04-progress-report", "Progress Report (June 2026)", "2026-06-04T12:00:00Z", .announcements) { """

In the last three months Swift Bitcoin has matured with a focus on cementing transaction policy, consensus rules and node behavior taking cues from the reference implementation.

# Project Updates

With Mainnet activated, all tooling set for monitoring and essential Initial Block Download (IBD) optimizations in place, the focus during this past quarter shifted to filling in the gaps necessary for a stable 1.0 release.

Performance remained a subject of improvement as well as an emphasis in protocol correctness and functional parity with the Bitcoin Core reference implementation between the areas of transaction acceptance policy (standard-ness) and consensus rules.

The public Swift API was refined and documented further, particularly in what concerns the base protocol and wallet libraries. Additionally the RPC and command line interfaces were also fine tuned. Notably the configuration format was expanded to include a consistent hierarchy of program arguments, environment variables, Swift manifest or JSON files.

Below are the most notable issues/pull requests closed in the last three months organized by focus area:

## API and configuration

- Integrate Apple's Swift Configuration package
 [#546](https://github.com/swift-bitcoin/swift-bitcoin/issues/546) [#549](https://github.com/swift-bitcoin/swift-bitcoin/pull/549)
 - Cleaned up output type solver [#540](https://github.com/swift-bitcoin/swift-bitcoin/pull/540)

## Performance and monitoring

- Recreate bitcoin core caches for block index and UTXO set [#423](https://github.com/swift-bitcoin/swift-bitcoin/issues/423)
- Switch standard metrics backend from statsd to OTel [#534](https://github.com/swift-bitcoin/swift-bitcoin/issues/534) [#537](https://github.com/swift-bitcoin/swift-bitcoin/pull/537)
- Integrate Swift System Metrics [#535](https://github.com/swift-bitcoin/swift-bitcoin/issues/535)
- Updated building guide with metrics documentation [#538](https://github.com/swift-bitcoin/swift-bitcoin/pull/538)

## Node behavior

- Track peers' best known header, chainwork and last common block. Use instead of height [#531](https://github.com/swift-bitcoin/swift-bitcoin/issues/531)
- Track peers' best header and last common ancestor block [#536](https://github.com/swift-bitcoin/swift-bitcoin/pull/536)
- Replicate Bitcoin Core logic for finding the next blocks to download from peers [#533](https://github.com/swift-bitcoin/swift-bitcoin/issues/533)
- Download blocks in parallel and from various sources during IBD [#428](https://github.com/swift-bitcoin/swift-bitcoin/issues/428) [#532](https://github.com/swift-bitcoin/swift-bitcoin/pull/532)
- Auto-connect to multiple peers [#525](https://github.com/swift-bitcoin/swift-bitcoin/issues/525) [#529](https://github.com/swift-bitcoin/swift-bitcoin/pull/529)
- Single headers sync node, except when close to the headers tip[#526](https://github.com/swift-bitcoin/swift-bitcoin/issues/526) [#527](https://github.com/swift-bitcoin/swift-bitcoin/pull/527)

## Consensus

- Missing consensus rules and limits checks [#548](https://github.com/swift-bitcoin/swift-bitcoin/pull/548)
- Full block validation logic including transactions [#137](https://github.com/swift-bitcoin/swift-bitcoin/issues/137)
- Chainwork calculation (strongest, not longest chain) [#246](https://github.com/swift-bitcoin/swift-bitcoin/issues/246)

## Policy

- Standard transaction/script resource limits    [#92](https://github.com/swift-bitcoin/swift-bitcoin/issues/92)
- Standard limits, mainly sigops [#541](https://github.com/swift-bitcoin/swift-bitcoin/pull/541)
- Output types and scriptSig standard-ness [#55](https://github.com/swift-bitcoin/swift-bitcoin/issues/55)
- Standard transaction checking [#36](https://github.com/swift-bitcoin/swift-bitcoin/issues/36)
- Implement policy via mempool pre-checks [#539](https://github.com/swift-bitcoin/swift-bitcoin/pull/539)

## Bug fixes

- Detect client channel closures (crash after outgoing peer disconnection after handshake) [#573](https://github.com/swift-bitcoin/swift-bitcoin/pull/573) [#523](https://github.com/swift-bitcoin/swift-bitcoin/pull/523)

# Plans for the remainder of the year

With the current [OpenSats](https://opensats.org) commitment ending, the goal going forward is to keep iterating over alpha releases until reaching API stability. There's still a backlog of about 65 [issues](https://github.com/swift-bitcoin/swift-bitcoin/issues) out of which 24 are reserved for potential contributors as they are tagged with _Good First Issue_. The rest will be prioritized by impact on the package's public interface, key performance bottlenecks and other issues.

There's a plan to increase the test coverage by continuing to port data driven tests from Bitcoin Core. Same goes for benchmarking. One idea still under review is to build a GUI client to explore the usability of the framework by dog-fooding. This may compensate for the general shortage of voluntary beta testers observed so far since the project started.

New developments from the Swift open source community and Apple must be taken into account as the language is still lacking in specific aspects of system's development, namely: `OutputSpan` support, _new_ Codable and more. In the meantime we intend to increase adoption of cutting edge language features like `~Copyable` `~Escapable`, Inline Arrays, C++ interoperability annotations, …

Project's kanban board outlining the current commitment [here](https://github.com/orgs/swift-bitcoin/projects/3).
""" }

let post16 = Post("/post/2026-03-03-progress-report", "Progress Report (March 2026)", "2026-03-03T12:00:00Z", .announcements) { """

During this past quarter daemon performance and observability have been the primary objective while also filling in important protocol functionality. 

# Project Updates

The latest development activity was primarily on three general areas:
- Activating the mainnet chain selection option, testing and fixing any additional protocol issues not identified during the testnet phase.
- Profiling and benchmarking the performance of the Initial Block Download (IBD) _as is_ for comparison after optimizations are introduced.
- Optimizing IBD and other related functionality while verifying performance increases.

On the mainnet activation front the following tasks were executed:

- Mainnet consensus chain parameters configured. [#492](https://github.com/swift-bitcoin/swift-bitcoin/issues/492) [#500](https://github.com/swift-bitcoin/swift-bitcoin/pull/500)

- Mainnet chain selection configuration and command line argument made default and honored. [#500](https://github.com/swift-bitcoin/swift-bitcoin/pull/500)

- Auto-connect to peers from seeded nodes (hard-coded). [#500](https://github.com/swift-bitcoin/swift-bitcoin/pull/500)

- Full compatibility with Bitcoin Core block file format. [#494](https://github.com/swift-bitcoin/swift-bitcoin/pull/494) [#499](https://github.com/swift-bitcoin/swift-bitcoin/pull/499)

- Temporarily accept orphan headers to allow for parallelism. [#497](https://github.com/swift-bitcoin/swift-bitcoin/issues/497) [#498](https://github.com/swift-bitcoin/swift-bitcoin/issues/498) [#501](https://github.com/swift-bitcoin/swift-bitcoin/pull/501)

For benchmarking the following tasks were carried:

- Better metrics sent to _statsd_ to monitor IBD performance using Graphite. [#465](https://github.com/swift-bitcoin/swift-bitcoin/pull/465) [#516](https://github.com/swift-bitcoin/swift-bitcoin/pull/516)

- Reindex utility (offline) and RPC command. [#476](https://github.com/swift-bitcoin/swift-bitcoin/issues/476) [#486](https://github.com/swift-bitcoin/swift-bitcoin/pull/486)

- Benchmarks for _get chain tips_ and _reindex from block files_ using continuous clock. [#496](https://github.com/swift-bitcoin/swift-bitcoin/issues/496)#issuecomment-3745714202 [#495](https://github.com/swift-bitcoin/swift-bitcoin/issues/495)

- Repeated profiling using Instruments and flame graphs to identify bottlenecks during IBD and reindex. [#465](https://github.com/swift-bitcoin/swift-bitcoin/pull/465)

- Added some performance tests to check certain operations complete under specified time limit [#522](https://github.com/swift-bitcoin/swift-bitcoin/pull/522)

Several improvements were made with direct impact on performance:

- Full in-memory block index with persistent DB backing. [#496](https://github.com/swift-bitcoin/swift-bitcoin/issues/496) [#504](https://github.com/swift-bitcoin/swift-bitcoin/pull/504)

- Full in-memory chain state with persistent DB backing. [#511](https://github.com/swift-bitcoin/swift-bitcoin/pull/511) [#512](https://github.com/swift-bitcoin/swift-bitcoin/pull/512)

- Adjustable cache facility for stored blocks. [#518](https://github.com/swift-bitcoin/swift-bitcoin/pull/518)

- Block disk storage serialization with actors and task chaining. [#517](https://github.com/swift-bitcoin/swift-bitcoin/pull/517) [#518](https://github.com/swift-bitcoin/swift-bitcoin/pull/518)

- Assume valid evaluation re-implemented and streamlined. [#514](https://github.com/swift-bitcoin/swift-bitcoin/pull/514) [#516](https://github.com/swift-bitcoin/swift-bitcoin/pull/516)

- Block index skip list with same deterministic formula as Bitcoin Core. [#515](https://github.com/swift-bitcoin/swift-bitcoin/pull/515) [#519](https://github.com/swift-bitcoin/swift-bitcoin/pull/519)

- Partial Swift Span adoption (more required `span` functionality coming in Swift 6.3+) [#475](https://github.com/swift-bitcoin/swift-bitcoin/pull/475)

- Span annotations for C interoperability with `libsecp256k1`. [#391](https://github.com/swift-bitcoin/swift-bitcoin/pull/391) [#475](https://github.com/swift-bitcoin/swift-bitcoin/pull/475)

- Partial adoption of official Swift Binary Parsing (framework still in development phase). [#390](https://github.com/swift-bitcoin/swift-bitcoin/pull/390) [#470](https://github.com/swift-bitcoin/swift-bitcoin/pull/470)

- Custom UInt256 type based on new Swift's Standard `UInt128` type. [#521](https://github.com/swift-bitcoin/swift-bitcoin/pull/521) [#522](https://github.com/swift-bitcoin/swift-bitcoin/pull/522)

Other notable additions outside of the main areas of focus:

- Miniscript DSL expanded with wrapper combination shortcuts and better test coverage. [#502](https://github.com/swift-bitcoin/swift-bitcoin/issues/502) [#503](https://github.com/swift-bitcoin/swift-bitcoin/pull/503) [#505](https://github.com/swift-bitcoin/swift-bitcoin/pull/505)

- First nteractive tutorials covering Bitcoin Crypto module. [#506](https://github.com/swift-bitcoin/swift-bitcoin/pull/506) [#509](https://github.com/swift-bitcoin/swift-bitcoin/pull/509)

- Idiomatic blockchain API. [#513](https://github.com/swift-bitcoin/swift-bitcoin/pull/513)

# Plans for the following quarter

For next quarter the goal continues to be to achieve somewhat decent mainnet performance (as close as possible to Bitcoin Core's) using the best tools available from the Swift language and ecosystem.
Additionally aim to continue to gear towards a 1.0 release with a stable well-documented API.
 
- Keep profiling IBD and re-index processes to identify slow code paths that may be optimized.
- Optimize serialization and binary parsing of key data types.
- Optimize use of space (storage) for UTXOs.
- Download both headers and blocks in parallel, simultaneously from multiple peers.
- Revisit auto-connect and handshake to improve reliability (some nodes disconnecting unexpectedly).
- Attempt to utilize fixed inline arrays and fixed-width 256-bit integers where possible (and and proven useful).
- Continue to explore the current public API and document with interactive tutorials.

Project's kanban board outlining the current commitment [here](https://github.com/orgs/swift-bitcoin/projects/3).
""" }

let post18 = Post("/post/2026-12-21-miniscript-in-swift", "Miniscript in Swift", "2026-12-21T12:00:00Z", .implementation) { """
Bitcoin Script is a small stack language, and it is unforgiving. A script that looks right can be unspendable, spendable by anyone after a timeout you didn't intend, or *malleable*: a third party can change its witness without the signers' consent. [Miniscript](https://bitcoin.sipa.be/miniscript/) ([BIP 379](https://github.com/bitcoin/bips/blob/master/bip-0379.md)) fixes this by giving a structured subset of Script a type system. Every expression has a type and a set of properties, and from those you can tell, before you lock any funds, whether a script is valid, how big its witness gets, and whether it is safe.

Our Swift Bitcoin package had a start on Miniscript: a parser and a Swift DSL that compiled expressions to Script. Over 22 commits we took it from there to a complete implementation, and then built the wallet and PSBT pieces that make it useful in practice:

- a DSL whose call sites read like Miniscript, and which rejects ill-typed expressions **at compile time**;
- a `#miniscript` macro that type-checks Miniscript source while your Swift compiles;
- malleability and sanity analysis, witness size estimates and an "Analyze" report;
- satisfaction: building the smallest safe witness;
- decoding scripts back into expressions;
- a policy compiler and lifting, ported from rust-miniscript;
- output descriptors with BIP 380 key expressions, and PSBTs that are updated, signed and finalized through Miniscript.

That came to about 9,500 lines added across 83 files, with Bitcoin Core and rust-miniscript as references throughout. Below are the parts we found most interesting, including the places where Swift pushed back.

## Ground rules

We set three rules at the start, and they shaped every decision after:

1. **The specification wins.** The code was unreleased, so whenever the public API disagreed with BIP 379 or Bitcoin Core, we changed the API.
2. **The DSL should look like Miniscript.** `and_v(v:pk(K),older(144))` should be recognizable in Swift, and we would use experimental language features if they helped.
3. **Tests come with every change, and they must stay light.** Tests run on modest machines too. Anything expensive runs only when `SWIFT_BITCOIN_EXPENSIVE_TESTS` is set.

## Step one: compare against the spec

Before adding features, we read the implementation line by line against the specification. That turned up real bugs:

- **`multi_a`** emitted an extra `OP_CHECKSIGADD` before `<k> OP_NUMEQUAL`, so it produced a different script from every other implementation.
- **`k` and `n` were encoded with `OP_1`…`OP_16` only**, so a `multi` or `thresh` with more than 16 keys or subexpressions produced a wrong script. They are now encoded minimally, and `multi` is capped at Core's 20 keys.
- **An operator-precedence slip in the `or_i` type rule** meant the two branches weren't required to have the same type.
- **The `k` property**, "no mixing of height and time locks", was flagged across the branches of an `or`, where mixing is harmless. Following the spec, it now applies only within conjunctions and `thresh` with k ≥ 2.
- **Wrapper properties:** `t:X` was considered dissatisfiable, and `d:X` was `u` outside Tapscript. Both were wrong.
- **The parser** crashed on some bad inputs and quietly truncated others.

None of these show up in a demo, and all of them would have produced scripts that differ from other wallets' or that a user can't spend.

## One set of type rules, checked twice

The core design question for a DSL is how much of Miniscript's type system to put in Swift's.

Basic types map neatly onto protocols: `ExpB`, `ExpK`, `ExpV` and `ExpW`. Properties become marker protocols: `ModZ`, `ModO`, `ModN`, `ModD` and `ModU`. Fragment requirements become generic constraints. For example, `s:X` needs `X: ExpB & ModO`, so this doesn't compile:

```swift
S∶Zero()   // error: `0` is not `o`
```

Some rules don't fit, though. `and_v(X,Y)` is `o` if *X is z and Y is o*, **or** if *X is o and Y is z*. Swift allows only one conditional conformance per protocol, so the type can declare one of the conditions, never both.

We settled on a hybrid:

- **Compile-time markers are conservative.** An expression never claims a property it doesn't have.
- **Every expression also reports its full type at run time**, through `properties`, and that comes from the *same* rules the string parser uses. There is one implementation of the type system, in `MiniscriptProperties`, shared by the DSL and the parser.
- **Where only a disjunctive rule applies**, `VerifiedO`, `VerifiedN` and `VerifiedD` check the property when the expression is built, then provide the marker:

```swift
// and_v(v:pk(key),0) is `o` because `v:pk(key)` is `o` and `0` is `z`.
let exp = P2WSH.miniscript(AndB(PK(key1), S∶(try VerifiedO(AndV(V∶PK(key2), Zero())))))
```

The `k` property depends on the timelock *values*, so it can only be checked at run time. That's no loss, because `properties` is always the complete answer.

### The script context is a type

Miniscript is defined for two contexts, and they differ:

| | P2WSH | Tapscript |
| --- | --- | --- |
| Keys | 33-byte compressed | 32-byte x-only |
| `multi` | ✓ | — |
| `multi_a` | — | ✓ |
| `d:X` has `u` | — | ✓ |

Every DSL expression carries its context as an associated type, and combinators require their arguments to share it. So `multi` simply doesn't exist in a Tapscript expression, and keys are encoded for the context automatically. Leaves infer the context from the rest of the expression, or you name it once:

```swift
let a = AndV(V∶Tapscript.PK(key1), OrD(PK(key2), Older(12960)))
let b = Tapscript.miniscript(AndV(V∶PK(key1), OrD(PK(key2), Older(12960))))
```

### Making it read like Miniscript

Miniscript writes wrappers with a colon: `v:pk(K)`. Swift won't let `:` be an operator, and the stand-ins we tried first, `~` and then `¦`, looked nothing like it. The answer is **`∶`, U+2236 RATIO**, which Swift accepts as an operator character and which reads as a colon:

```swift
let exp = P2WSH.miniscript(AndOr(PK(key1), OrI(AndV(V∶PKH(key2), Hash160(paymentHash)), Older(1008)), PK(key3)))
// andor(pk(K1),or_i(and_v(v:pkh(K2),hash160(H)),older(1008)),pk(K3))
```

Combined wrappers are single names, so `SC∶PK_K(key)` is `sc:pk_k(key)`. A code generator writes them, and it derives each combination's constraints from the wrapper type rules. Combinations that can never type-check, such as `sv:`, aren't generated at all.

## `thresh`, and where Swift said no

`thresh(k,X1,…,Xn)` was the hardest fragment to express. `X1` must be `Bdu`, every other subexpression `Wdu`, and **all of them must share a script context**. Parameter packs look made for this:

```swift
func Thresh<First: ExpB & ModD & ModU, each Rest: ExpW & ModD & ModU>(
    _ k: Int, _ first: First, _ rest: repeat each Rest
) where repeat (each Rest).Context == First.Context
```

The last line is a *same-element requirement*, and it needs the experimental feature `SameElementRequirements`. Release compilers refuse it outright: "cannot be enabled in production compiler". A pack without that requirement would let a P2WSH subexpression into a Tapscript `thresh` unless we checked at run time, and the whole point was checking at compile time.

So we did two things:

1. **Generated overloads** for 1 to 20 subexpressions, each with `Xi.Context == X1.Context` requirements, so `Thresh(2, PK(k1), S∶PK(k2), SLN∶Older(144))` reads exactly like Miniscript.
2. **A result builder** for longer lists and for loops, with the context threaded through as a generic parameter:

```swift
let exp = Tapscript.miniscript(Thresh(3) {
    PK(key1)
    for key in cosigners { S∶PK(key) }
    SLN∶Older(144)
})
```

Result builders have a poor reputation for error messages: a single wrong line often comes out as "cannot convert closure". We added `@available(*, unavailable, message:)` overloads that match only wrongly typed lines. Swift picks them as a last resort and then reports their message, for example *"every thresh subexpression after the first must be of type W: wrap it with s: or a:, as in S∶PK(key)"*.

We also wrote up the parameter-pack design in the docs, as it would look if the feature ever reaches release compilers. It would replace 20 overloads with one function and make the types flat.

## A macro that type-checks Miniscript source

Sometimes you already have the Miniscript string. `#miniscript` type-checks it **at compile time** and expands it into the DSL expression you'd have written by hand:

```swift
let exp = #miniscript("and_v(v:pk(\\(key1)),or_d(pk(\\(key2)),older(12960)))")
#expect(exp is AndV<V_<PK<P2WSH>>, OrD<PK<P2WSH>, Older<P2WSH>>>)
```

An invalid expression becomes a compiler error that names the problem, such as "'multi' isn't available in this script context". Where an expression is valid only through a disjunctive rule, the expansion inserts the right `VerifiedX` wrapper. It can't fail at run time, because the macro already checked it.

To make this possible, we moved the parser's AST, type rules and errors into `BitcoinMiniscriptCore`, a target with no dependencies that both the library and the compiler plugin use. So the macro and the run-time parser share the same rules. With `checkSanity: true` the macro also *warns* about malleability, missing signatures, timelock mixing and repeated keys.

## Safe, not just valid

A valid Miniscript can still be a bad spending policy. We added the specification's malleability properties: `s`, `f` and `e`, and non-malleability `m`. On top of them we added Bitcoin Core's `IsSane` checks. Each problem is reported as a `SanityIssue`:

- the expression must be non-malleable;
- every satisfaction must need a signature;
- timelocks must not mix, and no key may appear twice;
- the context's resource limits must hold: script size, P2WSH's 201 operations and 100 witness elements, and the stack limit of 1,000 elements.

```swift
let exp = P2WSH.miniscript(OrI(PK(key1), Older(144)))
#expect(exp.sanityIssues == [.noSignatureRequired]) // anyone can spend after 144 blocks
```

Worst-case costs follow Bitcoin Core: witness elements, serialized witness bytes (as in `CalcWitnessSize`), stack peak and executed operations. Together they give the same kind of report as the Miniscript site's *Analyze* button:

```
Script: 42 bytes
Satisfaction: 2 elements, 75 bytes; stack 2; 5 operations
Dissatisfaction: 2 elements, 3 bytes; stack 2; 5 operations
Not sane: noSignatureRequired
[Bdemk] or_i
  [Bondusemk] c:
    [Kondusemk] pk_k(…)
  [Bzfmk] older(144)
```

We checked all of this against Bitcoin Core's Miniscript test vectors.

## Deep expressions and small stacks

Resource limits allow expressions thousands of levels deep in Tapscript. Swift test and concurrency threads have 512 KB stacks, and recursive parsing, type-checking, compiling and even *deallocating* such a tree overflowed them.

So every one of those passes became iterative, with explicit stacks instead of recursion. Deallocation was the subtle one: a deep indirect enum frees itself recursively unless you take it apart by hand. Getting the teardown right took care with Swift's ownership rules (`consume`), because an implicit release in the wrong place brings the recursion back.

The policy compiler had a version of the same problem. Its per-node function had grown to about 6 KB of stack frame, because of all its cases in one body. Splitting each case into its own `@inline(never)` function and walking subproblems iteratively fixed it.

An opt-in stress test now builds a 200,000-level Tapscript expression.

## Satisfaction and decoding

`satisfaction(using:allowMalleable:)` builds the witness that spends an expression. It uses Bitcoin Core's `ProduceInput` algorithm: of the ways to satisfy each subexpression with what is available, it keeps the non-malleable ones, then the smallest.

```swift
let miniscript = try Miniscript("or_d(pk(\\(key1Hex)),and_v(v:pk(\\(key2Hex)),older(144)))")
let satisfier = Satisfier(signatures: [key2: signature2], sequence: 144)
let satisfaction = try miniscript.satisfaction(using: satisfier)
```

The tests don't just compare witnesses. They **spend real P2WSH outputs** and run the package's own script interpreter with standard flags, over Bitcoin Core's vectors as well.

Decoding goes the other way: `Miniscript(decoding:context:keys:)` reads a script backwards into an expression, and accepts only canonical encodings. A `pkh` script holds only a key hash, so you pass candidate keys. Alternatively, `allowRawKeyHashes` gives rust-miniscript's `expr_raw_pkh(H)` extension, which descriptors and the macro reject.

## Policies and lifting

Writing Miniscript by hand means choosing between fragments with the same meaning but different costs. The policy language states only *what* must be true, with optional probabilities. We ported rust-miniscript's compiler to find the cheapest non-malleable expression, and checked it against rust's own test outputs and costs:

```swift
let policy = try Policy("or(99@pk(\\(key1Hex)),1@and(pk(\\(key2Hex)),older(144)))")
let miniscript = try policy.compile()
// or_d(pk(K1),and_v(v:pkh(K2),older(144)))
```

Lifting goes the other way. It turns any Miniscript into a semantic policy, which you can normalize, compare and query:

```swift
let lifted = try Miniscript("andor(pk(\\(key1Hex)),older(144),pk(\\(key2Hex)))").lifted()
#expect(lifted.minimumKeys == 1)
#expect(lifted.at(sequence: 10).description == "pk(\\(key2Hex))") // before 144 blocks, only key2
```

## From expressions to wallets: descriptors and PSBTs

A Miniscript library matters once a wallet can use it, so we kept going:

- **Descriptors.** These cover `wsh()`, `tr()` with script trees, `pk`, `pkh`, `wpkh`, `multi`, `addr`, `raw` and `rawtr`, with BIP 380 checksums. Keys are full BIP 380 key expressions: hex and WIF keys, xpub/xprv with derivation steps and wildcards, key origins, and BIP 389 multipath tuples. Ranged descriptors derive at an index. We tested them with the BIP 380, 382, 386 and 389 vectors and the BIP 44, 84 and 86 reference addresses.
- **PSBTs.** We added the BIP 371 Taproot fields, and an updater that fills inputs and outputs from a descriptor. The signer covers any witness script and both Taproot spend paths. The finalizer decodes each script as Miniscript and satisfies it, as rust-miniscript's does, and it uses the key path when it can, otherwise the cheapest leaf.

```swift
let descriptor = try Descriptor(parsing: "wsh(and_v(v:pk(\\(xprv1)/0/*),or_d(pk(\\(xpub2)/0/*),older(144))))").derived(at: 4)
try psbt.update(input: 0, with: descriptor)
try psbt.sign(input: 0, using: descriptor.keys[0].secretKey!)
let incomplete = psbt.finalize() // [0: .satisfaction(.unavailable)] before 144 blocks, without the second key
```

## Bugs we found below Miniscript

Using the stack end to end exposed problems underneath Miniscript that no Miniscript test would have found:

- **Default-sighash Schnorr signatures were serialized as 65 bytes ending in `0x00`.** BIP 341 rejects that encoding, and the package's validator wrongly accepted it, so its own signer and verifier agreed with each other and with nobody else. The Taproot PSBT round trip caught it. We checked the fix against Bitcoin Core's `CheckSchnorrSignature` and `CreateSchnorrSig`: 64 bytes for the default, and rejection of explicit `0x00` and of undefined hash types.
- **`SIGHASH_SINGLE` without a matching output** reached a `precondition` in the Taproot sighash code. That means a crafted transaction could crash validation. It is now a script failure, as in Core.
- **The bundled Core Taproot vectors were an 84-case subset**, and none of them used an explicit `0x00` or an undefined hash type. That explains how the Schnorr bug went unnoticed.

One fix had a side effect: a signet test pinned a mined nonce, and the block now held the shorter, correct signature. We re-mined it.

## Lessons

- **Read the spec before writing features.** The spec comparison at the start found more user-facing bugs than any feature work.
- **Put one implementation of the rules behind several front ends.** The DSL, parser, macro, decoder and compiler share one type system. That's why the compile-time checks can be conservative without ever being wrong.
- **Swift's type system goes further than you'd expect, and its limits are specific.** Protocols, conditional conformances, context associated types, result builders and macros cover nearly all of Miniscript. What's missing is precise: a second conditional conformance per protocol, and same-element requirements on parameter packs in release compilers. Small runtime checks fill both gaps.
- **Recursion is a resource.** On 512 KB stacks, a recursive tree walk is a crash waiting for a deep enough input.
- **Test end to end against an independent implementation.** Spending real outputs through an interpreter, and comparing against Bitcoin Core and rust-miniscript, found bugs that no unit test would.

## By the numbers

- **Commits:** 22 on top of the baseline.
- **Size:** about 9,500 lines added across 83 files. Of that, the Miniscript modules hold about 6,100 lines in the library, 1,100 in the shared core and 400 in the macro plugin.
- **Tests:** 98 Miniscript tests, 9 macro tests, 44 wallet tests, 36 PSBT tests, and the base library's 258, all passing. They run against Bitcoin Core, rust-miniscript and BIP test vectors.
- **Docs:** DocC articles for every feature, building without warnings.
""" }

let post19 = Post("/post/2026-12-22-psbt-hardening-and-redesign", "Hardening and Redesigning PSBT Support", "2026-12-22T12:00:00Z", .implementation) { """
`BitcoinPSBT` was reworked over six stages and 32 commits: crash fixes for hostile input, full BIP174, BIP370 and
BIP371 compliance, a redesigned API, complete documentation, and the follow-ups from an API review. This is what was
wrong, what changed, and what the module can do now.

## Summary

`BitcoinPSBT` is swift-bitcoin's implementation of partially signed Bitcoin transactions. When the work began, it could
be crashed by malformed input, it missed several requirements of BIP174 and BIP371, it had no BIP370 (version 2)
support, and its API used abbreviations, stringly-typed errors and one-off update methods.

The work went in six stages over 32 commits:

1. **Crash fixes.** No PSBT, however malformed, traps the process any more. Parsing and signing throw typed errors.
2. **Spec compliance.** The roles now follow BIP174 and BIP371, and the module passes their test vectors byte for
   byte.
3. **BIP370.** Version 2 PSBTs are supported, with constructors, modifiable flags and conversion between versions.
4. **API redesign.** Names follow the Swift API Design Guidelines, every field is set through one subscript, errors
   use typed throws, and the remaining gaps (unknown fields, a sighash policy for signers, combiner conflicts) are
   closed.
5. **Documentation.** Every public symbol is documented, and a DocC catalog has four articles whose examples run as
   tests.
6. **Follow-up from an API review.** Fields are typed instead of raw bytes, signers can sign with a BIP32 wallet,
   errors print readably, and there are `fee` and `isFinalized`.

Two related changes landed alongside: a typed BIP32 `Fingerprint` in `BitcoinWallet`, and a fix for the same class of
crash in the P2P message parsers of `BitcoinTransport`.

| | Before | After |
| --- | --- | --- |
| Module source | 1,959 lines in 12 files | 3,718 lines in 17 files |
| Tests | 2,733 lines, 36 test functions | 4,656 lines, 114 tests |
| BIP370 | not implemented | all 48 test vectors |
| Documentation | sparse | every public symbol, plus 4 articles (723 lines) |

The API was unreleased, so breaking changes were allowed. The order was deliberate: correctness first, then
compliance, and only then a dedicated API pass, so that ergonomics never got in the way of fixing bugs.

## Background

A PSBT is a transaction together with what its signers need to sign it: the outputs it spends, their scripts, and the
origins of the keys that can sign them. Wallets pass PSBTs to one another, and to hardware signers, until the
transaction is complete. Three BIPs define them:

- **[BIP174][bip174]:** the binary format, a set of key-value maps (one global map, one per input, one per output),
  and the roles that process a PSBT. Those roles are the creator, updater, signer, combiner, input finalizer and
  transaction extractor.
- **[BIP370][bip370]:** version 2. Inputs and outputs live in their own maps instead of an embedded unsigned
  transaction, so a new role, the constructor, can add them after the PSBT is created.
- **[BIP371][bip371]:** the fields for taproot inputs and outputs, such as key-path and script-path signatures, leaf
  scripts, the internal key, the merkle root, the script tree, and x-only key origins.

In swift-bitcoin, `BitcoinPSBT` builds on the other modules:
- **`BitcoinBase`:** transactions, scripts and sighashes.
- **`BitcoinCrypto`:** keys and signatures.
- **`BitcoinWallet`:** extended keys, derivation paths and output descriptors.
- **`BitcoinMiniscript`:** satisfying Miniscript when finalizing.

Nothing depends on `BitcoinPSBT` in turn, so features such as HD signing need no change to the dependency graph.

## Stage 1: crashes on untrusted input

PSBTs arrive from other wallets and devices, so a parser must treat every byte as hostile. An audit found several ways
a malformed PSBT could trap the process instead of failing to parse.

**Compact sizes converted without checks.** Bitcoin encodes lengths and counts as compact sizes, which can be as large
as `UInt64.max`. The code converted them to `Int` directly, and that conversion traps above `Int.max`. A PSBT could
claim a key length of 2⁶⁴−1 and crash the parser. The fix is a single checked entry point:

```swift
extension VarInt {
    /// Reads a compact size that counts bytes, or elements of at least a byte, that follow it in `input`.
    package static func count(parsing input: inout ParserSpan) throws(BinaryDecodingError) -> Int {
        guard let count = try? VarInt(parsing: &input) else { throw .outOfRange }
        guard count.rawValue <= UInt64(input.count) else { throw .outOfRange }
        return Int(count.rawValue)
    }
}
```

A count larger than what's left of the input can't be valid, because every element takes at least a byte. So the check
rejects every bogus length before conversion, and it never rejects a valid one. The `Script`, `Transaction.Witness`
and generic `Array` decoders, which had the same bug, use it too.

**Signer preconditions.** Several signing paths ended in `preconditionFailure()` when data was missing, as when an
input had no previous output or an outpoint pointed past its previous transaction's outputs. They throw now.

**Signing through the wrong helper.** Legacy and segwit v0 inputs were signed through a general-purpose
`TransactionSigner`. For any input past the first, it read the wrong previous output, and it trapped on its own script
preconditions. The signer now computes sighashes the way BIP174's "simple signer" describes. A key that isn't in the
input's script adds nothing instead of producing a bogus signature.

**Creator and combiner traps.** These became thrown errors as well.

A seeded mutation fuzzer protects the fixes. It takes the BIP174, BIP370 and BIP371 vectors and makes 2,000 mutants of
each, with one to four edits apiece: random bytes, compact-size prefixes (`0xfd`, `0xfe`, `0xff`), insertions and
deletions. Each mutant that still parses then goes through every role: re-serializing, signing, combining,
constructing and converting. The test requires that each step throws or succeeds, but never traps. A suite of targeted
malformed-input tests covers each crash that was found.

## Stage 2: BIP174 and BIP371 compliance

The audit compared every role against the spec. The main fixes:

- **The signer checks only the input it signs.** It used to check every input, so in a coinjoin, one participant's
  input without its previous output kept anyone from signing. It now also checks that a previous transaction has the
  txid that the input spends from.
- **The combiner keeps every field.** It dropped `PSBT_IN_NON_WITNESS_UTXO`.
- **Any `PSBT_IN_SIGHASH_TYPE` parses.** BIP174 defines it as any 32-bit value, but parsing accepted only the six
  standard types, so `SIGHASH_DEFAULT` (0), which taproot uses, failed to parse.
- **The finalizer checks sighash types.** It refuses to finalize an input whose signatures don't match its requested
  sighash type. It also keeps proprietary fields, which it used to clear.
- **The extractor refuses unfinalized inputs.** It used to return a transaction with some inputs unsigned.
- **Strict values.** A value with bytes left over, data after the last output map, and a taproot tree whose leaf depths
  don't form a complete binary tree are all rejected.
- **Deterministic serialization.** Maps were written in dictionary order, so one PSBT could serialize to different
  bytes from run to run. Records are now sorted by key type, then key data, as the BIP vectors have them. This let
  every vector be compared byte for byte, and the test helpers that compared unordered sets of records were removed.
- **Up-to-date test vectors.** The vectors now match the current BIP text, including new BIP174 combiner vectors.

## Stage 3: BIP370, version 2 PSBTs

Supporting both versions in one type meant changing what the maps hold. Input and output maps now always hold the
transaction's own fields: outpoint, sequence and required lock times for inputs, and amount and script for outputs. A
v0 PSBT fills them from its unsigned transaction, and a v2 PSBT from the BIP370 fields. `unsignedTransaction` is
computed from the maps, with the lock time chosen as BIP370 says. `uniqueID` is the txid computed with zeroed
sequences, so it stays stable while updaters change sequences.

On top of that:
- **Parsing** enforces each version's required and excluded fields, the input and output counts, and the valid ranges
  of required lock times.
- **Constructors** append and remove inputs and outputs as `PSBT_GLOBAL_TX_MODIFIABLE` allows. They never change the
  lock time that signed inputs committed to, and never move a `SIGHASH_SINGLE` input/output pair.
- **Signers** clear the modifiable flags their signatures don't allow.
- **Combiners** match v2 PSBTs by unique ID.
- **`convert(to:)`** converts between versions.

All 48 BIP370 vectors pass. The 14 valid ones re-serialize to the same bytes.

A design choice worth noting is that v0 and v2 share one type, `PartiallySignedTransaction`, rather than two. Most code
is the same for both versions, and conversion is lossless in the common case. The price is that v2-only operations,
such as `appendInput(_:)`, throw `requiresVersion2` at run time instead of failing to compile.

## Stage 4: the API pass

With correctness in place, the API was reviewed against the [Swift API Design Guidelines][guidelines], plus two
package conventions:
- Prefer `Int` over sized integers at API boundaries. Use a sized type only where it's clearly right, such as a byte
  of a `[UInt8]`.
- Prefer typed throws.

**Names.**
- Types: `PartiallySignedTx` became `PartiallySignedTransaction`, and `In`/`Out` became `Input`/`Output`.
- Properties: `partialSigs`, `prevoutTx` and `unsignedTx` became `partialSignatures`, `previousTransaction` and
  `unsignedTransaction`.
- Later: `witnessPrevout` became `witnessPreviousOutput`, and `xpubDerivations` became `extendedPublicKeys`.
- `ins` and `outs` stayed, matching `Transaction`.

**One way to update.** The updater was a family of `update(input:_:)` overloads that differed only by argument type.
Now every field is a property, set through a subscript:

```swift
psbt[input: 0].witnessPreviousOutput = funding.outs[0]
psbt[input: 0].witnessScript = witnessScript
psbt[input: 0].derivationPaths[key] = DerivationPath(fingerprint: master.fingerprint, indices: [0, 7])
```

The transaction's own fields (outpoints, sequences, amounts, scripts) stay read-only through the subscript. Replacing
them that way traps, the same as an out-of-range index: it's a programmer error, not bad data. Constructors use
`appendInput(_:)`, `removeInput(at:)` and the like, and updaters use `setSequence(_:ofInput:)`.

**Typed errors that name the field.** Parse errors used to carry strings. Now
`PartiallySignedTransactionError.invalidKey` and `invalidValue` carry a `Field`, which names the map and its key type,
so callers can match exactly:

```swift
do {
    let psbt = try PartiallySignedTransaction(base64: text)
} catch .invalidValue(.input(.redeemScript)) {
    // An input's redeem script isn't a script.
} catch {
    print("That isn't a PSBT: \\(error).")
}
```

**Closing gaps.**
- `unknownFields` exposes fields of unknown types, which are kept and re-serialized as they are.
- `disallowModifying(_:)` lets a constructor clear the modifiable flags.
- `sign(input:using:allowing:)` takes the sighash types the signer accepts, only `SIGHASH_ALL` by default, so a PSBT
  can't trick a signer into a signature that lets others change the transaction.
- `combine(with:onConflict:)` can `.reject` conflicting values instead of silently keeping one.

## Stage 5: documentation

Every public declaration has DocC documentation. Each method lists its parameters, result and the error cases it
throws, as links. A catalog adds a landing page and four articles:

- **Getting Started:** a watch-only wallet's payment, through every role, with base64 transport and error handling.
- **Signing with Multiple Signers:** a 2-of-2 multisig, signed separately and combined, including conflicts and agreed
  sighash types.
- **Constructing a Transaction Together:** v2 PSBTs, constructors, modifiable flags, a
  `SIGHASH_SINGLE|ANYONECANPAY` offer, and unique IDs.
- **Updating from Output Descriptors:** taproot, Miniscript and change outputs.

`DocumentationExampleTests` runs every article's code, so the examples can't drift from the API. The catalog builds
with no DocC warnings.

## Stage 6: follow-up from an API review

A review of the finished API ranked the remaining rough edges. All of them were addressed.

**An enum for the sighash type.** `sighashType` was an `Int?` read through a property, but set through
`setSighashType(_:)`, and `nil` meant "absent" on one side and `SIGHASH_DEFAULT` on the other. It's now one property
of type `Input.SighashType`:

```swift
psbt[input: 0].sighashType = .sighash(.allAnyCanPay)  // a standard type
psbt[input: 0].sighashType = .default                 // SIGHASH_DEFAULT, taproot's 0
psbt[input: 0].sighashType = nil                      // no field
// .unknown(UInt32) keeps any other value BIP174 allows, so it re-serializes as read.
```

**Typed taproot fields.** Raw `[UInt8]` taproot values could hold bytes that serialize but then fail to parse. They
are now:
- `SchnorrSignature.Extended` for signatures, as ECDSA partial signatures already used `ECDSASignature.Extended`.
- `ControlBlock`, with `leafVersion`, `internalKey` and `path` accessors.
- `TapLeafHash`, which can be computed from a script with `TapLeafHash(script:)`.
- `TapNodeHash`, for the merkle root and path nodes.

Each one validates its bytes when created. Parsing became stricter as a result: it now rejects taproot signatures
whose sighash byte isn't a sighash type, and x-only keys that aren't on the curve. The latter had never been checked,
because `PublicKey(xOnly:)` only checks the length.

**HD signing.** Real signers hold a seed, not individual keys. `sign(using:allowing:)` takes an `ExtendedKey` and finds
its keys through the inputs' `derivationPaths` and `tapDerivationPaths`. For each path that starts at the key's
fingerprint, it derives the key, checks that the result really is the input's key, and signs:

```swift
let master = try ExtendedKey(seed: seed)
let signed = try psbt.sign(using: master)  // the inputs that got signatures, e.g. [0, 2]
```

It's all or nothing: when any input fails (for example, its sighash type isn't allowed), the PSBT is left unchanged.

**Readable errors.** Errors describe themselves in a phrase, and fields print by their BIP names:

```swift
print(PartiallySignedTransactionError.invalidValue(.input(.redeemScript)))
// invalid value of PSBT_IN_REDEEM_SCRIPT
```

`FinalizationError`, returned by `finalize()` for each input it couldn't finalize, moved to the top level, as the
package's other error types are. One error type covers all roles, deliberately: the roles chain together, so callers
catch one type, and `Field` already says what failed.

**Conveniences.**
- **`fee`** prefers the amount a previous transaction proves over a bare witness output, because a segwit v0 signature
  doesn't commit to the amounts of other inputs. It also bounds every amount and running total to 21 million bitcoin,
  so crafted values can't overflow.
- **`isFinalized`** works on an input and on the whole PSBT.
- **`description`** is the base64 text form.

**Proprietary fields, flattened.** They were a nested dictionary (by identifier, then by subtype) with four
typealiases. Now `proprietaryFields` is `[ProprietaryKey: [UInt8]]`, the same shape as `unknownFields`. The redesign
also exposed a combiner bug: the nested merge kept only one PSBT's fields for an identifier that both PSBTs used.

## Related changes outside the module

**A typed BIP32 fingerprint.** Key fingerprints were stored as `Int`s, with the 4 bytes read little-endian, so an
`Int`'s hex didn't match the `[d34db33f/…]` origin in a descriptor. This surfaced while testing HD signing. `Fingerprint`
in `BitcoinWallet` now holds the bytes in order and reads and prints as their 8 hex digits:

```swift
let origin = "[\\(master.fingerprint)/84h]\\(account.neutered.serialized)/0/*"
DerivationPath(fingerprint: Fingerprint("d34db33f")!, indices: [0, 7])
```

`ExtendedKey.fingerprint`, `parentFingerprint` and `DerivationPath.fingerprint` use it. The wire format is unchanged.

**The same crash in P2P messages (TODO-095).** The node's message parsers had the compact-size bug from stage 1 in 13
places: counts in `inv`, `getdata`, `notfound`, `addrv2`, `headers`, `getheaders`, `blocktxn`, `cmpctblock` and
`version`, and the BIP152 differential indexes in `getblocktxn` and prefilled transactions. Any peer could crash the
node with a single message.
- Counts now use `VarInt.count(parsing:)`.
- BIP152 indexes are limited to 16 bits, as in Bitcoin Core, which also keeps their running sum from overflowing.
- A regression suite covers every site. Run against the old parsers, it crashes the test process.
- The node decodes messages with `try?`, so a rejected message takes the same path as any other malformed one.

## Current capabilities

| Role | Support |
| --- | --- |
| Creator | v0 from an unsigned transaction; v2 with transaction version, fallback lock time and modifiable flags |
| Constructor (v2) | Append and remove inputs and outputs, within the modifiable flags and signed-input constraints; clear flags |
| Updater | Every BIP174/370/371 field through `psbt[input:]` and `psbt[output:]`; inputs and outputs from output descriptors (`update(input:with:)`, `update(output:with:)`); v2 sequences |
| Signer | Legacy (P2PK, P2PKH, multisig, bare or in P2SH), segwit v0 (P2WPKH, P2WSH, P2SH-wrapped) and taproot (key path, and every leaf containing the key); by `SecretKey` per input or by `ExtendedKey` across inputs; sighash allow-list; BIP174 signer checks |
| Combiner | v0 by unsigned transaction, v2 by unique ID; keep-current or reject on conflicts; merges modifiable flags per BIP370 |
| Input finalizer | Standard scripts, multisig, and Miniscript in P2WSH and tapscript (smallest non-malleable satisfaction, with optional malleable fallback); timelocks from the lock time and sequence; taproot key path preferred |
| Extractor | The signed transaction, once every input is final |

Beyond the roles:
- **Formats:** binary (`init(_:)`, `data`) and base64 (`init(base64:)`, `base64`), both with typed errors.
- **Lossless round-trips:** unknown and proprietary fields are kept and re-serialized as read.
- **Version conversion:** `convert(to:)` and `converted(to:)`.
- **Inspection:** `fee`, `isFinalized`, `unsignedTransaction`, `locktime`, `uniqueID`, and `checkForSigning(input:)`.

A watch-only wallet and a hardware-style signer, end to end:

```swift
// Coordinator: has only public keys.
var psbt = try PartiallySignedTransaction(unsigned)
psbt[input: 0].witnessPreviousOutput = previousOutput
try psbt.update(input: 0, with: descriptor)       // scripts, taproot data, key origins
let request = psbt.base64

// Signer: has the seed.
var received = try PartiallySignedTransaction(base64: request)
guard try received.fee <= 10_000 else { return }  // check before signing
try received.sign(using: master)
let response = received.base64

// Coordinator again.
var signed = try PartiallySignedTransaction(base64: response)
let failures = signed.finalize()                  // [:] when every input finalized
let transaction = try signed.extractTransaction()
```

## Verification

- **Spec vectors:** every BIP174, BIP370 and BIP371 test vector, compared byte for byte where the BIP gives bytes. One
  combiner vector depends on Bitcoin Core's order of partial signatures, so it's compared as parsed values.
- **Robustness:** a mutation fuzzer over the vectors, and targeted malformed-input tests for each crash found.
- **Behavior:** role tests for v0 and v2, including multi-input signing, foreign keys, sighash policies, the modifiable
  flags, conflicts and atomic HD signing. Every spend that reaches the extractor is checked with the script
  interpreter (`verifyScripts`), not just compared with an expected value.
- **Documentation:** the article examples run as tests, and both the module and umbrella DocC catalogs build without
  warnings.
- **Whole package:** the full test suite passes with no build warnings after every commit.

## Known limitations and next steps

- **32-bit platforms.** `Amount` and some lock-time and sequence values are `Int`, which is 32 bits on 32-bit watchOS
  (`arm64_32`). Supporting them means moving some public API to sized integers. That's the next planned item.
- **HD signing and key origins.** The signer matches an extended key by its own fingerprint. An account key with a
  recorded origin that isn't the master key doesn't sign paths that start at the master key yet.
- **Stricter than Bitcoin Core.** Rejecting off-curve x-only keys and undefined taproot sighash bytes is stricter than
  Bitcoin Core's PSBT parser. Such PSBTs can never produce valid spends, but they fail at parse time here.
- **Newer PSBT extensions.** MuSig2 (BIP373) and silent payments (BIP375) fields are kept as unknown fields, but they
  aren't interpreted.
- **Node issues outside the module**, found during the transport fix:
  - The message decoder calls `fatalError()` on a bad checksum (TODO-088), so any peer can still crash the node.
  - The decoder doesn't limit the payload length in message headers. Bitcoin Core rejects messages over 4,000,000
    bytes.
  - Compact sizes that aren't in their shortest encoding are accepted, which Bitcoin Core rejects.
  - `getheaders` allows 2,000 locator hashes where Bitcoin Core allows 101.

  The first two are the next fixes planned.

[bip174]: https://github.com/bitcoin/bips/blob/master/bip-0174.mediawiki
[bip370]: https://github.com/bitcoin/bips/blob/master/bip-0370.mediawiki
[bip371]: https://github.com/bitcoin/bips/blob/master/bip-0371.mediawiki
[guidelines]: https://www.swift.org/documentation/api-design-guidelines/
""" }

let post20 = Post("/post/2026-12-24-reshaping-the-swift-bitcoin-api", "Reshaping the Swift Bitcoin API", "2026-12-24T12:00:00Z", .implementation) { """
Before Swift Bitcoin reaches 1.0, we went through every module and revisited its public API. We wanted three things: an API that reads like idiomatic Swift, a public surface no bigger than it needs to be, and modules that each work on their own. Someone who needs only keys and signatures, or only the peer-to-peer wire protocol, should be able to use that one module without the rest of the package. Along the way we fixed crashes on malformed input, found and fixed several protocol bugs, and settled on one consistent way to represent bytes, hashes and hex.

## What we set out to do

Swift Bitcoin grew from the inside out. Many public types existed because another module in the package needed them, not because someone using the library would. We reviewed each module with four questions in mind:

- **Is it idiomatic?** Names should follow the Swift API Design Guidelines and read clearly where they're used. Where Apple's frameworks already have a good answer, we follow it. For keys and signatures, that means CryptoKit.
- **Does it need to be public?** If a symbol exists only so that other modules in the package can use it, it is now `package`. Making a symbol public later is easy, but removing a public symbol after 1.0 breaks code that uses it.
- **Does the module stand on its own?** Each module should solve a problem by itself. A reader of its documentation should never have to go to another module's internals to understand it.
- **Is it safe?** Malformed or hostile input must throw an error, never crash the process.

## API shape

A few conventions now apply across the whole package.

**Bytes in, bytes out.** Public APIs accept any byte collection and return `[UInt8]`. Faster overloads that take a `Span` exist, but only inside the package.

**Explicit serialization.** The low-level binary coding protocols are internal to the package. A type that has a wire format shows it with one initializer that reads it and one property that writes it:

```swift
let tx = try Transaction(bytes)           // throws(DeserializationError)
let bytes = tx.serialized
let stripped = tx.serialized(includingWitness: false)

let block = try Block(blockBytes)
let psbt = try PartiallySignedTransaction(base64: text)
```

**Typed errors.** Public functions declare exactly which error they throw. Each module's error type is declared at the top level, so code that handles errors can use exhaustive `switch` statements:

```swift
func processBlock(_ block: Block) async throws(BlockchainError)
func processMessage(_ message: NetworkMessage, from id: PeerID) async throws(NodeError)
func derived(at index: Int, hardened: Bool = false) throws(ExtendedKeyError) -> ExtendedKey
```

**`Int` at the boundaries.** Heights, indices, ports and versions are `Int`. Fixed-size integers such as `UInt64` appear only where the exact bit width is part of what the value means, as in a ping nonce.

**One rule for hex.** Values are stored as bytes, and hex is only used where text enters or leaves the library: command-line arguments and output, RPC JSON, descriptor text and logs.
- **Hashes and 256-bit numbers** are shown most significant byte first, the way Bitcoin Core and block explorers show them. They use `displayHex`, and their `description` matches it. This covers transaction and block IDs, `Target` and `Chainwork`.
- **Byte strings** are shown in byte order, through a single codec, `Base16`. This covers keys, signatures, scripts and raw transactions. Byte strings have no byte order to choose, so no type needs a hex API of its own.

```swift
let id = TransactionIdentifier(displayHex: "4a5e1e4b…")   // optional
print(tx.id)                                             // same as tx.id.displayHex

let key = try SecretKey(rawRepresentation: Base16.decode(hex))
print(Base16.encode(signature.rawRepresentation))
```

## Module by module

### BitcoinCrypto

BitcoinCrypto adds the parts of Bitcoin cryptography that swift-crypto and CryptoKit don't provide: secp256k1 keys, ECDSA, Schnorr and recoverable signatures, and Bitcoin's own hash functions. We gave it the same API shape as CryptoKit:

```swift
let secretKey = SecretKey()
let publicKey = secretKey.publicKey

let signature = secretKey.schnorrSignature(for: message)
publicKey.isValidSignature(signature, for: message)       // true

let der = secretKey.ecdsaSignature(for: message).derRepresentation
let restored = PublicKey(compressedRepresentation: bytes)
let tweaked = publicKey.xOnlyTweaked(by: tweak)

let digest = Hash160.hash(data: publicKey.compressedRepresentation)
```

A secret key's `description` is redacted, so a key can't end up in a log by accident.

### BitcoinBase

BitcoinBase is the core of the library: transactions, blocks, scripts and the script interpreter. Because it is the module people reach for first, it got the most attention.

- Computing a signature hash is now a method on the transaction being signed.
- `OutputTemplate` recognizes the standard output types.
- Script errors are public and typed.

```swift
let hash = try tx.taprootSignatureHash(input: 0, prevouts: prevouts)   // throws(SignatureHashError)
let stack = try script.run(tx: tx, input: 0, prevouts: prevouts)       // throws(ScriptError)

switch output.script.outputTemplate {
case .payToTaproot(let outputKey): …
case .payToWitnessPubkeyHash(let hash): …
default: …
}
```

`TapscriptTree` is now built from scripts and leaves. Its taproot types (`TapLeafHash`, `TapNodeHash` and `ControlBlock`) moved into Base, so Wallet descriptors and PSBTs use the same types. A block stores its `compactTarget` exactly as it appears on the wire and also exposes a decoded `target`.

### BitcoinMiniscript and BitcoinMiniscriptBuilder

Miniscript stays a focused parsing, compiling and satisfying engine. The result-builder DSL and the `#miniscript` macro moved to their own module, so apps that don't use them don't pay for a macro plugin.

```swift
let miniscript = try Miniscript("and_v(v:pk(\\(key)),older(144))", context: .tapscript)
let ops = miniscript.compiled
let witness = try miniscript.satisfaction(using: satisfier)
```

### BitcoinWallet

BitcoinWallet covers addresses, extended keys, mnemonics and output descriptors, and ties Miniscript to real outputs:

```swift
let mnemonic = MnemonicPhrase(wordCount: 24)
let root = try ExtendedKey(seed: mnemonic.seed())
let account = try root.derived(at: 84, hardened: true)

let address = TaprootAddress(publicKey, network: .regtest)
let descriptor = try Descriptor(parsing: "tr(\\(key))")
```

Secrets such as WIF keys and mnemonics don't print themselves through `description`. You have to ask for them explicitly with `serialized` or `phrase`.

### BitcoinPSBT

BitcoinPSBT implements BIP174 and BIP371 for the roles that create, update, sign, combine and finalize a PSBT. Methods that return a modified copy come in pairs with methods that change the PSBT in place, following the Swift naming convention, as in `combine(with:)` and `combined(with:)`:

```swift
var psbt = try PartiallySignedTransaction(base64: text)
try psbt.update(input: 0, with: descriptor)
try psbt.sign(using: extendedKey)
psbt.finalize()
let tx = try psbt.extractTransaction()
```

### BitcoinBlockchain

`BlockchainService` is an actor that validates blocks and transactions and stores the chain. Storage failures now reach the caller as errors instead of crashing the process. Changes to the chain arrive as an `AsyncStream`:

```swift
let blockchain = try await BlockchainService(params: .regtest)
try await blockchain.processBlock(block)

for await update in await blockchain.blockUpdates() {
    print(update.height, update.block.id)
}
let coin = try await blockchain.unspentOutput(for: outpoint)
```

### BitcoinTransport

The peer-to-peer wire protocol is public, documented and evolved through BIPs, so we made Transport's messages public as well. An app can build and decode messages itself, or drive `NodeService`, which handles protocol state but does no I/O of its own. That makes it possible to connect the node to SwiftNIO, a test harness or a completely different network stack:

```swift
let node = await NodeService(blockchain: blockchain, config: .init(network: .regtest))
let peer = await node.addPeer(host: "203.0.113.7", port: 18444)

for await message in await node.outgoingMessages(for: peer) {
    send(message.serialized)                              // your own I/O
}
try await node.processMessage(NetworkMessage(received), from: peer)

let ping = NetworkMessage(PingMessage(), magicBytes: NodeNetwork.regtest.magicBytes)
```

### BitcoinRPC

The RPC layer is the one module that isn't ready to be public. Ideally the client and the server would share a single definition of each command, but today that sharing doesn't exist. We made the module `package`-only, and its documentation describes the work needed to get there.

## Challenges

- **Documentation and module boundaries.** On Linux, the umbrella `Bitcoin` module caused a compiler cycle that left the documentation site blank. We moved the package's guides and tutorials into a separate documentation-only target. Now `tools/generate-docs.sh` builds documentation that includes internal symbols, for contributors, and Swift Package Index builds documentation of the public API, for people who use the package.
- **Working alongside swift-crypto.** With member import visibility, extending swift-crypto's `SHA256` would have broken apps that use CryptoKit directly. Re-exporting all of swift-crypto would have flooded our documentation with its symbols. Instead, BitcoinCrypto's own hash types declare their members directly, so `import BitcoinCrypto` is enough to use them. A test checks that this keeps working.
- **Name clashes.** Bitcoin and swift-crypto both have names like `SHA256` and `HashFunction`. Rather than invent awkward names, we rely on Swift's module selectors, as in `Crypto::SHA256`, for the rare cases where both modules are imported.
- **Typed throws in practice.** Some closure-based APIs, such as tracing spans, can't carry a typed error yet. Those functions return a `Result` and throw its error afterwards. Inside the package, an untyped initializer sometimes won overload resolution over a public typed one, so internal callers use explicit helpers.
- **Writing documentation turned up bugs.** Documenting the wire protocol against the BIPs exposed real bugs, which we fixed:
  - BIP155 addresses used the wrong length prefix and port byte order.
  - Indices in compact block messages could be out of range.
  - Unknown protocol versions and inventory types were lost when decoded.
  - Some messages from peers could crash the node.
- **Hex and byte order.** The hardest part was deciding what hex is for. Once we separated numbers, which have a display order, from byte strings, which don't, the hex APIs each type used to have could go.

## What's next

- **Header sync limit.** The blockchain service returns at most 200 headers per request, but the node asks for more only after a reply with 2,000. The two need to agree on one limit.
- **Shared RPC API.** RPC is the obvious next candidate for the public API, through a command definition that the client and the server share.
- **Tutorial screenshots.** The tutorials compile against the new API, but their Terminal screenshots need to be captured again.
""" }
