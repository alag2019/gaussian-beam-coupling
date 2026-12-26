# Coupling between Gaussian beams and waveguide modes

Estimate coupling loss from mode mismatch, sideways offset, gap and tilt.

![Output of the example](example.png)

## Background

When a fibre meets a chip, the coupled power is the overlap of the two field shapes. For elliptical Gaussian modes the overlap has a closed form for all four errors together. A numerical overlap for arbitrary sampled fields and the power through an aperture are included.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example gives alignment tolerances between a lensed fibre and a 1.2 x 0.9 um mode.

## Files

| File | Content |
|---|---|
| `aperture_power.m` | Fraction of a Gaussian beam (1/e^2 radius w) through a hole of |
| `coupling_efficiency.m` | Power coupling between two elliptical Gaussian modes. |
| `example.png` | figure made by the example |
| `overlap_numeric.m` | Overlap of two sampled fields on the same uniform grid. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
p = aperture_power(w,a,d)
  APERTURE_POWER  Fraction of a Gaussian beam (1/e^2 radius w) through a hole of
     radius a whose centre is displaced by d (default 0).

eta = coupling_efficiency(a,b,g)
  COUPLING_EFFICIENCY  Power coupling between two elliptical Gaussian modes.
     a, b  1/e field radii [wx wy] of the beam and of the receiving mode
     g     misalignment: g.dx g.dy lateral offsets, g.tx g.ty tilts (rad),
           g.dz gap between the waists, g.lambda wavelength, g.n index of the gap
     Closed form, exact for paraxial Gaussian fields. Reflections are not included.

eta = overlap_numeric(E1,E2)
  OVERLAP_NUMERIC  Overlap of two sampled fields on the same uniform grid.
     Use it when one field comes from a mode solver rather than a Gaussian.
```

## Checks

Standard mismatch, offset and tilt formulas; all errors together against direct numerical integration.

## Limits

Paraxial beams. Surface reflection is not included (multiply by the Fresnel transmission).

## Origin

- Author: G. Alagappan
- Original codes: 2020
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2020; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and S. T. Lim, "On-chip Optical Power Limiter for Quantum Communication", Advanced Quantum Technologies 2300119 (2024). https://doi.org/10.1002/qute.202300119

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
