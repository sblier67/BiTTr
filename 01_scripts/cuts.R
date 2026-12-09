# Cuts

model = lmerTest::lmer(SR ~ full.treatment+planting_YN + (1|site),
                       data=sr.df,
                       REML=TRUE)

anova(model)
rand(model)