<!-- SPDX-FileCopyrightText: Copyright © 2026 Jarred C. Lloyd
SPDX-FileContributor: Jarred C. Lloyd <83tqjge4e@mozmail.com>

SPDX-License-Identifier: CC-BY-4.0 -->

# GeochemistryToolsConstants

A repository of curated, machine-readable definitions and reference values for geochemical and geochronological analysis.

## Purpose

Standardised constants to support consistent, reproducible workflows in geochemistry.

## Scope

| Category            | Description                                                   |
| ------------------- | ------------------------------------------------------------- |
| Reference Values    | Normalization standards (e.g., chondrites, primitive mantle)  |
| Radionuclides       | Decay chain data for geochronology                            |
| Reference Materials | Calibration standards (e.g., NIST glasses, mineral separates) |

## Uncertainty Convention

All uncertainties are reported at a coverage factor of **k = 1** (1 standard deviation, 1σ) with units where appropriate.

```YAML
  Al:
    value: 10797
    uncertainty: 0
    units:
      unitful: μg/g
      machine: ug/g
```

This means values are provided as $x ± u$ where the uncertainty corresponds to one standard deviation of the measurement or accepted value.

## Intended Use

These constants are intended for use in geochemical calculations such as:

- Isotope ratio reporting
- Age calculations
- Normalisation
- Calibration checks
- Reference material comparison
- Data reduction pipelines

## Repository Structure

```
.
├── GeochemicalReservoirs/  # Normalisation values
├── Radionuclides/          # Radionuclide definitions
├── ReferenceMaterials/     # Analytical standards
└── Schemas/                # JSON Schema definitions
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

See `/LICENSES` for details.
