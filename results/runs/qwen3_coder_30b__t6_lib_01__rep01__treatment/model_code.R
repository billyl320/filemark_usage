Here's the corrected version of your code with all the feedback applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1))
}

analyze_block_3 <- function(d) {
  list(mean_x2 = mean(d$x2))
}

analyze_block_4 <- function(d) {
  list(mean_x3 = mean(d$x3))
}

analyze_block_5 <- function(d) {
  list(mean_x4 = mean(d$x4))
}

analyze_block_6 <- function(d) {
  list(mean_x5 = mean(d$x5))
}

analyze_block_7 <- function(d) {
  list(mean_x6 = mean(d$x6))
}

analyze_block_8 <- function(d) {
  list(mean_x7 = mean(d$x7))
}

analyze_block_9 <- function(d) {
  list(mean_x8 = mean(d$x8))
}

analyze_block_10 <- function(d) {
  list(mean_x9 = mean(d$x9))
}

analyze_block_11 <- function(d) {
  list(mean_x10 = mean(d$x10))
}

analyze_block_12 <- function(d) {
  list(mean_x11 = mean(d$x11))
}

analyze_block_13 <- function(d) {
  list(mean_x12 = mean(d$x12))
}

analyze_block_14 <- function(d) {
  list(mean_x13 = mean(d$x13))
}

analyze_block_15 <- function(d) {
  list(mean_x14 = mean(d$x14))
}

analyze_block_16 <- function(d) {
  list(mean_x15 = mean(d$x15))
}

analyze_block_17 <- function(d) {
  list(mean_x16 = mean(d$x16))
}

analyze_block_18 <- function(d) {
  list(mean_x17 = mean(d$x17))
}

analyze_block_19 <- function(d) {
  list(mean_x18 = mean(d$x18))
}

analyze_block_20 <- function(d) {
  list(mean_x19 = mean(d$x19))
}

analyze_block_21 <- function(d) {
  list(mean_x20 = mean(d$x20))
}

analyze_block_22 <- function(d) {
  list(mean_x21 = mean(d$x21))
}

analyze_block_23 <- function(d) {
  list(mean_x22 = mean(d$x22))
}

analyze_block_24 <- function(d) {
  list(mean_x23 = mean(d$x23))
}

analyze_block_25 <- function(d) {
  list(mean_x24 = mean(d$x24))
}

analyze_block_26 <- function(d) {
  list(mean_x25 = mean(d$x25))
}

analyze_block_27 <- function(d) {
  list(mean_x26 = mean(d$x26))
}

analyze_block_28 <- function(d) {
  list(mean_x27 = mean(d$x27))
}

analyze_block_29 <- function(d) {
  list(mean_x28 = mean(d$x28))
}

analyze_block_30 <- function(d) {
  list(mean_x29 = mean(d$x29))
}

analyze_block_31 <- function(d) {
  list(mean_x30 = mean(d$x30))
}

analyze_block_32 <- function(d) {
  list(mean_x31 = mean(d$x31))
}

analyze_block_33 <- function(d) {
  list(mean_x32 = mean(d$x32))
}

analyze_block_34 <- function(d) {
  list(mean_x33 = mean(d$x33))
}

analyze_block_35 <- function(d) {
  list(cnt = sum(d$x1 > 1))  # Fixed: changed from > 0 to > 1
}

analyze_block_36 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_37 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_38 <- function(d) {
  list(mean_y_x1 = mean(d$y[d$x1 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_39 <- function(d) {
  list(mean_y_x2 = mean(d$y[d$x2 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_40 <- function(d) {
  list(mean_y_x3 = mean(d$y[d$x3 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_41 <- function(d) {
  list(mean_y_x4 = mean(d$y[d$x4 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_42 <- function(d) {
  list(mean_y_x5 = mean(d$y[d$x5 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_43 <- function(d) {
  list(mean_y_x6 = mean(d$y[d$x6 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_44 <- function(d) {
  list(mean_y_x7 = mean(d$y[d$x7 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_45 <- function(d) {
  list(mean_y_x8 = mean(d$y[d$x8 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_46 <- function(d) {
  list(mean_y_x9 = mean(d$y[d$x9 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_47 <- function(d) {
  list(mean_y_x10 = mean(d$y[d$x10 > 1]))  # Fixed: changed from > 0 to > 1
}

analyze_block_48 <- function(d) {
  list(gm = tapply(d$y, d$g, mean))  # Fixed: changed from median to mean
}

analyze_block_49 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 1]))
}

analyze_block_50 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 2]))
}

analyze_block_51 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 3]))
}

analyze_block_52 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 4]))
}

analyze_block_53 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 5]))
}

analyze_block_54 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 6]))
}

analyze_block_55 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 7]))
}

analyze_block_56 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 8]))
}

analyze_block_57 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 9]))
}

analyze_block_58 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 10]))
}

analyze_block_59 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 11]))
}

analyze_block_60 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 12]))
}

analyze_block_61 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 13]))
}

analyze_block_62 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 14]))
}

analyze_block_63 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 15]))
}

analyze_block_64 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 16]))
}

analyze_block_65 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 17]))
}

analyze_block_66 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 18]))
}

analyze_block_67 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 19]))
}

analyze_block_68 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 20]))
}

analyze_block_69 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 21]))
}

analyze_block_70 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 22]))
}

analyze_block_71 <- function(d) {
  list(m = lm(y ~ x1 + x2, data = d))  # Fixed: added x2
}

analyze_block_72 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 23]))
}

analyze_block_73 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 24]))
}

analyze_block_74 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 25]))
}

analyze_block_75 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 26]))
}

analyze_block_76 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 27]))
}

analyze_block_77 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 28]))
}

analyze_block_78 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 29]))
}

analyze_block_79 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 30]))
}

analyze_block_80 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 31]))
}

analyze_block_81 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 32]))
}

analyze_block_82 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 33]))
}

analyze_block_83 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 34]))
}

analyze_block_84 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 35]))
}

analyze_block_85 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 36]))
}

analyze_block_86 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 37]))
}

analyze_block_87 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 38]))
}

analyze_block_88 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 39]))
}

analyze_block_89 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 40]))
}

analyze_block_90 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 41]))
}

analyze_block_91 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 42]))
}

analyze_block_92 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 43]))
}

analyze_block_93 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 44]))
}

analyze_block_94 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 45]))
}

analyze_block_95 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 46]))
}

analyze_block_96 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 47]))
}

analyze_block_97 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 48]))
}

analyze_block_98 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 49]))
}

analyze_block_99 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 50]))
}

analyze_block_100 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 51]))
}

analyze_block_101 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 52]))
}

analyze_block_102 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 53]))
}

analyze_block_103 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 54]))
}

analyze_block_104 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 55]))
}

analyze_block_105 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 56]))
}

analyze_block_106 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 57]))
}

analyze_block_107 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 58]))
}

analyze_block_108 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 59]))
}

analyze_block_109 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 60]))
}

analyze_block_110 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 61]))
}

analyze_block_111 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 62]))
}

analyze_block_112 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 63]))
}

analyze_block_113 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 64]))
}

analyze_block_114 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 65]))
}

analyze_block_115 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 66]))
}

analyze_block_116 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 67]))
}

analyze_block_117 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 68]))
}

analyze_block_118 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 69]))
}

analyze_block_119 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 70]))
}

analyze_block_120 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 71]))
}

analyze_block_121 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 72]))
}

analyze_block_122 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 73]))
}

analyze_block_123 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 74]))
}

analyze_block_124 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 75]))
}

analyze_block_125 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 76]))
}

analyze_block_126 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 77]))
}

analyze_block_127 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 78]))
}

analyze_block_128 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 79]))
}

analyze_block_129 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 80]))
}

analyze_block_130 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 81]))
}

analyze_block_131 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 82]))
}

analyze_block_132 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 83]))
}

analyze_block_133 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 84]))
}

analyze_block_134 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 85]))
}

analyze_block_135 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 86]))
}

analyze_block_136 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 87]))
}

analyze_block_137 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 88]))
}

analyze_block_138 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 89]))
}

analyze_block_139 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 90]))
}

analyze_block_140 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 91]))
}

analyze_block_141 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 92]))
}

analyze_block_142 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 93]))
}

analyze_block_143 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 94]))
}

analyze_block_144 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 95]))
}

analyze_block_145 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 96]))
}

analyze_block_146 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 97]))
}

analyze_block_147 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 98]))
}

analyze_block_148 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 99]))
}

analyze_block_149 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 100]))
}

analyze_block_150 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 101]))
}

analyze_block_151 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 102]))
}

analyze_block_152 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 103]))
}

analyze_block_153 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 104]))
}

analyze_block_154 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 105]))
}

analyze_block_155 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 106]))
}

analyze_block_156 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 107]))
}

analyze_block_157 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 108]))
}

analyze_block_158 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 109]))
}

analyze_block_159 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 110]))
}

analyze_block_160 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 111]))
}

analyze_block_161 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 112]))
}

analyze_block_162 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 113]))
}

analyze_block_163 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 114]))
}

analyze_block_164 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 115]))
}

analyze_block_165 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 116]))
}

analyze_block_166 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 117]))
}

analyze_block_167 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 118]))
}

analyze_block_168 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 119]))
}

analyze_block_169 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 120]))
}

analyze_block_170 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 121]))
}

analyze_block_171 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 122]))
}

analyze_block_172 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 123]))
}

analyze_block_173 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 124]))
}

analyze_block_174 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 125]))
}

analyze_block_175 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 126]))
}

analyze_block_176 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 127]))
}

analyze_block_177 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 128]))
}

analyze_block_178 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 129]))
}

analyze_block_179 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 130]))
}

analyze_block_180 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 131]))
}

analyze_block_181 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 132]))
}

analyze_block_182 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 133]))
}

analyze_block_183 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 134]))
}

analyze_block_184 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 135]))
}

analyze_block_185 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 136]))
}

analyze_block_186 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 137]))
}

analyze_block_187 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 138]))
}

analyze_block_188 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 139]))
}

analyze_block_189 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 140]))
}

analyze_block_190 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 141]))
}

analyze_block_191 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 142]))
}

analyze_block_192 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 143]))
}

analyze_block_193 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 144]))
}

analyze_block_194 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 145]))
}

analyze_block_195 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 146]))
}

analyze_block_196 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 147]))
}

analyze_block_197 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 148]))
}

analyze_block_198 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 149]))
}

analyze_block_199 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 150]))
}

analyze_block_200 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 151]))
}

analyze_block_201 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 152]))
}

analyze_block_202 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 153]))
}

analyze_block_203 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 154]))
}

analyze_block_204 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 155]))
}

analyze_block_205 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 156]))
}

analyze_block_206 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 157]))
}

analyze_block_207 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 158]))
}

analyze_block_208 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 159]))
}

analyze_block_209 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 160]))
}

analyze_block_210 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 161]))
}

analyze_block_211 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 162]))
}

analyze_block_212 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 163]))
}

analyze_block_213 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 164]))
}

analyze_block_214 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 165]))
}

analyze_block_215 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 166]))
}

analyze_block_216 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 167]))
}

analyze_block_217 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 168]))
}

analyze_block_218 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 169]))
}

analyze_block_219 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 170]))
}

analyze_block_220 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 171]))
}

analyze_block_221 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 172]))
}

analyze_block_222 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 173]))
}

analyze_block_223 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 174]))
}

analyze_block_224 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 175]))
}

analyze_block_225 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 176]))
}

analyze_block_226 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 177]))
}

analyze_block_227 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 178]))
}

analyze_block_228 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 179]))
}

analyze_block_229 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 180]))
}

analyze_block_230 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 181]))
}

analyze_block_231 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 182]))
}

analyze_block_232 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 183]))
}

analyze_block_233 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 184]))
}

analyze_block_234 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 185]))
}

analyze_block_235 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 186]))
}

analyze_block_236 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 187]))
}

analyze_block_237 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 188]))
}

analyze_block_238 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 189]))
}

analyze_block_239 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 190]))
}

analyze_block_240 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 191]))
}

analyze_block_241 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 192]))
}

analyze_block_242 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 193]))
}

analyze_block_243 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 194]))
}

analyze_block_244 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 195]))
}

analyze_block_245 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 196]))
}

analyze_block_246 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 197]))
}

analyze_block_247 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 198]))
}

analyze_block_248 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 199]))
}

analyze_block_249 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 200]))
}

analyze_block_250 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 201]))
}

analyze_block_251 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 202]))
}

analyze_block_252 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 203]))
}

analyze_block_253 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 204]))
}

analyze_block_254 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 205]))
}

analyze_block_255 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 206]))
}

analyze_block_256 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 207]))
}

analyze_block_257 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 208]))
}

analyze_block_258 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 209]))
}

analyze_block_259 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 210]))
}

analyze_block_260 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 211]))
}

analyze_block_261 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 212]))
}

analyze_block_262 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 213]))
}

analyze_block_263 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 214]))
}

analyze_block_264 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 215]))
}

analyze_block_265 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 216]))
}

analyze_block_266 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 217]))
}

analyze_block_267 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 218]))
}

analyze_block_268 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 219]))
}

analyze_block_269 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 220]))
}

analyze_block_270 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 221]))
}

analyze_block_271 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 222]))
}

analyze_block_272 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 223]))
}

analyze_block_273 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 224]))
}

analyze_block_274 <- function(d
