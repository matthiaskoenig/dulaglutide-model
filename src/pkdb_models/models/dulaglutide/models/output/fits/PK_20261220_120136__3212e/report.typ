#set page(paper: "a4", margin: 2cm)
#set text(size: 10pt)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
// a table longer than a page continues on the next page, its
// caption above it and its header repeated
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: table): set figure.caption(position: top)

#align(center, text(size: 16pt, weight: "bold")[Dulaglutide PBPK\/PD model: fit PK])

= Methods: Dulaglutide PBPK\/PD model: fit PK

== Parameters and data

6 parameters were optimized: clearance per volume DULCAT \[1\/min\] (#raw("LI__DULCAT_k")), tissue to plasma coefficient dul (#raw("Kp_dul")), whole-body exchange dul \[l\/min\] (#raw("ftissue_dul")), absorption rate dul (subcutaneous) \[1\/hr\] (#raw("ka_sc_dul")), fraction absorbed dul (subcutaneous) (#raw("f_sc_dul")) and estimated noise (s) of the group 'Carm\_dul' (#raw("sigma_s__Carm_dul")). The parameters of the adopted fit PD\_20261211\_213651\_\_845eb were fixed at their fitted values.

A fit mapping is a curve of a study, the data and the observable of the model it is compared with. The fit has 17 fit mappings of training data with 149 data points, whose residuals enter the objective; and 22 fit mappings of validation data with 215 data points, which were simulated and evaluated with the fitted parameters but not fitted. The fit was set up and run with sbmlsim #cite(<Koenig2026_sbmlsim>).

== Objective function

The parameters were estimated by maximum likelihood, minimizing the negative log-likelihood

$ F(arrow(p)) = -sum_k sum_i log pi(m_(i,k) | y_(i,k)(arrow(p)), s_(i,k)(arrow(p))) $

where $k$ runs over the fit mappings of the training data and $i$ over their data points, $m_(i,k)$ is the measured value, $y_(i,k)$ the simulation, the median of the distribution of the noise, and $s_(i,k)$ the scale of the noise, the value of the noise formula of the fit mapping (PEtab v2). 17 fit mappings of the training data have the noise of an error model: the standard deviation of the data (a standard error converted with the count of its row, of the logarithm for log-normal noise, 0 without an error) is the known part of the scale, sqrt(sd^2 + sigma^2), and the estimated part sigma, additive (sigma\_a), proportional to the simulation (sigma\_b \* y) or of the logarithm (sigma\_s), is a parameter of the fit shared by the fit mappings of a group of observables. A fit mapping without a noise model of its own has normal noise with the standard deviation of its data as the scale (a standard error converted with the count of its row), log-normal noise with the logarithm of the geometric standard deviation for geometric means, and the mean of the absolute values of its data as the scale of data without errors.

The negative log density of a measurement with log-normal noise is

$ -log pi = 1/2 log(2 pi s^2 m^2) + 1/2 ((ln m - ln y) / s)^2 $

The parameters of the noise formulas, #raw("sigma_s__Carm_dul"), were estimated with the parameters of the model. The residual type, the weights and the loss function of the settings do not enter the objective, its value is the negative log-likelihood.

== Optimization

The optimizer searched the parameters in log10 space within their bounds; bounds, values and intervals are given in the units of the fit parameters, the units of the table of the parameters.

The objective was minimized in 120 runs with the trust region reflective method #cite(<Branch1999>) of sbmlsim-core, the algorithm of the least squares optimizer of SciPy #cite(<Virtanen2020>), with a Jacobian of finite forward differences with an automatic integration-noise-aware step scaled by the coordinate magnitude, with a unit floor. A run stopped at the tolerances of the change of the cost, of the parameters and of the gradient, ftol \= $10^(-6)$, xtol \= $10^(-6)$ and gtol \= $10^(-6)$, or after 600 evaluations.

The start values of the runs were drawn by latin hypercube sampling #cite(<McKay1979>) log-uniformly, i.e. uniformly in the logarithm of the parameters, within their bounds, with the seed 1234.

The convergence of the runs was assessed from the waterfall plot of their final costs, and the parameter set with the lowest cost was used.

The models were simulated with sbmlsim-core and its integrator CVODE #cite(<Hindmarsh2005>) with the relative tolerance $10^(-6)$ and the absolute tolerance $10^(-6)$, which for a species in a concentration is multiplied by the initial volume of its compartment, and 36 states of its own. A data point at the time of a change after the start of a simulation, e.g. a dose or the reset of a collection, was compared with the state before the change, except the first data point of a curve with data at later times, which starts a collection and was compared with the state after the change.

== Goodness of fit

The goodness of fit is given per kind of data (training data and validation data) by metrics over its $n$ data points with the residuals $e_i = y_i - f(x_i, hat(arrow(p)))$ at the fitted parameters $hat(arrow(p))$, the mean squared error, its root and the root mean squared error normalized by the mean $overline(y)_(k(i))$ of the data of the curve of a point:

$ "MSE" = 1/n sum_(i=1)^n e_i^2, quad "RMSE" = sqrt("MSE"), quad "NRMSE" = sqrt(1/n sum_(i=1)^n (e_i / overline(y)_(k(i)))^2) $

The root mean square of the residuals of the objective, i.e. what the fit minimizes, and the coefficient of determination:

$ "RMSE"_w = sqrt(1/n sum_(i=1)^n rho(w_i r_i^2)), quad R^2 = 1 - (sum_i e_i^2) / (sum_i (y_i - overline(y))^2) $

The predictions of a non-linear model are no linear regression of the data, so $R^2$ can be negative: the prediction is worse than the mean of the data. The information criteria of Akaike #cite(<Akaike1974>) and Schwarz #cite(<Schwarz1978>) with the number $n_p$ of fitted parameters are those of a least squares fit with normally distributed residuals, up to an additive constant, so only differences between models fitted to the same data are meaningful:

$ "AIC" = n ln("MSE") + 2 n_p, quad "BIC" = n ln("MSE") + n_p ln(n) $

The percentage of the data points whose prediction $f_i = f(x_i, hat(arrow(p)))$ lies within twofold of the data is taken over the $n_(+)$ data points with positive data $y_i > 0$ and a positive prediction $f_i > 0$; the others have no ratio and are not counted, and a kind of data without such a point has no percentage:

$ P_2 = 100 / n_(+) abs(\{ i : 1/2 <= f_i / y_i <= 2 \}) $

The goodness of fit plot shows the predictions against the data on logarithmic axes, with the lines of twofold $f = 2y$ and $f = y/2$. The Bland-Altman plot #cite(<Bland1986>) shows the ratio of prediction and data as $d_i = log_10(f_i / y_i)$ against the geometric mean $sqrt(f_i y_i)$ for the data points with positive values, with the bias $overline(d)$ and the limits of agreement $overline(d) plus.minus 1.96 s_d$, with the sample standard deviation $s_d$ of $d_i$, of the training data; they are read as the fold factors $10^(overline(d))$ and $10^(overline(d) plus.minus 1.96 s_d)$.

== Identifiability

The identifiability of the parameters was analysed with the profile likelihood #cite(<Raue2009>) #cite(<Kreutz2013>). The profile of a parameter is the lowest objective with the parameter fixed:

$ "PL"(p_j) = min_(p_(l != j)) F(arrow(p)) $

At every point of a scan the other parameters were re-optimized from the previous point with the least squares optimizer of SciPy, which sbmlsim-core runs with an automatic integration-noise-aware step of 0.001 times the coordinate magnitude, with a unit floor. A scan ran from the optimum in both directions in the space of the optimizer, with steps in decades of the parameter, starting at the scale of its parameter, $sqrt(2 Delta F_max) "SE"_j$ with the standard error of the Fisher information at the optimum and the largest rise of a step $Delta F_max$, or at 0.1 without a standard error. A step which raised the objective by more than 0.2 of the distance between the objective at the optimum and the threshold, $Delta F_max$, was reduced by the curvature its rise $Delta F$ gives, to $h sqrt(Delta F_max / (2 Delta F))$, and repeated, down to 0.01, and the step after one which raised it by less than that divided by the factor 2 was enlarged by the factor, up to 1. A scan stopped at the threshold, at the bound of the parameter, at a point which failed or after 50 points.

The confidence intervals are the values at which the profile crosses the threshold of the likelihood ratio test

$ F_"thr" = F_"min" + chi^2_alpha ("df") / 2 $

with $F_"min"$ the lowest objective of the fit and of all profiles and $chi^2_alpha ("df")$ the quantile of the $chi^2$ distribution at the confidence level $alpha = 0.95$ with df \= 1 degrees of freedom, i.e. 1.92 above the lowest objective. The threshold has this confidence level if $F$ is the negative log-likelihood of the data up to a constant, i.e. if the weighted residuals are independent and normally distributed with unit variance; otherwise the level is approximate. A crossing is interpolated between two points of the profile, on the logarithm of a parameter on a logarithmic scale. A parameter is identifiable if its profile reaches the threshold within the scan on both sides of the optimum, i.e. its confidence interval is finite; practically non-identifiable towards the lower bound if its profile reaches the threshold above the optimum but not below it within the scan, which ends at the lower bound or after 50 points; practically non-identifiable towards the upper bound if its profile reaches the threshold below the optimum but not above it within the scan, which ends at the upper bound or after 50 points; practically non-identifiable if its profile reaches the threshold on neither side within the scans, which end at the bounds or after 50 points, and is not flat; structurally non-identifiable if its profile is flat on both sides; and not converged if a profile of the fit found an objective below the objective of the fit by more than the threshold, a better optimum: the fit did not converge, the fitted point lies outside of the confidence region and none of its parameters has a confidence interval. A side of a profile is flat if it rises by less than 0.05 of the distance between the lowest objective and the threshold, and a profile with a point which failed or did not converge is not classified. The profile likelihood is preferred over the intervals of the Fisher information, its intervals are invariant under a transformation of the parameters and can be asymmetric #cite(<Wieland2021>).

The Fisher information is the local alternative to the profiles: it is the Gauss-Newton approximation of the curvature of the objective at the optimum, from the Jacobian $J$ of the residuals of the likelihood of the training data, in units of the scale of the noise, without the priors, with respect to the parameters $arrow(p)$ in the space of the optimizer, the forward sensitivities which sbmlsim-core integrates with the states:

$ I = J^top J, quad "cov" = I^(-1) $

The residuals of the likelihood are in units of the noise, so the covariance is not scaled by a variance of the residuals; the information is the one of 149 measurements. The information has rank 6 of 6, the number of its eigenvalues above $10^(-8)$ of the largest one, and the condition number 383; the covariance of an information of a lower rank is computed with the pseudo-inverse. The Wald intervals are $hat(p)_j plus.minus z_((1+alpha)/2) "SE"_j$ with the quantile of the standard normal and the standard errors $"SE"_j = sqrt("cov"_(j j))$ at the confidence level $alpha = 0.95$, transformed back into the units of the fit parameters.

== Provenance

The fit PK\_20261220\_120136\_\_3212e was run on 2026-12-20 12:01:41 UTC with sbmlsim 0.85.0 #cite(<Koenig2026_sbmlsim>), sbmlsim-core 0.99.0, SciPy 1.18.1 #cite(<Virtanen2020>), NumPy 2.5.5 #cite(<Harris2020>) and Python 3.14.10 (seed 1234). The models and data were those of commit #raw("6c465a80933f093ece25ce12159c278ce53de177") of #raw("https://github.com/matthiaskoenig/pkdb_models"); their SHA-256 checksums are listed in #ref(<tab:checksums:PK_20261220_120136__3212e>). The fit kept the values #raw("Emax_glp1_fpg") \= 0.630876, #raw("EC50_glp1_fpg") \= $3.54 dot 10^(-7)$, #raw("k_fpg") \= $2.73 dot 10^(-4)$, #raw("f_trial_fpg") \= 0.0434324, #raw("k_hb_deg") \= $2.26 dot 10^(-5)$, #raw("Emax_SAT_glp1") \= 0.328329, #raw("EC50_SAT_glp1") \= $9.67 dot 10^(-7)$ and #raw("k_SAT_glp1") \= $1.58 dot 10^(-5)$ of the model fixed.

#figure(
  table(
  columns: 2,
  align: (left, left,),
  table.header([File], [SHA-256]),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_Fig1.tsv"),
  raw("91812b49324a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_Fig2.tsv"),
  raw("0ec0aacf5322..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_Tab1.tsv"),
  raw("baf59bbd9d1d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_TabGroups.tsv"),
  raw("1745fb4d02ed..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_TabInterventions.tsv"),
  raw("ed9cfff99fb4..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011/.Barrington2011_study.json"),
  raw("26a4fd93a597..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_Fig1.tsv"),
  raw("64ce3de8a3ee..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_Fig2.tsv"),
  raw("e0bf8b42a9d2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_Fig3.tsv"),
  raw("1244304a5239..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_TabGroups.tsv"),
  raw("d6abdd3188bd..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_TabInterventions.tsv"),
  raw("49cd501b9bdf..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Barrington2011a/.Barrington2011a_study.json"),
  raw("ff1306e15eea..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Blonde2015/.Blonde2015_Fig2.tsv"),
  raw("c4df239f08ca..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Blonde2015/.Blonde2015_TabGroups.tsv"),
  raw("27701940adaa..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Blonde2015/.Blonde2015_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Blonde2015/.Blonde2015_TabInterventions.tsv"),
  raw("eb658c6bb82d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Blonde2015/.Blonde2015_study.json"),
  raw("d5fb93608e16..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_Fig2.tsv"),
  raw("b00a266ee34d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_TabGroups.tsv"),
  raw("88f8ef5d5ae6..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_TabInterventions.tsv"),
  raw("574aeec0c8c4..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_TabText1.tsv"),
  raw("cb436f6bf80d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Chen2018/.Chen2018_study.json"),
  raw("781360d0bd6e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_Fig2.tsv"),
  raw("88b0025e0dc9..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_Tab2.tsv"),
  raw("2b06fe5a676f..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_TabGroups.tsv"),
  raw("febcb09c29cd..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_TabInterventions.tsv"),
  raw("bdacf40ffd5c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2014/.Dungan2014_study.json"),
  raw("f6c5c1dcee3a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_Fig2.tsv"),
  raw("c5ae2b11cc2c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_TabGroups.tsv"),
  raw("0c9fec639331..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_TabInterventions.tsv"),
  raw("4cd3827de799..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_TabText1.tsv"),
  raw("d20767627ec9..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Dungan2016/.Dungan2016_study.json"),
  raw("6ea2b62e84e8..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_Fig21.tsv"),
  raw("de6827fddd60..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_Fig42.tsv"),
  raw("c9146b4f30c3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_Tab46.tsv"),
  raw("685450a2b246..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_TabGroups.tsv"),
  raw("7f25e075dbe2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_TabIndividuals.tsv"),
  raw("24af1fa02471..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_TabInterventions.tsv"),
  raw("e39f07c26067..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCM/.FDAGBCM_study.json"),
  raw("78c9945c745a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_Fig34.tsv"),
  raw("2f7fe2649583..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_Tab11.tsv"),
  raw("b4372a84be17..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_Tab33.tsv"),
  raw("c0be6198b98b..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_Tab34.tsv"),
  raw("e07f6a5a7dd3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_Tab35.tsv"),
  raw("6d9a78679927..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_TabGroups.tsv"),
  raw("664613647143..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_TabInterventions.tsv"),
  raw("d5fd0077049d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBCN/.FDAGBCN_study.json"),
  raw("ebed532f6f36..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_Fig22.tsv"),
  raw("5e892ff331fd..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_Fig45.tsv"),
  raw("958bd69fb5e0..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_Tab48.tsv"),
  raw("bd22ec352db1..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_Tab49.tsv"),
  raw("a9bde8560d42..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_TabGroups.tsv"),
  raw("32870494d1d1..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_TabInterventions.tsv"),
  raw("9b5c000ea9a5..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDO/.FDAGBDO_study.json"),
  raw("3f1c9ff77ac4..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_Fig15.tsv"),
  raw("46825cf24b4a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_Fig32.tsv"),
  raw("4d45a393f9dc..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_Tab10.tsv"),
  raw("539974e09f35..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_Tab31.tsv"),
  raw("ac8de3663f6a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_TabGroups.tsv"),
  raw("f851ecc43346..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_TabInterventions.tsv"),
  raw("0303398bca90..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/FDAGBDR/.FDAGBDR_study.json"),
  raw("ed4a8db3d639..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_Fig2.tsv"),
  raw("e8b891ab7d77..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_Tab2.tsv"),
  raw("b8fa0dd99170..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_Tab3.tsv"),
  raw("6f67f7ad3fe3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_TabGroups.tsv"),
  raw("863c6cd55656..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_TabInterventions.tsv"),
  raw("309041607721..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gao2024/.Gao2024_study.json"),
  raw("0374ada7d4e5..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gerstein2019/.Gerstein2019_Fig4.tsv"),
  raw("b70d85a4a0d0..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gerstein2019/.Gerstein2019_TabGroups.tsv"),
  raw("37bb2876df07..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gerstein2019/.Gerstein2019_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gerstein2019/.Gerstein2019_TabInterventions.tsv"),
  raw("ca72ed6d36c2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Gerstein2019/.Gerstein2019_study.json"),
  raw("4b1bd8287c8c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Giorgino2015/.Giorgino2015_Fig2.tsv"),
  raw("cbcc2bd90a00..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Giorgino2015/.Giorgino2015_TabGroups.tsv"),
  raw("f2a0e0e09ba1..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Giorgino2015/.Giorgino2015_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Giorgino2015/.Giorgino2015_TabInterventions.tsv"),
  raw("e500a68ae8f5..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Giorgino2015/.Giorgino2015_study.json"),
  raw("f2273fe72608..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_Fig3.tsv"),
  raw("eb1aa8967ff4..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_TabGroups.tsv"),
  raw("9552f3d6834d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_TabInterventions.tsv"),
  raw("85998cd572b2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_TabText1.tsv"),
  raw("6df622416971..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Grunberger2012/.Grunberger2012_study.json"),
  raw("d70fdaa87ce2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_Fig2.tsv"),
  raw("81c3fd0c1ad3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_Fig3.tsv"),
  raw("37d99422a9bc..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_Tab2.tsv"),
  raw("143fa0b5d005..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_Tab6.tsv"),
  raw("f147c875db4b..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_TabGroups.tsv"),
  raw("c37dace3d550..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_TabInterventions.tsv"),
  raw("cc5f20298f82..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Liu2025/.Liu2025_study.json"),
  raw("2f1044a73b1c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_Fig1.tsv"),
  raw("6d758b6b2a34..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_Fig2.tsv"),
  raw("fca36059b999..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_Fig3.tsv"),
  raw("ca3d3c6d820b..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_TabGroups.tsv"),
  raw("52cd24893799..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_TabInterventions.tsv"),
  raw("31f398aef497..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Morioka2024/.Morioka2024_study.json"),
  raw("0a2ba03a699c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Nauck2014/.Nauck2014_Fig2.tsv"),
  raw("ef58f3009815..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Nauck2014/.Nauck2014_TabGroups.tsv"),
  raw("685696402a2b..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Nauck2014/.Nauck2014_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Nauck2014/.Nauck2014_TabInterventions.tsv"),
  raw("f12bf78efd45..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Nauck2014/.Nauck2014_study.json"),
  raw("8fc071de294c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Pratley2018/.Pratley2018_Fig2.tsv"),
  raw("2a106804a641..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Pratley2018/.Pratley2018_TabGroups.tsv"),
  raw("499d77315dd0..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Pratley2018/.Pratley2018_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Pratley2018/.Pratley2018_TabInterventions.tsv"),
  raw("2e01259dfbc3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Pratley2018/.Pratley2018_study.json"),
  raw("102c6dda7af3..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_Fig1.tsv"),
  raw("69b4f84b06d2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_Tab2.tsv"),
  raw("e67591242c93..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_TabGroups.tsv"),
  raw("886ab00ee5dd..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_TabInterventions.tsv"),
  raw("a2cc57c600bd..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Terauchi2014/.Terauchi2014_study.json"),
  raw("230dcfdaf3df..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_Fig2.tsv"),
  raw("213c13e0694e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_Fig3.tsv"),
  raw("a7bfb26358c8..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_Fig5.tsv"),
  raw("f54677d0bcbc..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_TabGroups.tsv"),
  raw("13e86376256a..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_TabInterventions.tsv"),
  raw("954a0e82ad2e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2011/.Umpierrez2011_study.json"),
  raw("848d29a59525..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2014/.Umpierrez2014_Fig2.tsv"),
  raw("08425c6240a7..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2014/.Umpierrez2014_TabGroups.tsv"),
  raw("e8b0e5ea5094..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2014/.Umpierrez2014_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2014/.Umpierrez2014_TabInterventions.tsv"),
  raw("6cdaa1666762..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Umpierrez2014/.Umpierrez2014_study.json"),
  raw("bae836e9d84e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wang2019/.Wang2019_Fig2.tsv"),
  raw("000bd15e50c2..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wang2019/.Wang2019_TabGroups.tsv"),
  raw("732e46acae62..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wang2019/.Wang2019_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wang2019/.Wang2019_TabInterventions.tsv"),
  raw("a72c50cc9805..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wang2019/.Wang2019_study.json"),
  raw("a9d7c7449f0e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_Fig2.tsv"),
  raw("181c8dffb432..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_Fig2A.tsv"),
  raw("4444ea87eb2f..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_TabGroups.tsv"),
  raw("ca83e303c783..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_TabInterventions.tsv"),
  raw("2d82eabbc730..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Weinstock2015/.Weinstock2015_study.json"),
  raw("b6dd6e0ef2bb..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wysham2014/.Wysham2014_Fig2.tsv"),
  raw("e534e8f8da7e..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wysham2014/.Wysham2014_TabGroups.tsv"),
  raw("bdbb78d55f64..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wysham2014/.Wysham2014_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wysham2014/.Wysham2014_TabInterventions.tsv"),
  raw("9feeab90c6ad..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Wysham2014/.Wysham2014_study.json"),
  raw("05004ca149ac..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_Fig1.tsv"),
  raw("ea6f9bf96ef8..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_Fig2.tsv"),
  raw("2602e17feb9b..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_Fig3.tsv"),
  raw("1f0240d129b7..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_Tab2.tsv"),
  raw("aba9de213e0c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_Tab4.tsv"),
  raw("50fa17a9996c..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_TabGroups.tsv"),
  raw("4c3cc092ad97..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_TabInterventions.tsv"),
  raw("196021bdc470..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Xu2022/.Xu2022_study.json"),
  raw("9bf54b8038b5..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_Fig2.tsv"),
  raw("db6bb5495b0d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_Tab3.tsv"),
  raw("eab5011309ef..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_Tab4.tsv"),
  raw("a64569c6287f..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_TabGroups.tsv"),
  raw("3b65a055f746..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_TabIndividuals.tsv"),
  raw("e62f45cd320d..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_TabInterventions.tsv"),
  raw("98e48569b06f..."),
  raw("pkdb_models/models/dulaglutide/data/dulaglutide/Zhang2023/.Zhang2023_study.json"),
  raw("35e01bdcd763..."),
  raw("pkdb_models/models/dulaglutide/models/output/models/dulaglutide_body_flat.xml"),
  raw("711ea0ea4ac0..."),
  ),
  caption: [SHA-256 checksums of the models and data of the fit PK\_20261220\_120136\_\_3212e, their first 12 characters; the full checksums are in the provenance of the result (optimization\_result.json).],
) <tab:checksums:PK_20261220_120136__3212e>

= Results: Dulaglutide PBPK\/PD model: fit PK

== Parameters

#figure(
  table(
  columns: 6,
  align: (left, left, right, left, right, left,),
  table.header([Parameter], [Description], [Value \[95% CI\]], [Unit], [Bounds], [Identifiable]),
  raw("LI__DULCAT_k"),
  [clearance per volume DULCAT \[1\/min\]],
  [0.00032 \[0.000251, 0.000406\]],
  [1\/min],
  [\[8e-05, 0.005\]],
  [yes],
  raw("Kp_dul"),
  [tissue to plasma coefficient dul],
  [0.0362 \[0.0213, 0.0534\]],
  [dimensionless],
  [\[0.005, 0.5\]],
  [yes],
  raw("ftissue_dul"),
  [whole-body exchange dul \[l\/min\]],
  [0.00107 \[0.000547, 0.00212\]],
  [l\/min],
  [\[0.0001, 0.1\]],
  [yes],
  raw("ka_sc_dul"),
  [absorption rate dul (subcutaneous) \[1\/hr\]],
  [0.0345 \[0.0264, 0.0458\]],
  [1\/hr],
  [\[0.0012, 0.6\]],
  [yes],
  raw("f_sc_dul"),
  [fraction absorbed dul (subcutaneous)],
  [0.471 \[0.368, 0.599\]],
  [dimensionless],
  [\[0.2, 1\]],
  [yes],
  ),
  caption: [Parameters of the fit PK\_20261220\_120136\_\_3212e, the parameter set PK\_20261220\_120136\_\_3212e\_0, cost -2.12e+03, with their bounds in the optimization. The 95% confidence intervals are those of the profile likelihood, LB and UB an interval which is open towards the lower or the upper bound, and the Wald intervals of the Fisher information for a parameter without a profile. Identifiable is the classification of the profile: yes, no (LB) or no (UB) if the profile does not reach the threshold towards the lower or the upper bound, no if it reaches it on neither side, structural if it is flat, not converged if a profile found an objective below the one of the fit by more than the threshold, a better optimum, so the fit has no confidence intervals.],
) <tab:parameters:PK_20261220_120136__3212e>

#figure(
  table(
  columns: 6,
  align: (left, left, right, left, right, left,),
  table.header([Parameter], [Description], [Value \[95% CI\]], [Unit], [Bounds], [Identifiable]),
  raw("sigma_s__Carm_dul"),
  [estimated noise (s) of the group 'Carm\_dul'],
  [0.19 \[0.164, 0.222\]],
  [dimensionless],
  [\[0.001, 10\]],
  [yes],
  ),
  caption: [Estimated noise parameters of the error models of the fit PK\_20261220\_120136\_\_3212e, the parameter set PK\_20261220\_120136\_\_3212e\_0: the SD of the noise of a group of mappings which the SD of the data does not cover, additive (sigma\_a), proportional (sigma\_b) or of the logarithm (sigma\_s). The 95% confidence intervals are those of the profile likelihood, LB and UB an interval which is open towards the lower or the upper bound, and the Wald intervals of the Fisher information for a parameter without a profile. Identifiable is the classification of the profile: yes, no (LB) or no (UB) if the profile does not reach the threshold towards the lower or the upper bound, no if it reaches it on neither side, structural if it is flat, not converged if a profile found an objective below the one of the fit by more than the threshold, a better optimum, so the fit has no confidence intervals.],
) <tab:noise_parameters:PK_20261220_120136__3212e>

== Data

#figure(
  table(
  columns: 5,
  align: (left, right, right, right, right,),
  table.header([Study], [Training], [Validation], [Outlier], [Total]),
  [Barrington2011],
  [4 (32)],
  [2 (14)],
  [-],
  [6 (46)],
  [Barrington2011a],
  [-],
  [5 (65)],
  [-],
  [5 (65)],
  [FDAGBCM],
  [1 (7)],
  [4 (28)],
  [-],
  [5 (35)],
  [FDAGBCN],
  [3 (27)],
  [-],
  [-],
  [3 (27)],
  [FDAGBDO],
  [1 (7)],
  [3 (21)],
  [-],
  [4 (28)],
  [FDAGBDR],
  [3 (34)],
  [1 (10)],
  [-],
  [4 (44)],
  [Gao2024],
  [-],
  [2 (30)],
  [-],
  [2 (30)],
  [Liu2025],
  [-],
  [2 (12)],
  [-],
  [2 (12)],
  [Xu2022],
  [3 (17)],
  [3 (35)],
  [-],
  [6 (52)],
  [Zhang2023],
  [2 (25)],
  [-],
  [-],
  [2 (25)],
  [Total],
  [17 (149)],
  [22 (215)],
  [-],
  [39 (364)],
  ),
  caption: [Data of the fit PK\_20261220\_120136\_\_3212e: the number of fit mappings and, in parentheses, of data points per study and kind. The training data enters the cost, the validation data and the outliers are evaluated only.],
) <tab:data:PK_20261220_120136__3212e>

== Goodness of fit

#figure(
  table(
  columns: 11,
  align: (left, right, right, right, right, right, right, right, right, right, right,),
  table.header([Kind], [n], [cost], [MSE], [RMSE], [NRMSE], [RMSE\_w], [R²], [2-fold \[%\]], [AIC], [BIC]),
  [training],
  [149],
  [47.1],
  [4.26e-14],
  [2.06e-07],
  [0.201],
  [0.795],
  [0.95],
  [98.7],
  [-4575.1],
  [-4557.1],
  [validation],
  [215],
  [-],
  [1.08e-12],
  [1.04e-06],
  [0.529],
  [1.77],
  [0.538],
  [89.3],
  [-5912.6],
  [-5892.3],
  ),
  caption: [Goodness of fit of the fit PK\_20261220\_120136\_\_3212e per kind of data, the parameter set PK\_20261220\_120136\_\_3212e\_0. The cost is defined on the training data only, 2-fold is the percentage of the data points with a positive value and prediction whose prediction is within twofold of the data.],
) <tab:metrics:PK_20261220_120136__3212e>

== Figures

#figure(
  image("plots/waterfall.svg", width: 100%),
  caption: [Cost of the optimization runs, ordered, fit PK\_20261220\_120136\_\_3212e. The final cost of the runs, ordered. A flat plateau at the left is the global optimum found repeatedly, which is the evidence that the multistart converged; steps to the right are local minima.],
) <fig:waterfall:PK_20261220_120136__3212e>

#figure(
  image("plots/goodness_of_fit.svg", width: 100%),
  caption: [Prediction against the measured data points, per kind of fit mapping, with the agreement of the training data, the lines of twofold and the metrics of the panel, fit PK\_20261220\_120136\_\_3212e. Within twofold of the data are 147 of the 149 training data points (98.7%) and 192 of the 215 validation data points (89.3%); only the data points with a positive value and prediction are counted. Prediction against measurement, one point per data point, with a panel per kind of fit mapping. The points scatter around the diagonal when the model describes the data; a systematic deviation from it is a systematic error of the model. The band is the agreement of the training data, i.e. the same band the Bland-Altman plot draws, here as lines parallel to the diagonal. The dark red dotted lines are twofold, prediction \= 2 x measurement and prediction \= measurement \/ 2; the caption states the points between them of every kind. A point which is zero or negative is not drawn on the logarithmic axes and not counted, the title of a panel then states the points drawn of all. The validation panel shows how the fit describes data it was not fitted on, the outlier panel the data the fit dropped. The box of a panel carries its R², its normalized RMSE, the RMSE of the residuals of the cost, its fold errors GMFE and AFE and the percentages of its points within twofold and within two standard deviations of the data.],
) <fig:goodness_of_fit:PK_20261220_120136__3212e>

#figure(
  image("plots/bland_altman.svg", width: 100%),
  caption: [Agreement of prediction and measurement as a ratio, per kind of fit mapping, with the agreement of the training data and the agreement of the panel, fit PK\_20261220\_120136\_\_3212e. The ratio of prediction and measurement over the geometric mean of the two, i.e. the goodness of fit with the diagonal turned into the horizontal. The band is the same, the bias and the limits of agreement #raw("bias ± 1.96 SD") of the training data as fold factors. A bias away from 1 is a systematic over- or underprediction, wide limits are a large scatter, and a trend over the mean is a model which describes the large or the small values better. The box of a panel carries the bias and the SD of its own points as fold factors and the share of them inside the limits of agreement of the training data. Training data with fewer than two points with a ratio, e.g. changes from baseline which are all negative, have no band; the figure of such a mapping shows the difference of prediction and measurement in the unit of the data.],
) <fig:bland_altman:PK_20261220_120136__3212e>

#figure(
  image("plots/profiles.svg", width: 100%),
  caption: [Profile likelihood of every parameter: the cost with the parameter fixed and the other parameters optimized, the threshold of the confidence level and the confidence interval, fit PK\_20261220\_120136\_\_3212e. One profile per parameter. A profile which crosses the dashed threshold on both sides gives a finite confidence interval; one which stays below it up to a bound is practically non-identifiable; a flat profile is structurally non-identifiable, the parameter is compensated by the others.],
) <fig:profiles:PK_20261220_120136__3212e>

== Provenance

#figure(
  table(
  columns: 2,
  align: (left, left,),
  table.header([Item], [Value]),
  [Fit],
  raw("PK_20261220_120136__3212e"),
  [Created],
  [2026-12-20 12:01:41 UTC],
  [Seed],
  [1234],
  [Python],
  [3.14.10],
  [sbmlsim],
  [0.85.0],
  [sbmlsim-core],
  [0.99.0],
  [SciPy],
  [1.18.1],
  [NumPy],
  [2.5.5],
  [Repository],
  raw("https://github.com/matthiaskoenig/pkdb_models"),
  [Commit],
  raw("6c465a80933f093ece25ce12159c278ce53de177"),
  [Uncommitted changes],
  [no],
  ),
  caption: [Provenance of the fit PK\_20261220\_120136\_\_3212e: the versions it ran with and the revision of its models and data; the SHA-256 checksums of the models and data are listed in #ref(<tab:checksums:PK_20261220_120136__3212e>).],
) <tab:provenance:PK_20261220_120136__3212e>

#bibliography("references.bib", style: "references.csl")
