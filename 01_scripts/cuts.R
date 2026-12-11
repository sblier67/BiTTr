# Cuts

model = lmerTest::lmer(SR ~ full.treatment+planting_YN + (1|site),
                       data=sr.df,
                       REML=TRUE)

anova(model)
rand(model)

```{r}
set.seed(42)
ordiplot(comm.bc.mds)
# calculate and plot environmental variable correlations with the axes
# use the subset of metadata that are environmental data
plot(envfit(comm.bc.mds, sr.df[,4]))
```

```{r}
ordiplot(comm.bc.mds)
# calculate and plot environmental variable correlations with the axes
# use the subset of metadata that are environmental data
treatment.fit <- envfit(comm.bc.mds, sr.df[,4])
treatment.fit
plot(envfit(comm.bc.mds, sr.df[,4]))
```

Could make plot following: https://tidyecology.com/posts/envfit-and-permanova/
  
  ```{r}
traits.log <- log10(trait.filtered.1)
pairs(traits.log)
```

model = lmerTest::lmer(mpd.obs.z ~ treatment + (1|site),
                       data=comm.sesmpd.traits,
                       REML=TRUE)
anova(model)
rand(model)

model = lmerTest::lmer(mntd.obs.z ~ treatment + (1|site),
                       data=comm.sesmntd.traits,
                       REML=TRUE)
anova(model)
rand(model)