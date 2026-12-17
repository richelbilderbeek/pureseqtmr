# `pureseqtmr` <img src="https://raw.githubusercontent.com/richelbilderbeek/pureseqtmr/main/man/figures/logo.svg" align="right" height="139" alt="pureseqtmr logo" />

[![CRAN_Status_Badge](http://www.r-pkg.org/badges/version/pureseqtmr)](https://cran.r-project.org/package=pureseqtmr)
[![](http://cranlogs.r-pkg.org/badges/grand-total/pureseqtmr)]( https://CRAN.R-project.org/package=pureseqtmr)
[![](http://cranlogs.r-pkg.org/badges/pureseqtmr)](https://CRAN.R-project.org/package=pureseqtmr)

Branch   |[![GitHub Actions logo](https://raw.githubusercontent.com/richelbilderbeek/pureseqtmr/main/man/figures/GitHubActions.png)](https://github.com/richelbilderbeek/pureseqtmr/actions)                                                                                                |[![Codecov logo](https://raw.githubusercontent.com/richelbilderbeek/pureseqtmr/main/man/figures/Codecov.png)](https://www.codecov.io)
---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------
`master` |[![R-CMD-check](https://github.com/richelbilderbeek/pureseqtmr/actions/workflows/R-CMD-check.yaml/badge.svg?branch=master)](https://github.com/richelbilderbeek/pureseqtmr/actions/workflows/R-CMD-check.yaml) |[![codecov.io](https://codecov.io/github/richelbilderbeek/pureseqtmr/coverage.svg?branch=master)](https://codecov.io/github/richelbilderbeek/pureseqtmr/branch/master)
`develop`|[![R-CMD-check](https://github.com/richelbilderbeek/pureseqtmr/actions/workflows/R-CMD-check.yaml/badge.svg?branch=develop)](https://github.com/richelbilderbeek/pureseqtmr/actions/workflows/R-CMD-check.yaml)|[![codecov.io](https://codecov.io/github/richelbilderbeek/pureseqtmr/coverage.svg?branch=develop)](https://codecov.io/github/richelbilderbeek/pureseqtmr/branch/develop)

R package to work with PureseqTM.

Because PureseqTM only works on Linux, `pureseqtmr` only works on Linux.

## Example

```r
library(pureseqtmr)

# Use an example proteome
fasta_filename <- system.file(
  "extdata", 
  "UP000464024.fasta", 
  package = "pureseqtmr"
)

# Predict the topology
topology <- predict_topology(fasta_filename)

# Simplify the protein names
topology$name <- stringr::str_match(
  string = topology$name,
  pattern = "..\\|.*\\|(.*)_SARS2"
)[,2]

# Plot the topology
plot_topology(topology)
```

![SARS-CoV-2 topology](https://raw.githubusercontent.com/richelbilderbeek/pureseqtmr/main/man/figures/sars_cov_2_topology.png)


## Install PureseqTM

Due to CRAN policy, `pureseqtmr` cannot install PureseqTM.
As a workaround, the non-CRAN 
[`pureseqtmrinstall`](https://github.com/richelbilderbeek/pureseqtmrinstall) 
can be used.

To install PureseqTM:

```r
remotes::install_github("richelbilderbeek/pureseqtmrinstall")
pureseqtmrinstall::install_pureseqtm()
```

## How to convert a FASTA file to a PureseqTM topolgy file?

Combine `predict_topology` and `save_tibble_as_fasta_file`:

```
library(pureseqtmr)

save_tibble_as_fasta_file(
  predict_topology(fasta_filename = "my.fasta"),
  fasta_filename = "my.topo"
)
```

### Are there similar packages?

These are the ones I use:

 * [tmhmm](https://github.com/richelbilderbeek/tmhmm): 
   predict membrane protein topology at three levels (inside, outside, membrane),  
   do need registration form, as it is for academic users only.
   See [here](https://github.com/richelbilderbeek/pureseqtmr/blob/main/doc/speed_comparison.md) for a run-time speed comparison.
   Spoiler: PureseqTM is approximately 20x slower than TMHMM

### What happens to a selenocystein (`U`) in the sequence?

`pureseqtmr` gives an error.

PureseqTM ignores the selenocystein, as it does with any character.

### What happens to short sequences?

`pureseqtmr` package gives an error.

PureseqTM prints out a message and returns a zero-length topology.

## There is a feature I miss

See [CONTRIBUTING](https://github.com/richelbilderbeek/pureseqtmr/blob/main/CONTRIBUTING.md), at `Submitting use cases`

## I want to collaborate

See [CONTRIBUTING](https://github.com/richelbilderbeek/pureseqtmr/blob/main/CONTRIBUTING.md), at 'Submitting code'

## I think I have found a bug

See [CONTRIBUTING](https://github.com/richelbilderbeek/pureseqtmr/blob/main/CONTRIBUTING.md), at 'Submitting bugs' 

## There's something else I want to say

Sure, just add an Issue. Or send an email.

## External links

 * [PureseqTM GitHub repo](https://github.com/PureseqTM/pureseqTM_package)
 * [PureseqTM server](http://pureseqtm.predmp.com/)

## References

Article about `PureseqTM`:

 * Wang, Qing, et al. "Efficient and accurate prediction of transmembrane topology from amino acid sequence only." bioRxiv (2019): 627307.



## Source code

The source code is at [https://github.com/richelbilderbeek/pureseqtmr](https://github.com/richelbilderbeek/pureseqtmr).
