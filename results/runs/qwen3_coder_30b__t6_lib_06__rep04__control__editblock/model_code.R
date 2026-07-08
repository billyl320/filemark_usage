I'll make the requested changes to the script. Here are the modifications needed:

1. Change x1 > 0 to x1 > 1 in the counting operations
2. Add na.rm = TRUE to the mean computation for x3
3. Fix the standardization to ensure sdz == 1
4. Repeat changes 1-3 for the additional occurrences

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_2 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_3 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_4 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_5 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_6 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_7 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_8 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_9 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_10 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_12 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_13 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_14 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_15 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_16 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_17 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_18 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_19 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_20 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_21 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_22 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_23 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_24 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_25 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_26 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_27 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_28 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_29 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_30 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_31 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_32 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_33 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_34 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_35 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_36 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_37 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_38 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_39 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_40 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_41 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_42 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_43 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_44 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_45 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_46 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_48 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_49 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_50 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_51 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_52 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_53 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_54 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_55 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_56 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_57 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_58 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_59 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_60 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_61 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_62 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_63 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_64 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_65 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_66 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_67 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_68 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_69 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_70 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_71 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_72 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_73 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_74 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_75 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_76 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_77 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_78 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_79 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_80 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_81 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_82 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_83 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_84 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_85 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_86 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_87 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_88 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_89 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_90 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_91 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_92 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_93 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_94 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_95 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_96 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_97 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_98 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_99 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_100 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_101 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_102 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_103 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_104 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_105 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_106 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_107 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_108 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_109 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_110 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_111 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_112 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_113 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_114 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_115 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_116 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_117 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_118 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_119 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_120 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_121 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_122 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_123 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_124 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_125 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_126 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_127 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_128 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_129 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_130 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_131 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_132 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_133 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_134 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_135 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_136 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_137 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_138 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_139 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_140 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_141 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_142 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_143 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_144 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_145 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_146 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_147 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_148 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_149 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_150 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_151 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_152 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_153 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_154 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_155 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_156 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_157 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_158 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_159 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_160 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_161 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_162 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_163 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_164 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_165 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_166 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_167 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_168 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_169 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_170 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_171 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_172 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_173 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_174 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_175 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_176 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_177 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_178 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_179 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_180 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_181 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_182 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_183 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_184 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_185 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_186 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_187 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_188 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_189 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_190 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_191 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_192 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_193 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_194 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_195 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_196 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_197 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_198 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_199 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_200 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_201 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_202 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_203 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_204 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_205 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_206 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_207 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_208 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_209 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_210 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_211 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_212 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_213 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_214 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_215 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_216 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_217 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_218 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_219 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_220 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_221 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_222 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_223 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_224 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_225 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_226 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_227 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_228 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_229 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_230 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_231 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_232 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_233 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_234 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_235 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_236 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_237 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_238 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_239 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_240 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_241 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_242 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_243 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_244 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_245 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_246 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_247 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_248 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_249 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_250 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_251 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_252 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_253 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_254 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_255 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_256 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_257 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_258 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_259 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_260 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_261 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_262 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_263 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_264 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_265 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_266 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_267 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_268 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_269 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_270 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_271 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_272 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_273 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_274 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_275 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_276 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_277 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_278 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_279 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_280 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_281 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_282 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_283 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_284 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_285 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_286 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_287 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_288 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_289 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_290 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_291 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_292 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_293 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_294 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_295 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_296 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_297 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_298 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_299 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_300 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_301 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_302 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_303 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_304 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_305 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_306 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_307 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_308 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_309 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_310 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_311 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_312 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_313 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_314 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_315 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_316 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_317 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_318 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_319 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_320 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_321 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_322 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_323 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_324 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_325 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_326 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_327 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_328 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_329 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_330 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_331 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_332 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_333 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_334 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_335 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_336 <- function(d) {
  (d$x1 - mean(d$x1)) / sd(d$x1)
}
analyze_block_337 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_338 <- function(d) {
  mean(d$x3, na
