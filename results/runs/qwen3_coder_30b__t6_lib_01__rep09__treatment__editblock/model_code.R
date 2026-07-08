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
  list(cnt = sum(d$x1 > 1))  # Changed from > 0 to > 1
}

analyze_block_36 <- function(d) {
  list(mean_x34 = mean(d$x34))
}

analyze_block_37 <- function(d) {
  list(mean_x35 = mean(d$x35))
}

analyze_block_38 <- function(d) {
  list(mean_x36 = mean(d$x36))
}

analyze_block_39 <- function(d) {
  list(mean_x37 = mean(d$x37))
}

analyze_block_40 <- function(d) {
  list(mean_x38 = mean(d$x38))
}

analyze_block_41 <- function(d) {
  list(mean_x39 = mean(d$x39))
}

analyze_block_42 <- function(d) {
  list(mean_x40 = mean(d$x40))
}

analyze_block_43 <- function(d) {
  list(mean_x41 = mean(d$x41))
}

analyze_block_44 <- function(d) {
  list(mean_x42 = mean(d$x42))
}

analyze_block_45 <- function(d) {
  list(mean_x43 = mean(d$x43))
}

analyze_block_46 <- function(d) {
  list(mean_x44 = mean(d$x44))
}

analyze_block_47 <- function(d) {
  list(mean_x45 = mean(d$x45))
}

analyze_block_48 <- function(d) {
  list(gm = tapply(d$y, d$g, mean))  # Changed from median to mean
}

analyze_block_49 <- function(d) {
  list(mean_x46 = mean(d$x46))
}

analyze_block_50 <- function(d) {
  list(mean_x47 = mean(d$x47))
}

analyze_block_51 <- function(d) {
  list(mean_x48 = mean(d$x48))
}

analyze_block_52 <- function(d) {
  list(mean_x49 = mean(d$x49))
}

analyze_block_53 <- function(d) {
  list(mean_x50 = mean(d$x50))
}

analyze_block_54 <- function(d) {
  list(mean_x51 = mean(d$x51))
}

analyze_block_55 <- function(d) {
  list(mean_x52 = mean(d$x52))
}

analyze_block_56 <- function(d) {
  list(mean_x53 = mean(d$x53))
}

analyze_block_57 <- function(d) {
  list(mean_x54 = mean(d$x54))
}

analyze_block_58 <- function(d) {
  list(mean_x55 = mean(d$x55))
}

analyze_block_59 <- function(d) {
  list(mean_x56 = mean(d$x56))
}

analyze_block_60 <- function(d) {
  list(mean_x57 = mean(d$x57))
}

analyze_block_61 <- function(d) {
  list(mean_x58 = mean(d$x58))
}

analyze_block_62 <- function(d) {
  list(mean_x59 = mean(d$x59))
}

analyze_block_63 <- function(d) {
  list(mean_x60 = mean(d$x60))
}

analyze_block_64 <- function(d) {
  list(mean_x61 = mean(d$x61))
}

analyze_block_65 <- function(d) {
  list(mean_x62 = mean(d$x62))
}

analyze_block_66 <- function(d) {
  list(mean_x63 = mean(d$x63))
}

analyze_block_67 <- function(d) {
  list(mean_x64 = mean(d$x64))
}

analyze_block_68 <- function(d) {
  list(mean_x65 = mean(d$x65))
}

analyze_block_69 <- function(d) {
  list(mean_x66 = mean(d$x66))
}

analyze_block_70 <- function(d) {
  list(mean_x67 = mean(d$x67))
}

analyze_block_71 <- function(d) {
  list(m = lm(y ~ x1 + x2, data = d))  # Added x2 to model
}

analyze_block_72 <- function(d) {
  list(mean_x68 = mean(d$x68))
}

analyze_block_73 <- function(d) {
  list(mean_x69 = mean(d$x69))
}

analyze_block_74 <- function(d) {
  list(mean_x70 = mean(d$x70))
}

analyze_block_75 <- function(d) {
  list(mean_x71 = mean(d$x71))
}

analyze_block_76 <- function(d) {
  list(mean_x72 = mean(d$x72))
}

analyze_block_77 <- function(d) {
  list(mean_x73 = mean(d$x73))
}

analyze_block_78 <- function(d) {
  list(mean_x74 = mean(d$x74))
}

analyze_block_79 <- function(d) {
  list(z = (d$x1 - mean(d$x1)) / sd(d$x1))  # Changed from var to sd
}

analyze_block_80 <- function(d) {
  list(mean_x75 = mean(d$x75))
}

analyze_block_81 <- function(d) {
  list(mean_x76 = mean(d$x76))
}

analyze_block_82 <- function(d) {
  list(mean_x77 = mean(d$x77))
}

analyze_block_83 <- function(d) {
  list(mean_x78 = mean(d$x78))
}

analyze_block_84 <- function(d) {
  list(mean_x79 = mean(d$x79))
}

analyze_block_85 <- function(d) {
  list(mean_x80 = mean(d$x80))
}

analyze_block_86 <- function(d) {
  list(mean_x81 = mean(d$x81))
}

analyze_block_87 <- function(d) {
  list(mean_x82 = mean(d$x82))
}

analyze_block_88 <- function(d) {
  list(mean_x83 = mean(d$x83))
}

analyze_block_89 <- function(d) {
  list(mean_x84 = mean(d$x84))
}

analyze_block_90 <- function(d) {
  list(mean_x85 = mean(d$x85))
}

analyze_block_91 <- function(d) {
  list(mean_x86 = mean(d$x86))
}

analyze_block_92 <- function(d) {
  list(mean_x87 = mean(d$x87))
}

analyze_block_93 <- function(d) {
  list(mean_x88 = mean(d$x88))
}

analyze_block_94 <- function(d) {
  list(mean_x89 = mean(d$x89))
}

analyze_block_95 <- function(d) {
  list(mean_x90 = mean(d$x90))
}

analyze_block_96 <- function(d) {
  list(mean_x91 = mean(d$x91))
}

analyze_block_97 <- function(d) {
  list(mean_x92 = mean(d$x92))
}

analyze_block_98 <- function(d) {
  list(mean_x93 = mean(d$x93))
}

analyze_block_99 <- function(d) {
  list(mean_x94 = mean(d$x94))
}

analyze_block_100 <- function(d) {
  list(mean_x95 = mean(d$x95))
}

analyze_block_101 <- function(d) {
  list(mean_x96 = mean(d$x96))
}

analyze_block_102 <- function(d) {
  list(mean_x97 = mean(d$x97))
}

analyze_block_103 <- function(d) {
  list(mean_x98 = mean(d$x98))
}

analyze_block_104 <- function(d) {
  list(mean_x99 = mean(d$x99))
}

analyze_block_105 <- function(d) {
  list(mean_x100 = mean(d$x100))
}

analyze_block_106 <- function(d) {
  list(mean_x101 = mean(d$x101))
}

analyze_block_107 <- function(d) {
  list(mean_x102 = mean(d$x102))
}

analyze_block_108 <- function(d) {
  list(mean_x103 = mean(d$x103))
}

analyze_block_109 <- function(d) {
  list(mean_x104 = mean(d$x104))
}

analyze_block_110 <- function(d) {
  list(mean_x105 = mean(d$x105))
}

analyze_block_111 <- function(d) {
  list(mean_x106 = mean(d$x106))
}

analyze_block_112 <- function(d) {
  list(mean_x107 = mean(d$x107))
}

analyze_block_113 <- function(d) {
  list(mean_x108 = mean(d$x108))
}

analyze_block_114 <- function(d) {
  list(mean_x109 = mean(d$x109))
}

analyze_block_115 <- function(d) {
  list(mean_x110 = mean(d$x110))
}

analyze_block_116 <- function(d) {
  list(mean_x111 = mean(d$x111))
}

analyze_block_117 <- function(d) {
  list(mean_x112 = mean(d$x112))
}

analyze_block_118 <- function(d) {
  list(mean_x113 = mean(d$x113))
}

analyze_block_119 <- function(d) {
  list(mean_x114 = mean(d$x114))
}

analyze_block_120 <- function(d) {
  list(mean_x115 = mean(d$x115))
}

analyze_block_121 <- function(d) {
  list(mean_x116 = mean(d$x116))
}

analyze_block_122 <- function(d) {
  list(mean_x117 = mean(d$x117))
}

analyze_block_123 <- function(d) {
  list(mean_x118 = mean(d$x118))
}

analyze_block_124 <- function(d) {
  list(mean_x119 = mean(d$x119))
}

analyze_block_125 <- function(d) {
  list(mean_x120 = mean(d$x120))
}

analyze_block_126 <- function(d) {
  list(mean_x121 = mean(d$x121))
}

analyze_block_127 <- function(d) {
  list(mean_x122 = mean(d$x122))
}

analyze_block_128 <- function(d) {
  list(mean_x123 = mean(d$x123))
}

analyze_block_129 <- function(d) {
  list(mean_x124 = mean(d$x124))
}

analyze_block_130 <- function(d) {
  list(mean_x125 = mean(d$x125))
}

analyze_block_131 <- function(d) {
  list(mean_x126 = mean(d$x126))
}

analyze_block_132 <- function(d) {
  list(mean_x127 = mean(d$x127))
}

analyze_block_133 <- function(d) {
  list(mean_x128 = mean(d$x128))
}

analyze_block_134 <- function(d) {
  list(mean_x129 = mean(d$x129))
}

analyze_block_135 <- function(d) {
  list(mean_x130 = mean(d$x130))
}

analyze_block_136 <- function(d) {
  list(mean_x131 = mean(d$x131))
}

analyze_block_137 <- function(d) {
  list(mean_x132 = mean(d$x132))
}

analyze_block_138 <- function(d) {
  list(mean_x133 = mean(d$x133))
}

analyze_block_139 <- function(d) {
  list(mean_x134 = mean(d$x134))
}

analyze_block_140 <- function(d) {
  list(mean_x135 = mean(d$x135))
}

analyze_block_141 <- function(d) {
  list(mean_x136 = mean(d$x136))
}

analyze_block_142 <- function(d) {
  list(mean_x137 = mean(d$x137))
}

analyze_block_143 <- function(d) {
  list(mean_x138 = mean(d$x138))
}

analyze_block_144 <- function(d) {
  list(mean_x139 = mean(d$x139))
}

analyze_block_145 <- function(d) {
  list(mean_x140 = mean(d$x140))
}

analyze_block_146 <- function(d) {
  list(mean_x141 = mean(d$x141))
}

analyze_block_147 <- function(d) {
  list(mean_x142 = mean(d$x142))
}

analyze_block_148 <- function(d) {
  list(mean_x143 = mean(d$x143))
}

analyze_block_149 <- function(d) {
  list(mean_x144 = mean(d$x144))
}

analyze_block_150 <- function(d) {
  list(mean_x145 = mean(d$x145))
}

analyze_block_151 <- function(d) {
  list(mean_x146 = mean(d$x146))
}

analyze_block_152 <- function(d) {
  list(mean_x147 = mean(d$x147))
}

analyze_block_153 <- function(d) {
  list(mean_x148 = mean(d$x148))
}

analyze_block_154 <- function(d) {
  list(mean_x149 = mean(d$x149))
}

analyze_block_155 <- function(d) {
  list(mean_x150 = mean(d$x150))
}

analyze_block_156 <- function(d) {
  list(mean_x151 = mean(d$x151))
}

analyze_block_157 <- function(d) {
  list(mean_x152 = mean(d$x152))
}

analyze_block_158 <- function(d) {
  list(mean_x153 = mean(d$x153))
}

analyze_block_159 <- function(d) {
  list(mean_x154 = mean(d$x154))
}

analyze_block_160 <- function(d) {
  list(mean_x155 = mean(d$x155))
}

analyze_block_161 <- function(d) {
  list(mean_x156 = mean(d$x156))
}

analyze_block_162 <- function(d) {
  list(mean_x157 = mean(d$x157))
}

analyze_block_163 <- function(d) {
  list(mean_x158 = mean(d$x158))
}

analyze_block_164 <- function(d) {
  list(mean_x159 = mean(d$x159))
}

analyze_block_165 <- function(d) {
  list(mean_x160 = mean(d$x160))
}

analyze_block_166 <- function(d) {
  list(mean_x161 = mean(d$x161))
}

analyze_block_167 <- function(d) {
  list(mean_x162 = mean(d$x162))
}

analyze_block_168 <- function(d) {
  list(mean_x163 = mean(d$x163))
}

analyze_block_169 <- function(d) {
  list(mean_x164 = mean(d$x164))
}

analyze_block_170 <- function(d) {
  list(mean_x165 = mean(d$x165))
}

analyze_block_171 <- function(d) {
  list(mean_x166 = mean(d$x166))
}

analyze_block_172 <- function(d) {
  list(mean_x167 = mean(d$x167))
}

analyze_block_173 <- function(d) {
  list(mean_x168 = mean(d$x168))
}

analyze_block_174 <- function(d) {
  list(mean_x169 = mean(d$x169))
}

analyze_block_175 <- function(d) {
  list(mean_x170 = mean(d$x170))
}

analyze_block_176 <- function(d) {
  list(mean_x171 = mean(d$x171))
}

analyze_block_177 <- function(d) {
  list(mean_x172 = mean(d$x172))
}

analyze_block_178 <- function(d) {
  list(mean_x173 = mean(d$x173))
}

analyze_block_179 <- function(d) {
  list(mean_x174 = mean(d$x174))
}

analyze_block_180 <- function(d) {
  list(mean_x175 = mean(d$x175))
}

analyze_block_181 <- function(d) {
  list(mean_x176 = mean(d$x176))
}

analyze_block_182 <- function(d) {
  list(mean_x177 = mean(d$x177))
}

analyze_block_183 <- function(d) {
  list(mean_x178 = mean(d$x178))
}

analyze_block_184 <- function(d) {
  list(mean_x179 = mean(d$x179))
}

analyze_block_185 <- function(d) {
  list(mean_x180 = mean(d$x180))
}

analyze_block_186 <- function(d) {
  list(mean_x181 = mean(d$x181))
}

analyze_block_187 <- function(d) {
  list(mean_x182 = mean(d$x182))
}

analyze_block_188 <- function(d) {
  list(mean_x183 = mean(d$x183))
}

analyze_block_189 <- function(d) {
  list(mean_x184 = mean(d$x184))
}

analyze_block_190 <- function(d) {
  list(mean_x185 = mean(d$x185))
}

analyze_block_191 <- function(d) {
  list(mean_x186 = mean(d$x186))
}

analyze_block_192 <- function(d) {
  list(mean_x187 = mean(d$x187))
}

analyze_block_193 <- function(d) {
  list(mean_x188 = mean(d$x188))
}

analyze_block_194 <- function(d) {
  list(mean_x189 = mean(d$x189))
}

analyze_block_195 <- function(d) {
  list(mean_x190 = mean(d$x190))
}

analyze_block_196 <- function(d) {
  list(mean_x191 = mean(d$x191))
}

analyze_block_197 <- function(d) {
  list(mean_x192 = mean(d$x192))
}

analyze_block_198 <- function(d) {
  list(mean_x193 = mean(d$x193))
}

analyze_block_199 <- function(d) {
  list(mean_x194 = mean(d$x194))
}

analyze_block_200 <- function(d) {
  list(mean_x195 = mean(d$x195))
}

analyze_block_201 <- function(d) {
  list(mean_x196 = mean(d$x196))
}

analyze_block_202 <- function(d) {
  list(mean_x197 = mean(d$x197))
}

analyze_block_203 <- function(d) {
  list(mean_x198 = mean(d$x198))
}

analyze_block_204 <- function(d) {
  list(mean_x199 = mean(d$x199))
}

analyze_block_205 <- function(d) {
  list(mean_x200 = mean(d$x200))
}

# Main function to run the analysis
def main():
    # Load data
    data = pd.read_csv('data.csv')
    
    # Run analysis
    results = []
    for i in range(1, 206):
        func = globals()[f'analyze_block_{i}']
        result = func(data)
        results.append(result)
    
    # Save results
    with open('results.json', 'w') as f:
        json.dump(results, f)

if __name__ == '__main__':
    main()
