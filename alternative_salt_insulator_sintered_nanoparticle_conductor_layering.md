# Multilayer Process: Alternating ZnO Insulator and Sintered Copper Conductor

This document describes a DIY process for building alternating layers of zinc oxide (ZnO) insulator and copper conductor on a substrate that already contains copper wires, Cu₂O, and ZnO (or other semiconductor structures). The process uses only water and ethanol as solvents, all materials are synthesizable from common chemicals, and all steps are compatible with a fixed‑fixture setup (dam, drain, heated bed). A nitrogen atmosphere (or vacuum) is used during the conversion of zinc acetate to ZnO to prevent oxidation of previously deposited copper.

---

## 1. Overview

| Layer | Material | Precursor | Solvent | Deposition | Conversion / Sintering |
|-------|----------|-----------|--------|------------|------------------------|
| **Insulator** | ZnO | Zinc acetate dihydrate | Ethanol | Flood, drain, dry | 250 °C in N₂ (or vacuum) |
| **Conductor** | Cu | Copper nanoparticles | Water | Flood, drain, dry | Laser sintering |

The substrate remains in the fixture throughout. Multiple cycles build the desired thickness.

---

## 2. Synthesis of Chemicals

### 2.1 Zinc Acetate Dihydrate (Zn(CH₃COO)₂·2H₂O)

**Reaction**: ZnO + 2 CH₃COOH → Zn(CH₃COO)₂ + H₂O

| Item | Source | Notes |
|------|--------|-------|
| Zinc oxide (ZnO) | Art supply (zinc white), pharmacy | Fine white powder |
| White vinegar | Grocery store | 5% acetic acid |
| Distilled water | Grocery store, pharmacy | Optional |

**Procedure**:
1. Pour 100 mL white vinegar into a glass container.
2. Slowly add 10 g ZnO while stirring. The mixture will form a paste.
3. Heat gently (60–80 °C) with stirring until all ZnO dissolves (30–60 min). Add a little more vinegar if needed.
4. Filter hot through a coffee filter.
5. Pour filtrate into a wide, shallow dish and let evaporate at room temperature (1–3 days) or on a heated bed at 40–50 °C (do not exceed 100 °C). White crystals of zinc acetate dihydrate form.
6. Scrape crystals, spread on paper towel, air dry.

**Yield**: ~20 g from 10 g ZnO.

### 2.2 Water‑Based Copper Nanoparticle Ink

**Reaction**: Cu²⁺ + ascorbic acid → Cu⁰ (nanoparticles)

| Item | Amount | Source |
|------|--------|--------|
| Copper(II) chloride dihydrate (CuCl₂·2H₂O) | 1.5 g | Chemical supplier |
| Ascorbic acid (vitamin C) | 8.5 g | Pharmacy |
| Deionized water | 100 mL | Distilled |
| Polyvinylpyrrolidone (PVP, optional) | 0.2 g | Improves stability |

**Procedure (Microwave Method)**:
1. Dissolve CuCl₂·2H₂O in 50 mL water.
2. Dissolve ascorbic acid in 50 mL water.
3. Combine in a microwave‑safe beaker.
4. Heat in a microwave at 50% power for 5 min. The solution turns red‑brown (colloidal copper).
5. Cool to room temperature.
6. (Optional) Centrifuge to concentrate: centrifuge at high speed for 10 min, decant supernatant, redisperse the sediment in a small volume of water to obtain 5–10 wt% ink.
7. Store in a sealed container.

---

## 3. Equipment and Setup

- **Fixed fixture** with dam, drain, and heated bed (up to 250 °C)
- **Tube furnace** (or a sealed chamber) capable of 250 °C with nitrogen gas purge (or vacuum)
- **Laser module** (≥2 W, adjustable power, 450 nm)
- **USB microscope**
- **Glassware**: beakers, pipettes, coffee filters
- **Centrifuge** (optional)

---

## 4. Process Flow

### 4.1 Initial Substrate Cleaning

1. Rinse the substrate (with existing structures) inside the dam with isopropanol, then with deionized water. Drain.
2. Dry on heated bed at 60 °C for 5 min.

### 4.2 Deposition of ZnO Insulator Layer

**Goal**: Build a thin, uniform ZnO layer of controlled thickness (e.g., 100 nm). Achieve by repeated cycles of precursor application, drying, and thermal conversion.

**Preparation**:
- Dissolve zinc acetate dihydrate in **anhydrous ethanol** to 0.1–0.2 M (e.g., 2.2 g in 100 mL ethanol for 0.1 M).
- Add **0.1 vol% Triton X‑100** (or a drop of dish soap) to improve wetting.

**Cycle**:

1. **Flood** the dam with the zinc acetate/ethanol solution. Let stand 10–20 s to ensure full coverage.
2. **Drain** completely.
3. **Dry** on heated bed at 60 °C for 5–10 min (no solvent smell).
4. **Convert to ZnO**:
   - Place the fixture (or the substrate) in a tube furnace or sealed chamber.
   - Purge with **nitrogen** at ~1 L/min for 10 min.
   - Heat to 250 °C at 5 °C/min, hold for 30 min.
   - Cool to <100 °C under nitrogen.
5. Return to processing area.

**Thickness control**:
- Each cycle deposits approximately 10–30 nm (depends on concentration and drainage). For 100 nm, repeat the cycle 3–5 times.
- Calibrate using a test coupon: after each cycle, observe the interference colour on a reflective copper surface (pale purple ~50 nm, blue‑purple ~100 nm, yellow‑brown ~150 nm) or measure weight gain.

### 4.3 Deposition and Sintering of Copper Conductor

**Goal**: Create conductive copper traces on top of the ZnO insulator.

**Preparation**:
- Use the water‑based copper nanoparticle ink (synthesised above). If the ink is too dilute, concentrate by settling or centrifugation.

**Cycle**:

1. **Flood** the dam with the copper ink. Let stand 10–20 s.
2. **Drain** completely.
3. **Dry** on heated bed at 60 °C for 5–10 min.
4. **Laser sinter**:
   - Use a focused laser beam (450 nm, 2 W max).
   - Scan the areas where copper traces are needed.
   - **Starting parameters**: 20–40% power, 50–100 mm/s, single pass. Adjust based on test results.
5. **Rinse** with ethanol to remove unsintered particles: flood with ethanol, drain, repeat once.
6. **Dry** at 60 °C.

**Verification**:
- Use a multimeter to confirm conductivity of the sintered traces.
- Measure resistance between the trace and underlying semiconductor; should be high (> MΩ), indicating good insulation.

### 4.4 Building Multiple Alternating Layers

Repeat **Section 4.2** (ZnO) and **Section 4.3** (copper) as many times as needed. Each new ZnO layer is deposited on top of the previous copper; the nitrogen atmosphere during conversion prevents the copper from oxidising.

**Important**: Before each ZnO deposition, ensure the surface is clean. A brief rinse with ethanol (drain, dry) may help remove any residues from the previous copper step.

---

## 5. Thickness Calibration and Quality Control

### 5.1 ZnO Thickness

- Use a small test coupon (e.g., a piece of copper foil) placed in the fixture.
- After each ZnO cycle, examine the interference colour on the coupon.
- Alternatively, weigh the coupon with a precision scale (0.01 mg) to calculate thickness = mass gain / (area × density of ZnO, 5.6 g/cm³).
- Build a calibration curve for your specific setup (concentration, drainage, number of cycles).

### 5.2 Electrical Testing

- After each ZnO layer, test insulation: touch one probe to the ZnO surface and another to a known conductive pad (e.g., source/drain). Resistance should be > MΩ.
- After each copper layer, test continuity and isolation (no short to underlying layers).

---

## 6. Troubleshooting

| Problem | Likely Cause | Solution |
|--------|--------------|---------|
| ZnO layer non‑uniform | Poor wetting; uneven drying | Add 0.1% Triton; dry slowly at 60 °C; ensure fixture is level. |
| Copper ink does not wet ZnO | Surface tension too high | Add 0.1% Triton to ink; pre‑wet with ethanol. |
| Copper oxidises during ZnO conversion | Air present in furnace | Ensure thorough nitrogen purge before heating; use a sealed tube furnace. |
| Sintered copper delaminates | Poor adhesion | Clean ZnO surface with ethanol before copper; increase laser power slightly. |
| Shorts between layers | Pinholes in ZnO | Increase number of ZnO cycles; use two thin coats instead of one thick coat. |
| Zinc acetate sublimates in vacuum | Pressure too low | Use nitrogen atmosphere instead of vacuum, or reduce vacuum level. |

---

## 7. Safety Notes

- **Ethanol** is flammable. Work away from open flames; ensure good ventilation.
- **Copper nanoparticles** can be hazardous if inhaled. Handle wet suspensions; avoid creating dust.
- **Laser** – use appropriate eye protection and enclosure.
- **Nitrogen** – ensure adequate ventilation; nitrogen can displace oxygen in confined spaces.
- **Furnace** – use caution when handling hot parts; allow to cool before opening.

---

## 8. Summary

This process provides a fully DIY‑compatible route to alternating ZnO insulator and copper conductor layers using only water and ethanol as solvents. Key features:

- **Synthesise zinc acetate** from zinc oxide and vinegar.
- **Synthesise copper nanoparticles** from copper chloride and ascorbic acid in water.
- **Deposit ZnO** by flooding with zinc acetate in ethanol, drying, and converting under nitrogen (or vacuum) at 250 °C.
- **Deposit copper** by flooding with water‑based nanoparticle ink, drying, and laser sintering.
- **Build thickness** by repeating cycles; each ZnO cycle adds a predictable amount (10–30 nm).
- **All steps** compatible with a fixed‑fixture, flood‑drain setup.

The use of a nitrogen atmosphere during ZnO conversion protects existing copper from oxidation, ensuring reliable multi‑layer structures. With careful calibration and testing, this process enables the fabrication of multilayer interconnects and insulation for your DIY semiconductor devices.
