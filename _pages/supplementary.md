---
title: "Supplementary Materials"
permalink: /supplementary-materials/
excerpt: "Supplementary figures, tables, data and programs for papers by Keith Head"
author_profile: true
---

<div class="supp" markdown="1">

This page contains links to a set of figures, tables, and programs that we left out of the submitted versions of our papers because of space constraints or a judgement that they were of specialized interest.

## [Infant industry protection in the steel rail industry](http://www.sciencedirect.com/science/article/pii/0022199694900434)
{: #steel}

This was my job market paper and I remain fond of it. It estimates a model of the steel rail industry that is “structural enough” that I could use it for policy counterfactuals. The question of whether infant industry protection can be used predictably to improve welfare remains, I think, an important unresolved issue.

The [data in Stata 13 format](/files/supplementary/steel_rails.dta), a [file showing definitions and sources of variables](/files/supplementary/raildata.pdf), and the raw [text](/files/supplementary/steel_rails.txt) and [dictionary](/files/supplementary/steel_rails.dct) files.

## [Quality sorting and trade: Firm-level evidence for French wine](/files/publications/champ_restud_final.pdf)
{: #wine}

Crozet, Matthieu, Keith Head, and Thierry Mayer, *Review of Economic Studies*.

[Monte Carlo simulation of Tobit with log normal disturbances and an unknown censoring point](/files/supplementary/tobitsim.do)

[All Champagne regressions and means figures re-estimated using the red Burgundy data](/files/supplementary/champagne_burgundy.pdf)

## [From Beijing to Bentonville: Do Multinational Retailers Link Markets?](/files/publications/head_jing_swenson_final.pdf)
{: #superchain}

[Additional results and explanation](/files/supplementary/super_sup.pdf) not included in the working paper.

## [The erosion of colonial trade linkages after independence](/files/supplementary/erosion.pdf)
{: #erosion}

Head, K., T. Mayer and J. Ries, 2010, Journal of International Economics, 81(1):1-14.

The “square” gravity dataset for all world pairs of countries, 1948-2006.

All variables are described in the paper which you should turn to for details and reference when using this data. We also provide for replication purposes a smaller dataset, restricted to observations with non-missing trade flows. \[The original download links no longer work. CEPII maintains a current [Gravity database](http://www.cepii.fr/CEPII/en/bdd_modele/bdd_modele_item.asp?id=8), covering 1948–2020.\]

This paper introduces a method for estimating bilateral trade equations that we call the “method of Tetrads.” It has broad applicability to models with a bilateral dependent variable x(ij) which is modeled as a multiplicative function of two *monadic* terms, s(i) and m(j), and dyadic function d(ij) that depends on pairwise variables and a log-normal error term.

[Stata ado file for the tetrad regression.](/files/supplementary/tetrad.ado) You specify the regression you want to run and two countries to use as the “reference” countries k and “ell”; the i and j countries are given by another variable iso\_o (i) and iso\_d (j). See code for more info.

[Stata do file](/files/supplementary/revreg_table1.do) to run interactively to obtain results from columns 4-6 of Table 2 of our CEPR paper. You’ll need the old version of data set, col\_regfile08.dta, for this to work. Eventually we will be uploading the current version of the data, col\_regfile09.dta.

In the [current version](/files/supplementary/erosion.pdf) of the paper, we have specification (6) that estimates tetrads on a 30 different sets of reference pairs. For this specification we don’t show the actual standard errors, just the standard deviations of the estimates from the 30 regressions and also we show the range from the 10th to the 90th percentile. For these regressions you do not need to CGM standard errors which add a lot of time to the calculation. Hence we use [tetrad\_areg.ado](/files/supplementary/tetrad_areg.ado) which employs Stata’s areg command. The standard errors are not useful but the coefficients are the same as tetrad.ado would yield.

[This figure](/files/supplementary/indfreq.pdf) (deleted from the CEPR version to save space) shows the number of dyads (observations for exporter *i* and importer *j*) of positive bilateral trade flows in each year according to the timing of independence. We show four categories of colonial relationships: current colonies (solid lines) as well as former colonies after 1-19 years (long dashes), 20-49 years (shorter dashes), and more than 50 years (dots and dashes) of independence. The main point we draw from this figure is that sample sizes appear large enough to estimate the effects of varying numbers of years since independence. The bump up in trade dyads for current colonies arises because of increases in data availability in 1958 (France begins to report data on its dependencies) and 1960 (newly independent French colonies begin to report). The 1961 jump in dyads that have been independent 1-19 years is followed two decades later by a jump in the number of dyads with 20-49 years, as the African former French colonies “progress” through intervals of independence.

While the problems with estimating conditional-on-positive (COP) regressions are known, using Tobit as a way to integrate the zero trade observations is problematic. [Here](/files/supplementary/gr_tobit.pdf) we show the “bad” COP regressions followed by four different Tobits. The first table shows the tobit coefficients which are marginal effects in terms of the *latent* (unobserved) variable. Angrist and Pischke argue that the proper object of interest is the marginal effects for the observed dependent variable. These effects are always scaled down by a fixed proportion (related to the share of zeros) so we only show these marginal effects for subset of the regressors. The main takeaway from these tables is small reasonable changes in the method of implementing tobit yield serious changes in the results. Indeed COP lies between these results, suggesting it is not so bad after all.

Graphical methods help by showing what’s in the raw data but the challenge is to devise figures that *control* for other variables. That is, how do you make a two dimensional figure more like multiple regression? In this paper we present two figures that illustrate a method that may have broader applications. We compare trade of two colonies with their respective metropoles relative to a gravity benchmark given by the relative size of the metropole economies. We implemented [the method in R](/files/supplementary/compare_2cols.R) for more cases than would fit in the paper so here is a larger set of examples.

-   [Ivory Coast (France) and Ghana (UK)](/files/supplementary/compare_CIV_GHA.pdf) (in paper)
-   [Reunion (France) and Mauritius (UK)](/files/supplementary/compare_REU_MUS.pdf) (in paper)
-   [Guadeloupe (France) and Jamaica (UK)](/files/supplementary/compare_GLP_JAM.pdf) (not in paper)
-   [Madagascar (France) and Mozambique (Portugal)](/files/supplementary/compare_MDG_MOZ.pdf) (not in paper)
-   [Suriname (Netherlands) and Guyana (UK)](/files/supplementary/compare_SUR_GUY.pdf) (not in paper)
-   [Indonesia (Netherlands) and Malaysia (UK)](/files/supplementary/compare_IDN_MYS.pdf) (not in paper)

The algebra and programming for decomposing independence effects into how they affect trade from the metropole, siblings (which may or may not have exited the empire in the same year as the given country), and rest of world is explained briefly in words in [our paper](/files/supplementary/erosion.pdf) but the [full algebra](/files/supplementary/msr_algebra.pdf) underlying our subsection 4.6 results is shown here.

Figures showing the Metropole-Siblings-ROW effects for [amicable](/files/supplementary/freefig_msr_ami.pdf) and [hostile](/files/supplementary/freefig_msr_hos.pdf) separations.

## [FDI as an Outcome of the Market for Corporate Control: Theory and Evidence](/files/publications/control.pdf)
{: #control}

Head, Keith and John Ries, 2008, *Journal of International Economics*.

Our paper assumes that distance costs of FDI enter in a linear-in-logs (constant elasticity) formulation. We compare this to the non-parametric approach that Eaton and Kortum (2002) used for trade flows. They divide bilateral distances into six categories with thresholds (in miles) of 100, 375, 750, 1500, 3000, and 6000.

The results, generated in an [R program](/files/supplementary/compdist.R) for the two methods are compared graphically in PDF figures for [levels](/files/supplementary/eaton_dist_level_ols.pdf) and [logs](/files/supplementary/eaton_dist_log_ols.pdf). Confidence intervals for the category dummies are shown at the midpoint of each interval. These depend on the estimated standard error of each distance dummy. The figures also show the implied distance reduction under the linear in logs parametric approach. The midpoint of the first interval is normalized to zero under both approaches. The distance reduction is calculated as -theta ln (d\_k / d\_1) where d\_k are the six midpoints. The figures show that the parametric prediction always lies within the confidence intervals of the corresponding non-parametric category. In addition, the parametric equation obtains slightly higher R-squared and slightly lower RMSEs.

## [How remote is the offshoring threat?](/files/publications/services.pdf)
{: #services}

Head, Keith, Thierry Mayer, and John Ries, 2009, *European Economic Review*, 53(4):429-444. CEPR DP 6542.

Stata code for the two-step negative binomial QMLE. This specification regresses a non-negative flow variable (in levels, *not* in logs) on a right hand side specified with an “RHS” macro.

```stata
global RHS = "lgdp_o lgdp_d ld lang colony comleg"

glm flow_o $RHS   if flow_o>=0, family(nbinomial 1) robust irls
predict mhat
gen uhatsq = (flow_o-mhat)^2
gen mhatsq = mhat^2
gen y = uhatsq - mhat
reg y mhatsq, nocon
scalar etasq = _b[mhatsq]
drop y mhatsq mhat uhatsq
global a=etasq
glm flow_o $RHS  if flow_o>=0,family(nbinomial $a) robust irls
di "dist effect:" -_b[ld] " standard error:  " _se[ld]  " number of obs:" e(N) "etasq = " $a
```

Use of the two-step negative binomial QMLE for non-count data may not be a good idea because the estimates depend on the units. Poisson and Gamma QMLE results do not depend on the units of the dependent variable. See “Gravity, log of gravity and the ‘distance puzzle’” by Clement Bosquet and Herve Boulhol for a critique of using negative binomial QMLE for estimating gravity equations. These authors do not like Gamma QMLE either.

## [The Puzzling Persistence of the Distance Effect on Bilateral Trade](/files/publications/meta.pdf)
{: #meta}

Head, Keith and Anne-Celia Disdier, *Review of Economics and Statistics*, 2008.

Is there an objective criterion one can use for eliminating outliers from a single series? The whole practice of eliminating outliers is frowned upon by many. However, if you have a good reason to do so (we had wanted to graph the data and some of the outliers were so far out the graph would have been useless), it makes sense to follow an objective and replicable procedure: We used the [Grubbs test](http://www.itl.nist.gov/div898/handbook/eda/section3/eda35h.htm) which can be implemented in Stata using [this Stata .ado file](/files/supplementary/grubbs.ado) (Anne-Celia Disdier and I wrote the code. Let me know if you find bugs).

[Papers used in the meta analysis](/files/supplementary/meta_papers.pdf)

</div>
