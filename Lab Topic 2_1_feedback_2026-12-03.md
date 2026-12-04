# Feedback: Lab Topic 2_1

- Lab specification: `LABS/Lab Topic 2_1.pdf`
- Submission folder: `PHYS5394-Miriam`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The submission contains a MATLAB script for the pseudorandom-number experiment and a detailed 16-page identities document. The document addresses expectation linearity, variance identities, the Gaussian convolution, and zero covariance under independence. The script includes the requested sample counts and seed-reset comparison, and cites online background sources. The main improvement is to make the connection between the written derivations and the code exercise explicit in a short README or common index.

## Submission identification and files reviewed

Reviewed `Lab2_1/lab2-1_random_numbers.m` and `Lab2_1/PHYS5394_Identities.pdf`. The script comments identify the Lab Topic 2_1 random-number task. The identities PDF has no searchable text layer; its 16 rendered pages were visually inspected and contain sections for all four mathematical tasks.

## Instructor reference material

None needed. The PDF specifies derivations and standard MATLAB functions rather than a code template.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Derive expectation linearity, the constant-shift and scaling rules, variance scaling, and the variance of a sum (PDF sections “Simple identities Pt. 1”) | Not applicable (written derivation submitted) | `Lab2_1/PHYS5394_Identities.pdf`, pages 1–8, derives the joint-PDF expectation identity, the constant and scale rules, and the variance-of-a-sum formula. The explanations define variables and cite course-slide identities. |
| Generate 10,000 values each from `rand` and `randn`, plot histograms, then reset `rng` before two 5,000-value `randn` sets and compare them (PDF section “Pseudo-random numbers”) | Addressed in code | `Lab2_1/lab2-1_random_numbers.m` generates the two 10,000-value vectors, plots both histograms, resets the seed before each 5,000-value normal draw, and compares the vectors with `isequal`. Comments explain the seed and histogram bins. |
| Show that the sum of two independent Gaussian variables is Gaussian using convolution (PDF section “Sum of Gaussian random variables”) | Not applicable (written derivation submitted) | `Lab2_1/PHYS5394_Identities.pdf`, pages 9–14, begins with the convolution integral, completes the square, and obtains a Gaussian whose mean and variance are the sums of the component means and variances. A source is cited at the end of the derivation. |
| Prove independent random variables have zero covariance using the joint PDF (PDF section “Simple identities Pt. 1,” covariance) | Not applicable (written derivation submitted) | `Lab2_1/PHYS5394_Identities.pdf`, pages 15–16, states the joint-density factorization for independent variables and separates the centered integrals to obtain zero covariance. |

## Code correctness and suggested improvements

No obvious syntax or semantic errors were identified in `Lab2_1/lab2-1_random_numbers.m` through static inspection. This does not establish runtime or numerical correctness. The written derivations were inspected as rendered pages and were not independently reproduced.

## Documentation feedback

### What works well

The identities document is organized by numbered result and gives explanatory steps between equations. The random-number script has clear section comments, explanatory histogram labels, and links to online PRNG background sources.

### Suggested improvements

Add a small README or note linking `lab2-1_random_numbers.m` and `PHYS5394_Identities.pdf`, so the code and theory components are immediately discoverable together. The PDFs are image-based; retaining a searchable text version would also help readers navigate the derivations.

## Recommended next steps

1. Add a brief index connecting the script and identities document.
2. If available, include a searchable text version of the derivations alongside the scan.

## Review limitations

Student and instructor code were not executed. The identities PDF has no searchable text layer and was reviewed visually from its rendered pages. Runtime behavior and numerical outputs were not verified.