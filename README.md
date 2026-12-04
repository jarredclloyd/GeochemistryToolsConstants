<!-- SPDX-FileCopyrightText: Copyright © 2026 Jarred C. Lloyd
SPDX-FileContributor: Jarred C. Lloyd <83tqjge4e@mozmail.com>

SPDX-License-Identifier: CC-BY-4.0 -->

# GeochemistryToolsConstants

A repository holding curated definitions and reference values used in geochemical and geochronological analysis.

This package provides standardized constants, reference materials, and radionuclide definitions to support consistent, reproducible workflows in geochemistry.

## Scope

This repository includes:

- Geochemical reference values
- Geologically relevant radionuclides
- Reference materials used in analytical geochemistry

### Uncertainty Convention

All uncertainties are reported at a coverage factor of **k = 1** (1 standard deviation, 1σ).

This means values are provided as:

```
value ± uncertainty
```

where the uncertainty corresponds to one standard deviation of the measurement or accepted value.

## Intended Use

These constants are intended for use in geochemical calculations such as:

- Isotope ratio reporting
- Age calculations
- Normalization
- Calibration checks
- Reference material comparison
- Data reduction pipelines

## Repository Structure

```
.
├── LICENSES
├── Radionuclides
├── ReferenceMaterials
├── ReferenceValues
└── Schemas
```

## Contributions

Contributions are welcome.

Please ensure:

- Values are well sourced
- Uncertainties follow the stated convention
- Units are explicitly defined
- Reference materials are clearly identified
- Changes include justification or documentation

## License

Licensed under the **CC-BY-4.0** license.

See `LICENSE` for details.