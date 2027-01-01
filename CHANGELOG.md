## HEAD

## 0.13.1 (02.01.2027)
* [BREAKING CHANGE] remove opcode PRINTF, use INSPECT with mask instead
* GM backend internally swithed to [urustc](https://github.com/urustc/urustc)

## 0.13.0 (22.11.2026)
* mycc: improve codegen speed by emitting opcodes directly instead of text
* [BREAKING CHANGE] LOOP opcode remove INIT section

## 0.12.3 (20.11.2026)
* update GM to 0.10.0, support arm64 

## 0.12.2 (18.11.2026)
* update GM to 0.9.6
* fix c unions payloads, #16

## 0.12.1 (15.11.2026)
* update GM to 0.9.0

## 0.12.0 (12.11.2026)
* added GM backend

## 0.11.1 (08.11.2026)
* Minor fixes #11, #12, #13

## 0.11.0 (14.10.2026)
* added VA opcode and :valist type for working with varargs
* added :indirect type and multi-target GOTO for indirect jumps
* added float values: +inf, +nan, -inf
* improved escaped strings
* mycc: many fixes

## 0.10.0 (30.08.2026)
* CLI: `header` command - create header for multiple *.myc files: `myc-llvm h proj/*.myc > header.myc`, and use it to compile object file with `--header` option: `myc-llvm o proj/1.myc --header header.myc`
* inliner: fix recursion, fix goto and label, tuning params
* BINARY: add 5 new commands (`rotl`, `rotr`, `min`, `max`, `copysign`)
* UNARY: add 9 new commands (`clz`, `ctz`, `popcnt`, `abs`, `ceil`, `floor`, `trunc`, `nearest`, `sqrt`)
* mycc: many fixes
* mycc: add C11 anonymous structs and unions support, closing to c11 standard
* c backend: fix topological types sort

## 0.9.1 (28.07.2026)
* add --debug option to disable inliner
* fix mycc compile LangArena

## 0.9.0 (26.07.2206)
* cross-module loading: no need to declare types, functions, and globals in every file. Enabled when compiling multiple files: `myc-llvm dir/*.myc c`
* cross-module inlining via WPA (Whole Program Analysis) for better runtime performance
* CLI: renamed `beautify` to `fmt`: `myc-llvm fmt dir/`
* CLI: added `merge` command: `myc-llvm dir/*.myc m > summary.myc`, useful for creating packages and reducing cross-module dependencies
* QBE: compile QBE itself with -O2 by default (was disabled), improving compile time further
* CLI: added `explain` command to debug stack state and inliner

## 0.8.1 (20.07.2026)
* Fix inliner

## 0.8.0 (18.07.2026)
* added SLOT opcode
* added custom inliner on myc side, enabled by default
* [BREAKING CHANGE] option --release was deleted
* [BREAKING CHANGE] default compile mode is performant enough for daily usage (like golang), use --final only for release builds when you need extra 5-15% performance at cost of much slower compilation

## 0.7.0 (12.07.2026)
* ENUM added TAG TYPE, and TAG SKIP.
* Mycc finally compile LangArena benchmark.

## 0.6.0 (07.07.2026)
* ALLOCA: for vla
* backend for mycc
* mycc: many fixes, now can compile and run 20 of 30 .c files of LangArena benchmark
* mycc: show parser errors

## 0.5.0 (03.07.2026)
* mycc: most work, now compile 16 from 30 files of LangArena benchmark
* added ptr minus ptr operation

## 0.4.0 (30.06.2026)
* mycc: rewrite with typed AST + single-pass codegen
* AS: remove C specific casts int->bool, float->bool
* add fn type, INVOKE opcode, function pointers
* ADDR with arg takes fn address
* add GOTO and LABEL opcodes

## 0.3.0 (28.06.2026)
* UNARY :not was splitted into :lnot, :bnot
* AS :bool, now can cast from int, float
* opcode OFFSET was deleted, use BINARY :add instead
* add SIZEOF opcode
* add opcode TO, and RET, STORE, BINARY, CALL use it to auto safe cast
* added mycc, remove python c compiler
* `TO` safe coercions only: widening with same sign, no sign change at same size
* `BINARY`: renamed `l_shr` → `shr`, `a_shr` → `sar`

## 0.2.0 (24.06.2026)
* Added linter for auto-annotating stack state (beautify --annotate)
* Linter also used for pretty error output
* Added C compiler to examples
* Isolate stack for seqs
* opcode RESULT was deleted, use just RET

## 0.1.0 (22.06.2026)
* First release
