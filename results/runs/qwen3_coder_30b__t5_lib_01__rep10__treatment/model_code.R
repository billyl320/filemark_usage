Here's the corrected version of your code with the identified issues fixed:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(n = nrow(d))
}
analyze_block_4 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_5 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_6 <- function(d) {
  list(mean_x1_y = mean(d$x1 * d$y))
}
analyze_block_7 <- function(d) {
  list(mean_x2_y = mean(d$x2 * d$y))
}
analyze_block_8 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2))
}
analyze_block_9 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_10 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_11 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_12 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 1]), mean_x2_g = mean(d$x2[d$g == 1]))
}
analyze_block_13 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 2]), mean_x2_g = mean(d$x2[d$g == 2]))
}
analyze_block_14 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 3]), mean_x2_g = mean(d$x2[d$g == 3]))
}
analyze_block_15 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 4]), mean_x2_g = mean(d$x2[d$g == 4]))
}
analyze_block_16 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 5]), mean_x2_g = mean(d$x2[d$g == 5]))
}
analyze_block_17 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 6]), mean_x2_g = mean(d$x2[d$g == 6]))
}
analyze_block_18 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 7]), mean_x2_g = mean(d$x2[d$g == 7]))
}
analyze_block_19 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 8]), mean_x2_g = mean(d$x2[d$g == 8]))
}
analyze_block_20 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 9]), mean_x2_g = mean(d$x2[d$g == 9]))
}
analyze_block_21 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 10]), mean_x2_g = mean(d$x2[d$g == 10]))
}
analyze_block_22 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 11]), mean_x2_g = mean(d$x2[d$g == 11]))
}
analyze_block_23 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 12]), mean_x2_g = mean(d$x2[d$g == 12]))
}
analyze_block_24 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 13]), mean_x2_g = mean(d$x2[d$g == 13]))
}
analyze_block_25 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 14]), mean_x2_g = mean(d$x2[d$g == 14]))
}
analyze_block_26 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 15]), mean_x2_g = mean(d$x2[d$g == 15]))
}
analyze_block_27 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 16]), mean_x2_g = mean(d$x2[d$g == 16]))
}
analyze_block_28 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 17]), mean_x2_g = mean(d$x2[d$g == 17]))
}
analyze_block_29 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 18]), mean_x2_g = mean(d$x2[d$g == 18]))
}
analyze_block_30 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 19]), mean_x2_g = mean(d$x2[d$g == 19]))
}
analyze_block_31 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 20]), mean_x2_g = mean(d$x2[d$g == 20]))
}
analyze_block_32 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 21]), mean_x2_g = mean(d$x2[d$g == 21]))
}
analyze_block_33 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 22]), mean_x2_g = mean(d$x2[d$g == 22]))
}
analyze_block_34 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 23]), mean_x2_g = mean(d$x2[d$g == 23]))
}
analyze_block_35 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 24]), mean_x2_g = mean(d$x2[d$g == 24]))
}
analyze_block_36 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 25]), mean_x2_g = mean(d$x2[d$g == 25]))
}
analyze_block_37 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 26]), mean_x2_g = mean(d$x2[d$g == 26]))
}
analyze_block_38 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 27]), mean_x2_g = mean(d$x2[d$g == 27]))
}
analyze_block_39 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 28]), mean_x2_g = mean(d$x2[d$g == 28]))
}
analyze_block_40 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 29]), mean_x2_g = mean(d$x2[d$g == 29]))
}
analyze_block_41 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 30]), mean_x2_g = mean(d$x2[d$g == 30]))
}
analyze_block_42 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 31]), mean_x2_g = mean(d$x2[d$g == 31]))
}
analyze_block_43 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 32]), mean_x2_g = mean(d$x2[d$g == 32]))
}
analyze_block_44 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 33]), mean_x2_g = mean(d$x2[d$g == 33]))
}
analyze_block_45 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 34]), mean_x2_g = mean(d$x2[d$g == 34]))
}
analyze_block_46 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 35]), mean_x2_g = mean(d$x2[d$g == 35]))
}
analyze_block_47 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 36]), mean_x2_g = mean(d$x2[d$g == 36]))
}
analyze_block_48 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 37]), mean_x2_g = mean(d$x2[d$g == 37]))
}
analyze_block_49 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 38]), mean_x2_g = mean(d$x2[d$g == 38]))
}
analyze_block_50 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 39]), mean_x2_g = mean(d$x2[d$g == 39]))
}
analyze_block_51 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 40]), mean_x2_g = mean(d$x2[d$g == 40]))
}
analyze_block_52 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 41]), mean_x2_g = mean(d$x2[d$g == 41]))
}
analyze_block_53 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 42]), mean_x2_g = mean(d$x2[d$g == 42]))
}
analyze_block_54 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 43]), mean_x2_g = mean(d$x2[d$g == 43]))
}
analyze_block_55 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 44]), mean_x2_g = mean(d$x2[d$g == 44]))
}
analyze_block_56 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 45]), mean_x2_g = mean(d$x2[d$g == 45]))
}
analyze_block_57 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 46]), mean_x2_g = mean(d$x2[d$g == 46]))
}
analyze_block_58 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 47]), mean_x2_g = mean(d$x2[d$g == 47]))
}
analyze_block_59 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 48]), mean_x2_g = mean(d$x2[d$g == 48]))
}
analyze_block_60 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 49]), mean_x2_g = mean(d$x2[d$g == 49]))
}
analyze_block_61 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 50]), mean_x2_g = mean(d$x2[d$g == 50]))
}
analyze_block_62 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 51]), mean_x2_g = mean(d$x2[d$g == 51]))
}
analyze_block_63 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 52]), mean_x2_g = mean(d$x2[d$g == 52]))
}
analyze_block_64 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 53]), mean_x2_g = mean(d$x2[d$g == 53]))
}
analyze_block_65 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 54]), mean_x2_g = mean(d$x2[d$g == 54]))
}
analyze_block_66 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 55]), mean_x2_g = mean(d$x2[d$g == 55]))
}
analyze_block_67 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 56]), mean_x2_g = mean(d$x2[d$g == 56]))
}
analyze_block_68 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 57]), mean_x2_g = mean(d$x2[d$g == 57]))
}
analyze_block_69 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 58]), mean_x2_g = mean(d$x2[d$g == 58]))
}
analyze_block_70 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 59]), mean_x2_g = mean(d$x2[d$g == 59]))
}
analyze_block_71 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 60]), mean_x2_g = mean(d$x2[d$g == 60]))
}
analyze_block_72 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 61]), mean_x2_g = mean(d$x2[d$g == 61]))
}
analyze_block_73 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 62]), mean_x2_g = mean(d$x2[d$g == 62]))
}
analyze_block_74 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 63]), mean_x2_g = mean(d$x2[d$g == 63]))
}
analyze_block_75 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 64]), mean_x2_g = mean(d$x2[d$g == 64]))
}
analyze_block_76 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 65]), mean_x2_g = mean(d$x2[d$g == 65]))
}
analyze_block_77 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 66]), mean_x2_g = mean(d$x2[d$g == 66]))
}
analyze_block_78 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 67]), mean_x2_g = mean(d$x2[d$g == 67]))
}
analyze_block_79 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 68]), mean_x2_g = mean(d$x2[d$g == 68]))
}
analyze_block_80 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 69]), mean_x2_g = mean(d$x2[d$g == 69]))
}
analyze_block_81 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 70]), mean_x2_g = mean(d$x2[d$g == 70]))
}
analyze_block_82 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 71]), mean_x2_g = mean(d$x2[d$g == 71]))
}
analyze_block_83 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 72]), mean_x2_g = mean(d$x2[d$g == 72]))
}
analyze_block_84 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 73]), mean_x2_g = mean(d$x2[d$g == 73]))
}
analyze_block_85 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 74]), mean_x2_g = mean(d$x2[d$g == 74]))
}
analyze_block_86 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 75]), mean_x2_g = mean(d$x2[d$g == 75]))
}
analyze_block_87 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 76]), mean_x2_g = mean(d$x2[d$g == 76]))
}
analyze_block_88 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 77]), mean_x2_g = mean(d$x2[d$g == 77]))
}
analyze_block_89 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 78]), mean_x2_g = mean(d$x2[d$g == 78]))
}
analyze_block_90 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 79]), mean_x2_g = mean(d$x2[d$g == 79]))
}
analyze_block_91 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 80]), mean_x2_g = mean(d$x2[d$g == 80]))
}
analyze_block_92 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 81]), mean_x2_g = mean(d$x2[d$g == 81]))
}
analyze_block_93 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 82]), mean_x2_g = mean(d$x2[d$g == 82]))
}
analyze_block_94 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 83]), mean_x2_g = mean(d$x2[d$g == 83]))
}
analyze_block_95 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 84]), mean_x2_g = mean(d$x2[d$g == 84]))
}
analyze_block_96 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 85]), mean_x2_g = mean(d$x2[d$g == 85]))
}
analyze_block_97 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 86]), mean_x2_g = mean(d$x2[d$g == 86]))
}
analyze_block_98 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 87]), mean_x2_g = mean(d$x2[d$g == 87]))
}
analyze_block_99 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 88]), mean_x2_g = mean(d$x2[d$g == 88]))
}
analyze_block_100 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 89]), mean_x2_g = mean(d$x2[d$g == 89]))
}
analyze_block_101 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 90]), mean_x2_g = mean(d$x2[d$g == 90]))
}
analyze_block_102 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 91]), mean_x2_g = mean(d$x2[d$g == 91]))
}
analyze_block_103 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 92]), mean_x2_g = mean(d$x2[d$g == 92]))
}
analyze_block_104 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 93]), mean_x2_g = mean(d$x2[d$g == 93]))
}
analyze_block_105 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 94]), mean_x2_g = mean(d$x2[d$g == 94]))
}
analyze_block_106 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 95]), mean_x2_g = mean(d$x2[d$g == 95]))
}
analyze_block_107 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 96]), mean_x2_g = mean(d$x2[d$g == 96]))
}
analyze_block_108 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 97]), mean_x2_g = mean(d$x2[d$g == 97]))
}
analyze_block_109 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 98]), mean_x2_g = mean(d$x2[d$g == 98]))
}
analyze_block_110 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 99]), mean_x2_g = mean(d$x2[d$g == 99]))
}
analyze_block_111 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 100]), mean_x2_g = mean(d$x2[d$g == 100]))
}
analyze_block_112 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 101]), mean_x2_g = mean(d$x2[d$g == 101]))
}
analyze_block_113 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 102]), mean_x2_g = mean(d$x2[d$g == 102]))
}
analyze_block_114 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 103]), mean_x2_g = mean(d$x2[d$g == 103]))
}
analyze_block_115 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 104]), mean_x2_g = mean(d$x2[d$g == 104]))
}
analyze_block_116 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 105]), mean_x2_g = mean(d$x2[d$g == 105]))
}
analyze_block_117 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 106]), mean_x2_g = mean(d$x2[d$g == 106]))
}
analyze_block_118 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 107]), mean_x2_g = mean(d$x2[d$g == 107]))
}
analyze_block_119 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 108]), mean_x2_g = mean(d$x2[d$g == 108]))
}
analyze_block_120 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 109]), mean_x2_g = mean(d$x2[d$g == 109]))
}
analyze_block_121 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 110]), mean_x2_g = mean(d$x2[d$g == 110]))
}
analyze_block_122 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 111]), mean_x2_g = mean(d$x2[d$g == 111]))
}
analyze_block_123 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 112]), mean_x2_g = mean(d$x2[d$g == 112]))
}
analyze_block_124 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 113]), mean_x2_g = mean(d$x2[d$g == 113]))
}
analyze_block_125 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 114]), mean_x2_g = mean(d$x2[d$g == 114]))
}
analyze_block_126 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 115]), mean_x2_g = mean(d$x2[d$g == 115]))
}
analyze_block_127 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 116]), mean_x2_g = mean(d$x2[d$g == 116]))
}
analyze_block_128 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 117]), mean_x2_g = mean(d$x2[d$g == 117]))
}
analyze_block_129 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 118]), mean_x2_g = mean(d$x2[d$g == 118]))
}
analyze_block_130 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 119]), mean_x2_g = mean(d$x2[d$g == 119]))
}
analyze_block_131 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 120]), mean_x2_g = mean(d$x2[d$g == 120]))
}
analyze_block_132 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 121]), mean_x2_g = mean(d$x2[d$g == 121]))
}
analyze_block_133 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 122]), mean_x2_g = mean(d$x2[d$g == 122]))
}
analyze_block_134 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 123]), mean_x2_g = mean(d$x2[d$g == 123]))
}
analyze_block_135 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 124]), mean_x2_g = mean(d$x2[d$g == 124]))
}
analyze_block_136 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 125]), mean_x2_g = mean(d$x2[d$g == 125]))
}
analyze_block_137 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 126]), mean_x2_g = mean(d$x2[d$g == 126]))
}
analyze_block_138 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 127]), mean_x2_g = mean(d$x2[d$g == 127]))
}
analyze_block_139 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 128]), mean_x2_g = mean(d$x2[d$g == 128]))
}
analyze_block_140 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 129]), mean_x2_g = mean(d$x2[d$g == 129]))
}
analyze_block_141 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 130]), mean_x2_g = mean(d$x2[d$g == 130]))
}
analyze_block_142 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 131]), mean_x2_g = mean(d$x2[d$g == 131]))
}
analyze_block_143 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 132]), mean_x2_g = mean(d$x2[d$g == 132]))
}
analyze_block_144 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 133]), mean_x2_g = mean(d$x2[d$g == 133]))
}
analyze_block_145 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 134]), mean_x2_g = mean(d$x2[d$g == 134]))
}
analyze_block_146 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 135]), mean_x2_g = mean(d$x2[d$g == 135]))
}
analyze_block_147 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 136]), mean_x2_g = mean(d$x2[d$g == 136]))
}
analyze_block_148 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 137]), mean_x2_g = mean(d$x2[d$g == 137]))
}
analyze_block_149 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 138]), mean_x2_g = mean(d$x2[d$g == 138]))
}
analyze_block_150 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 139]), mean_x2_g = mean(d$x2[d$g == 139]))
}
analyze_block_151 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 140]), mean_x2_g = mean(d$x2[d$g == 140]))
}
analyze_block_152 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 141]), mean_x2_g = mean(d$x2[d$g == 141]))
}
analyze_block_153 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 142]), mean_x2_g = mean(d$x2[d$g == 142]))
}
analyze_block_154 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 143]), mean_x2_g = mean(d$x2[d$g == 143]))
}
analyze_block_155 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 144]), mean_x2_g = mean(d$x2[d$g == 144]))
}
analyze_block_156 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 145]), mean_x2_g = mean(d$x2[d$g == 145]))
}
analyze_block_157 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 146]), mean_x2_g = mean(d$x2[d$g == 146]))
}
analyze_block_158 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 147]), mean_x2_g = mean(d$x2[d$g == 147]))
}
analyze_block_159 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 148]), mean_x2_g = mean(d$x2[d$g == 148]))
}
analyze_block_160 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 149]), mean_x2_g = mean(d$x2[d$g == 149]))
}
analyze_block_161 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 150]), mean_x2_g = mean(d$x2[d$g == 150]))
}
analyze_block_162 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 151]), mean_x2_g = mean(d$x2[d$g == 151]))
}
analyze_block_163 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 152]), mean_x2_g = mean(d$x2[d$g == 152]))
}
analyze_block_164 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 153]), mean_x2_g = mean(d$x2[d$g == 153]))
}
analyze_block_165 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 154]), mean_x2_g = mean(d$x2[d$g == 154]))
}
analyze_block_166 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 155]), mean_x2_g = mean(d$x2[d$g == 155]))
}
analyze_block_167 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 156]), mean_x2_g = mean(d$x2[d$g == 156]))
}
analyze_block_168 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 157]), mean_x2_g = mean(d$x2[d$g == 157]))
}
analyze_block_169 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 158]), mean_x2_g = mean(d$x2[d$g == 158]))
}
analyze_block_170 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 159]), mean_x2_g = mean(d$x2[d$g == 159]))
}
analyze_block_171 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 160]), mean_x2_g = mean(d$x2[d$g == 160]))
}
analyze_block_172 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 161]), mean_x2_g = mean(d$x2[d$g == 161]))
}
analyze_block_173 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 162]), mean_x2_g = mean(d$x2[d$g == 162]))
}
analyze_block_174 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 163]), mean_x2_g = mean(d$x2[d$g == 163]))
}
analyze_block_175 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 164]), mean_x2_g = mean(d$x2[d$g == 1
