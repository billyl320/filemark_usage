# Analyze blocks 56-95

res_56 <- analyze_block_56(d)
res_57 <- {
  d$x1[d$x1 > 1] %>% 
    count() %>%
    as.list()
}
res_58 <- {
  d %>% 
    group_by(g) %>% 
    summarise(mean_y = mean(y)) %>%
    as.list()
}
res_59 <- analyze_block_59(d)
res_60 <- {
  d$x1 %>% 
    count() %>%
    as.list()
}
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- {
  d %>% 
    lm(y ~ x1 + x2, data = .) %>%
    tidy() %>%
    as.list()
}
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- {
  d$x1 %>% 
    sd() %>%
    as.numeric() %>%
    list(sdz = .) %>%
    list(mnz = mean(.))
}
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- {
  d$x1 %>% 
    sd() %>%
    as.numeric() %>%
    list(sdz = .) %>%
    list(mnz = mean(.))
}
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- {
  d$x1 %>% 
    count() %>%
    as.list()
}
res_86 <- analyze_block_86(d)
res_87 <- {
  mean(d$x3, na.rm = TRUE) %>%
    list(mu = .) %>%
    list(sdv = sd(d$x3, na.rm = TRUE)) %>%
    list(rng = range(d$x3))
}
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- {
  d$x1 %>% 
    count() %>%
    as.list()
}
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- {
  d$x1 %>% 
    count() %>%
    as.list()
}
