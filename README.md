# HomeCalculators.jl (`instabids/home-calculators-julia`)

Zero-dependency pure-Julia (`Julia >= 1.10`) library implementing **36 residential trade geometry, sizing, and material-quantity calculators** plus **Open Home Quote Standard (OHQS `v1.11.1`)** offline bilingual form, 5-module pack, and municipal `.gov` overlay validators — maintained openly by **InstaBids Labs, Inc.** ([instabids.ai](https://instabids.ai)).

> Homeowners anywhere in the US can post a job; once you send it, InstaBids finds contractors to bid on it.

## Highlights

- **Zero external runtime dependencies:** Pure Julia base (`Project.toml` requires only `julia = "1.10"`).
- **15-language numeric parity:** Exact half-away-from-zero parity with InstaBids' TypeScript, Python, Go, Swift, Rust, PHP, C#/.NET 8, Java 21, Ruby, Dart, Kotlin, C++20, Elixir, and R libraries.
- **Physical quantities & engineering sizing only:** Roofing squares & pitch, concrete slabs & sonotubes, asphalt tonnage, deck boards, balusters, fencing, stairs, wheelchair ramps, paint, drywall, tile & mortar, hardwood, carpet, attic insulation, HVAC BTU/tonnage, CFM airflow, exhaust fans, dehumidifiers, water heaters, NEC residential electrical panel load, solar battery storage, mulch, gravel, artificial turf, grass seed, pool pump flow, and universal volume/area formulas — **never invented dollar prices or cost estimates**.
- **OHQS `v1.11.1` offline validation:** Evaluate RFC 0001 conditional question branching (`ohqs_visible_questions`) and validate OHQS bilingual forms (`ohqs_validate_form`), 5-module trade packs (`ohqs_validate_five_module_pack`), and municipal `.gov` city overlays (`ohqs_validate_city_overlay`) offline.

## Quick Start

```julia
using Pkg
Pkg.add(url="https://github.com/instabids/home-calculators-julia")

using HomeCalculators

rs = roof_squares(2000.0; pitch_rise_per_12=6.0, waste_percent=10.0)
# (pitch_multiplier = 1.118, sloped_sqft = 2236.07, total_sqft_with_waste = 2459.67,
#  roofing_squares = 24.6, shingle_bundles = 74, underlayment_rolls = 7)

cs = concrete_slab(20.0, 10.0; thickness_in=4.0, waste_percent=10.0)
# (area_sqft = 200.0, base_cubic_feet = 66.67, total_cubic_feet = 73.33,
#  total_cubic_yards = 2.716, bags_60lb = 163, bags_80lb = 123)

ep = electrical_panel_load(2000.0; fixed_appliances_va=10000.0)
# (general_connected_va = 10500, general_demand_va = 5625, total_demand_va = 15625, estimated_amps = 65.1)
```

## Running Tests

```bash
julia --project=. -e 'using Pkg; Pkg.test()'
```

## Canonical Resources

- [InstaBids Web Calculator Directory](https://instabids.ai/us/calculators)
- [Open Home Quote Standard (OHQS v1.11.1)](https://github.com/instabids/open-home-quote-standard)
- [InstaBids Open Source Hub](https://instabids.github.io/)

## License

[MIT License](LICENSE) — © InstaBids Labs, Inc.
