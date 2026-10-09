# Lenient-extraction audit (revision R1, pre-registered in docs/REVISION_R1.md Section 3)

Date: 2026-10-09. Scope: every strict-to-lenient status change (60 runs: 21 in the
main design, 39 in the function-patch wave). Audited: all 24 changes to `correct`
(the only kind that can raise correctness) plus a random sample of 16 of the other 36
changes (seed 20261009), 40 runs in total. For each run the layout below lists every
fenced block of the stored response: its length, the SEARCH/REPLACE blocks it holds
and which requested change each quotes, the functions it defines, and how many prose
lines sit outside the fences.

## Verdicts

- Runs 1-21 (Claude Sonnet, edit-block contract, runs_fail to correct): GENUINE, 21 of
  21. Every response is exactly one fence per requested change, each holding one
  SEARCH/REPLACE block that quotes that change's selected line, with no duplicates and
  no prose. The strict rule applied only the first fence, so the remaining correct
  edits were dropped.
- Runs 22-24 (qwen2.5-coder:14b, function-patch contract, T5, runs_fail to correct):
  GENUINE, 3 of 3. The four corrected functions arrive one per fence (fences 1-4),
  followed by a longer block; the strict rule kept only the first function.
- Runs 25-40 (sampled others, all error to runs_fail): no correctness effect. Typical
  pattern: several one-line fences (echoed snippets) followed by a partial or full
  script; concatenating all fences lets the patch applier pick up function
  definitions (last definition wins), so the candidate now runs but fails
  validation. This shifts runs between the `error` and `runs_fail` categories only.
- Conclusion: no spurious recovery to `correct` was found. The lenient rule is
  accepted for use alongside the strict rule, with the caveat that under the
  function-patch contract it moves some failures from `error` to `runs_fail`, which
  the failure taxonomy reports separately.

## Layout of the 40 audited runs

```
audit set: 40 runs (24 that became correct, 16 of 36 others)

 1 claude_sonnet__t6_lib_04__rep01__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
 2 claude_sonnet__t6_lib_06__rep01__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
 3 claude_sonnet__t4_lib_03__rep02__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
 4 claude_sonnet__t5_lib_03__rep02__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
 5 claude_sonnet__t4_lib_03__rep03__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
 6 claude_sonnet__t5_lib_03__rep03__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
 7 claude_sonnet__t6_lib_01__rep04__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
 8 claude_sonnet__t6_lib_06__rep04__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
 9 claude_sonnet__t5_lib_01__rep05__control__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
10 claude_sonnet__t4_lib_03__rep06__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
11 claude_sonnet__t6_lib_06__rep06__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
12 claude_sonnet__t4_lib_06__rep07__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
13 claude_sonnet__t4_lib_03__rep08__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
14 claude_sonnet__t5_lib_04__rep08__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
15 claude_sonnet__t6_lib_03__rep08__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
16 claude_sonnet__t4_lib_01__rep09__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
17 claude_sonnet__t6_lib_01__rep10__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
18 claude_sonnet__t6_lib_06__rep10__treatment__editblock runs_fail->correct | 5 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] f5[5L 1 block(s) quoting change 5] | prose lines outside fences: 0
19 claude_sonnet__t4_lib_03__rep12__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
20 claude_sonnet__t5_lib_03__rep12__treatment__editblock runs_fail->correct | 4 changes | fences: f1[5L 1 block(s) quoting change 1] f2[5L 1 block(s) quoting change 2] f3[5L 1 block(s) quoting change 3] f4[5L 1 block(s) quoting change 4] | prose lines outside fences: 0
21 claude_sonnet__t5_lib_01__rep13__control__editblock runs_fail->correct | 4 changes | fences: f1[9L 1 block(s) quoting change 1 fns: analyze_block_15] f2[9L 1 block(s) quoting change 2 fns: analyze_block_23] f3[9L 1 block(s) quoting change 3 fns: analyze_block_35] f4[9L 1 block(s) quoting change 4 fns: analyze_block_48] | prose lines outside fences: 0
22 qwen2_5_coder_14b__t5_lib_03__rep04__treatment runs_fail->correct | 4 changes | fences: f1[6L  fns: analyze_block_5] f2[6L  fns: analyze_block_25] f3[5L  fns: analyze_block_38] f4[5L  fns: analyze_block_53] f5[105L  fns: make_data,analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5,...] | prose lines outside fences: 9
23 qwen2_5_coder_14b__t5_lib_03__rep08__treatment runs_fail->correct | 4 changes | fences: f1[5L  fns: analyze_block_5] f2[5L  fns: analyze_block_25] f3[5L  fns: analyze_block_38] f4[5L  fns: analyze_block_53] f5[58L ] | prose lines outside fences: 11
24 qwen2_5_coder_14b__t5_lib_03__rep10__treatment runs_fail->correct | 4 changes | fences: f1[5L  fns: analyze_block_5] f2[5L  fns: analyze_block_25] f3[5L  fns: analyze_block_38] f4[5L  fns: analyze_block_53] f5[58L ] | prose lines outside fences: 11
25 qwen2_5_coder_14b__t6_lib_01__rep06__treatment error->runs_fail | 5 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[1L ] f7[1L ] f8[1L ] f9[1L ] f10[1L ] f11[52L  fns: make_data,analyze_block_1,analyze_block_28,analyze_block_71,analyze_block_79,analyze_block_87] | prose lines outside fences: 17
26 llama3_1_latest__t6_lib_04__rep03__control error->runs_fail | 5 changes | fences: f1[18L ] f2[39L  fns: analyze_block_57,analyze_block_61,analyze_block_58,analyze_block_62,analyze_block_91] | prose lines outside fences: 3
27 llama3_1_latest__t5_lib_06__rep11__treatment error->runs_fail | 4 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[79L  fns: analyze_block_1,analyze_block_20,analyze_block_28,analyze_block_37] | prose lines outside fences: 6
28 qwen2_5_coder_14b__t6_lib_06__rep12__treatment error->runs_fail | 5 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[1L ] f7[1L ] f8[1L ] f9[1L ] f10[1L ] f11[4L  fns: analyze_block_20] f12[6L  fns: analyze_block_37] f13[4L  fns: analyze_block_59] f14[5L  fns: analyze_block_65] f15[6L  fns: analyze_block_92] | prose lines outside fences: 30
29 qwen2_5_coder_14b__t5_lib_03__rep02__treatment error->runs_fail | 4 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[1L ] f7[1L ] f8[1L ] f9[93L  fns: make_data,analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5,...] | prose lines outside fences: 20
30 gemma4_26b__t6_lib_03__rep04__treatment error->runs_fail | 5 changes | fences: f1[14L ] f2[15L ] f3[8L  fns: analyze_block_95] f4[16L ] | prose lines outside fences: 7
31 qwen3_coder_30b__t5_lib_03__rep01__treatment error->runs_fail | 4 changes | fences: f1[11L ] f2[23L  fns: analyze_block_5,analyze_block_25,analyze_block_38,analyze_block_53] | prose lines outside fences: 6
32 llama3_1_latest__t6_lib_03__rep05__control error->runs_fail | 5 changes | fences: f1[8L ] f2[32L  fns: analyze_block_57,analyze_block_58,analyze_block_59,analyze_block_60,analyze_block_61] | prose lines outside fences: 3
33 gemma4_26b__t5_lib_03__rep11__treatment error->runs_fail | 4 changes | fences: f1[35L ] f2[33L  fns: analyze_block_5,analyze_block_25,analyze_block_38,analyze_block_53] | prose lines outside fences: 2
34 qwen3_coder_30b__t6_lib_03__rep05__control error->runs_fail | 5 changes | fences: f1[98L ] f2[52L  fns: analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5,analyze_block_89,...] f3[11L ] | prose lines outside fences: 29
35 gemma3_27b__t6_lib_03__rep03__treatment error->runs_fail | 5 changes | fences: f1[98L ] f2[368L  fns: analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5,analyze_block_6,...] | prose lines outside fences: 21
36 qwen2_5_coder_14b__t5_lib_01__rep02__treatment error->runs_fail | 4 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[1L ] f7[1L ] f8[1L ] f9[1L ] f10[1L ] f11[1L ] f12[1L ] f13[86L  fns: make_data,analyze_block_1,analyze_block_2,analyze_block_55] | prose lines outside fences: 22
37 llama3_1_latest__t6_lib_01__rep06__control error->runs_fail | 5 changes | fences: f1[9L ] f2[34L  fns: analyze_block_57,analyze_block_58,analyze_block_59,analyze_block_60,analyze_block_61] | prose lines outside fences: 3
38 qwen2_5_coder_14b__t5_lib_02__rep03__treatment error->runs_fail | 4 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[1L ] f7[1L ] f8[1L ] f9[256L  fns: make_data,analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5,...] | prose lines outside fences: 15
39 llama3_1_latest__t6_lib_05__rep08__control error->runs_fail | 5 changes | fences: f1[6L ] f2[21L  fns: analyze_block_57,analyze_block_58,analyze_block_59] | prose lines outside fences: 3
40 qwen2_5_coder_14b__t6_lib_03__rep09__treatment error->runs_fail | 5 changes | fences: f1[1L ] f2[1L ] f3[1L ] f4[1L ] f5[1L ] f6[50L  fns: make_data,analyze_block_1,analyze_block_2,analyze_block_3,analyze_block_4,analyze_block_5] | prose lines outside fences: 8
```
