# 100 µm DIY Copper-Zinc Oxide CMOS Process
## Version 2.0 – pMOS (copper oxide) and nMOS (zinc oxide) on a single substrate

This is a conceptual process definition. It is not tested, and some phases (like LIFT) likely won't actually work.

The purpose of this document is to show the overall concept, and serve as a base for experimentation.

See other documents in this repo for possibly more viable alternatives for some of the phases.


This document supersedes the previous pMOS‑only process (Version 1.0).  
All steps are identical to Version 1.0 except where noted in **Phase 1**, which has been split to accommodate both channel types.  
Phases 2 and 3 remain unchanged.

---

## Table of Contents

1. [Materials & Equipment](#materials--equipment)
2. [Safety Notes](#safety-notes)
3. [Phase 0: Fixture Installation & Setup](#phase-0-fixture-installation--setup)
4. [Phase 1: Bottom Layer FETs (Common Source/Drain)](#phase-1-bottom-layer-fets-common-sourcedrain)
5. [Phase 1p: pFET Channel Formation (Copper Oxide)](#phase-1p-pfet-channel-formation-copper-oxide)
6. [Phase 1n: nFET Channel Formation (Zinc Oxide)](#phase-1n-nfet-channel-formation-zinc-oxide)
7. [Phase 1g: Gate Insulator and Electrodes (Common)](#phase-1g-gate-insulator-and-electrodes-common)
8. [Phase 2: Multi-Layer Buildup](#phase-2-multi-layer-buildup)
9. [Phase 3: Testing](#phase-3-testing)
10. [Appendix A: Solution Recipes](#appendix-a-solution-recipes)
11. [Appendix B: Ascorbic Acid Electroless Copper (No Nickel)](#appendix-b-ascorbic-acid-electroless-copper-no-nickel)
12. [Appendix Z1: Zinc Precursor (Undoped, for nFET Channels)](#appendix-z1-zinc-precursor-undoped-for-nfet-channels)
13. [Troubleshooting](#troubleshooting)

---

## Materials & Equipment

### Additional Materials for Zinc Oxide
- Zinc acetate dihydrate
- Monoethanolamine (stabilizer)
- 2‑Propanol (isopropanol)

All other materials as listed in Version 1.0 (copper sulfate, corn syrup, styrene monomer, ascorbic acid, etc.).

---

## Safety Notes
- **Laser safety:** Never look directly at laser; use enclosure or safety glasses. Ensure good ventilation as laser processing may produce fumes.
- **Chemical safety:** Wear nitrile gloves, safety glasses, and lab coat. Work in a well-ventilated area.
- **Styrene monomer:** Flammable, strong odor – use in fume hood or with ventilation.
- **Copper salts:** Moderately toxic – avoid ingestion; wash hands after handling.
- **Ascorbic acid/EDTA:** Generally safe but may irritate skin; rinse with water.
- Dispose of chemical waste according to local regulations.

---

## Phase 0: Fixture Installation & Setup

| Step | Action | Details |
|------|--------|---------|
| 0.1 | Install processing bath fixture | Mount integrated bath (see `fixture.md`) on printer bed using screw holes and clamp surfaces. Ensure rigid fixation. |
| 0.2 | Clean glass substrate | Scrub with soap, rinse, wipe with IPA, air dry. |
| 0.3 | Mount substrate in fixture | Place glass in substrate bed with O-ring seal. Ensure it is fully seated and fixed. |
| 0.4 | Set work origin | Set X0, Y0 at a corner of the substrate; all G-code files reference this origin. |
| 0.5 | Focus laser | Use focus tool to focus on glass surface. Verify focal length ≥20mm. |
| 0.6 | Prepare stock solutions | See Appendix A for copper salt, copper nanoparticles, zinc precursor, electroplating bath, and polystyrene solutions. |

---

## Phase 1: Bottom Layer FETs (Common Source/Drain)

### 1.1 Deposit Copper Salt Layer (Sacrificial)

| Step | Action | Details |
|------|--------|---------|
| 1.1.1 | Clean surface | Wipe with IPA inside dam, wick dry. |
| 1.1.2 | Apply copper salt solution | Pipette enough to cover entire substrate (recipe A1). Spread evenly using spreading tool. |
| 1.1.3 | Dry | Room temp 1–2 h or heated bed 40–50°C until film is dry and uniform. |
| 1.1.4 | Inspect | USB microscope – film should be crack‑free. |

### 1.2 Laser Pattern Source/Drain Wires (Seed Layer)

| Step | Action | Details |
|------|--------|---------|
| 1.2.1 | Material test grid | Run test G-code with varying power (30–80%) and speed (200–800 mm/min) on a corner. |
| 1.2.2 | Select parameters | Choose settings that give metallic appearance and low resistance. Update main G-code accordingly. |
| 1.2.3 | Laser wires | Run G-code for source/drain pattern with L=100 µm, W=200 µm for **all FETs**. Include a thin sacrificial connection network connecting all copper features for electroplating. |
| 1.2.4 | Cool down | Wait 30 s. |

### 1.3 Wash Away Unsintered Salt

| Step | Action | Details |
|------|--------|---------|
| 1.3.1 | Apply warm water | Fill dam, soak 2–3 min. |
| 1.3.2 | Agitate gently | Soft brush or pipette stream. |
| 1.3.3 | Drain | Insert silicone tube into drain hole and pump out liquid. |
| 1.3.4 | Rinse | Fresh water 2–3×, drain each time. |
| 1.3.5 | Dry | Air dry or gentle warm air. |
| 1.3.6 | Inspect & verify | Wires visible; multimeter shows continuity across sacrificial network. |

### 1.4 Electroplate to Thicken Wires

| Step | Action | Details |
|------|--------|---------|
| 1.4.1 | Prepare electroplating bath | Copper sulfate + sulfuric acid (recipe A3). |
| 1.4.2 | Connect electrical contacts | Alligator clips to seed layer from above. Substrate as cathode, copper anode. |
| 1.4.3 | Plate | Apply current 0.3–0.5 A for 10–30 min to achieve several µm thickness. |
| 1.4.4 | Drain and rinse | Drain via tube, rinse with water, dry. |

### 1.5 Laser Ablate Sacrificial Connections (Isolate Devices)

| Step | Action | Details |
|------|--------|---------|
| 1.5.1 | Run isolation G-code | Cut through all sacrificial connections, electrically isolating each FET. |
| 1.5.2 | Verify isolation | Multimeter between source and drain of each FET shows open circuit. |

---

## Phase 1p: pFET Channel Formation (Copper Oxide)

This section creates p-type channels for pMOS devices using copper nanoparticle ink and laser oxidation.

### 1.6p Deposit Copper Nanoparticle Ink

| Step | Action | Details |
|------|--------|---------|
| 1.6p.1 | Clean surface | Gentle IPA wipe, avoid disturbing wires. |
| 1.6p.2 | Prepare Cu nanoparticles | Ascorbic acid reduction of copper sulfate (recipe A2). |
| 1.6p.3 | Apply ink | Flood entire substrate inside dam, spread evenly. |
| 1.6p.4 | Partial dry | Air dry 20–30 min until tacky. |
| 1.6p.5 | Verify coverage | USB microscope – film covers all **pFET channel gaps** (areas designated for pMOS). |

### 1.7p Laser Bridge & Oxidize pFET Channels

| Step | Action | Details |
|------|--------|---------|
| 1.7p.1 | Material test grid | On a corner, test power/speed for sintering + oxidation. Look for dark brown/black colour. |
| 1.7p.2 | Select parameters | Update G-code for pFET channel regions. |
| 1.7p.3 | Laser channels | Run G-code that scans only the pFET channel areas. |
| 1.7p.4 | Cool down | 30 s. |

### 1.8p Wash Unsintered Nanoparticles

| Step | Action | Details |
|------|--------|---------|
| 1.8p.1 | Apply warm water + soap | Fill dam, soak 2–3 min. |
| 1.8p.2 | Agitate gently | Soft brush or pipette. |
| 1.8p.3 | Drain | Remove liquid via drain tube. |
| 1.8p.4 | Rinse thoroughly | Multiple water rinses, drain each time. |
| 1.8p.5 | Dry | Air dry. |
| 1.8p.6 | Inspect | pFET channels should be dark; wires shiny. |

---

## Phase 1n: nFET Channel Formation (Zinc Oxide)

This section creates n-type channels for nMOS devices using undoped zinc oxide from sol-gel precursor and laser annealing.

### 1.6n Deposit Zinc Precursor (Undoped)

| Step | Action | Details |
|------|--------|---------|
| 1.6n.1 | Clean surface | Gentle IPA wipe. |
| 1.6n.2 | Prepare zinc precursor | See Appendix Z1 for recipe (zinc acetate + monoethanolamine, no dopant). |
| 1.6n.3 | Apply precursor | Flood entire substrate inside dam, spread evenly. |
| 1.6n.4 | Partial dry | Air dry 20–30 min until tacky. |
| 1.6n.5 | Verify coverage | USB microscope – film covers all **nFET channel gaps**. |

### 1.7n Laser Anneal nFET Channels (Form n-Type ZnO)

| Step | Action | Details |
|------|--------|---------|
| 1.7n.1 | Material test grid | On a corner, test power/speed for annealing. Target transparent film with slight conductivity. |
| 1.7n.2 | Select parameters | Start with moderate power (40–70%) and slower speeds (100–400 mm/min). Multiple passes may be needed. |
| 1.7n.3 | Laser channels | Run G-code that scans only the nFET channel areas. |
| 1.7n.4 | Cool down | 30 s between passes if multiple scans. |

**Expected result:** Laser-annealed zinc oxide should be transparent and show n-type conductivity (confirmed later).

### 1.8n Wash Unexposed Precursor

| Step | Action | Details |
|------|--------|---------|
| 1.8n.1 | Apply warm water + mild soap | Fill dam, soak 2–3 min. |
| 1.8n.2 | Agitate gently | Soft brush or pipette. |
| 1.8n.3 | Drain | Remove liquid via drain tube. |
| 1.8n.4 | Rinse thoroughly | Multiple water rinses, drain each time. |
| 1.8n.5 | Dry | Air dry. |
| 1.8n.6 | Inspect | nFET channels should be clear/transparent; wires unaffected. |

---

## Phase 1g: Gate Insulator and Electrodes (Common for Both FET Types)

### 1.9 Gate Insulator – Flood Polystyrene

| Step | Action | Details |
|------|--------|---------|
| 1.9.1 | Prepare styrene solution | 2% styrene in ethanol (or toluene). |
| 1.9.2 | Flood entire substrate | Apply enough to cover all features; spread evenly. |
| 1.9.3 | Polymerize | Heat bed 60–70°C for 30–60 min. Polystyrene grows on both copper oxide and zinc oxide surfaces. |
| 1.9.4 | Drain | Remove any excess via drain tube. |
| 1.9.5 | Inspect | Should see interference colours; target ~200 nm on channels (light blue). |

### 1.10 Gate Electrodes – LIFT

| Step | Action | Details |
|------|--------|---------|
| 1.10.1 | Prepare donor slide | Copper film on donor (50–100 nm) using electroless method (Appendix B). |
| 1.10.2 | Position donor | Place donor copper-side DOWN on metal ridge over gate areas of **all FETs**. |
| 1.10.3 | Install vacuum glass | Place 4mm glass on box top O-ring. |
| 1.10.4 | Connect vacuum | Pump to <1 mbar. |
| 1.10.5 | Laser transfer | Run LIFT G-code for all gate patterns. |
| 1.10.6 | Vent & remove | Slowly vent, remove vacuum glass and donor. |
| 1.10.7 | Inspect gates | USB microscope – gates visible; multimeter shows conductivity. |

*Note: Pads remain covered with polymer; will be opened as vias in Phase 2.*

---

## Phase 2: Multi-Layer Buildup

*(Identical to Version 1.0)*

- 2.1 Apply thick polystyrene insulator (5–10% styrene, multiple coats, 20–50 µm)
- 2.2 Laser vias to pads and gates
- 2.3 Fill vias with electroless copper (Appendix B, no nickel)
- 2.4 Deposit top copper layer via LIFT
- 2.5 Optional patterning

---

## Phase 3: Testing

*(Expanded to include CMOS functionality)*

| Step | Action | Expected Result |
|------|--------|-----------------|
| 3.1 | Visual inspection | All layers aligned, vias filled, no shorts. |
| 3.2 | Source–drain resistance per FET | High (FET off) for both types. |
| 3.3 | Gate control for pFET | Apply negative gate voltage, drain current increases (p-channel enhancement). |
| 3.4 | Gate control for nFET | Apply positive gate voltage, drain current increases (n-channel enhancement). |
| 3.5 | CMOS inverter test | Connect pFET and nFET in series; verify output inverts input. |
| 3.6 | Via continuity | Low resistance through vias. |

---

## Appendix A: Solution Recipes

*(Identical to Version 1.0)*

### A1. Copper Salt Solution (sacrificial layer)
- Copper sulfate pentahydrate: 12 g
- Corn syrup: 20 mL
- White vinegar: 30 mL
- Dish soap: 2–3 drops
- Stir until dissolved.

### A2. Copper Nanoparticle Ink (for pFET channels)
- Dissolve 5 g copper sulfate in 100 mL water.
- Dissolve 7 g ascorbic acid in 50 mL water.
- Slowly add ascorbic acid to copper sulfate while stirring; dark precipitate forms.
- Wash particles with water/ethanol, redisperse in ethanol with a drop of surfactant.

### A3. Electroplating Bath
- Copper sulfate pentahydrate: 250 g/L
- Sulfuric acid (3M): 50 mL/L (add acid to water)
- Distilled water

### A4. Polystyrene Coating Solution
- Styrene monomer: 2–10 vol% in toluene or ethanol (store in fridge, use fresh)

---

## Appendix B: Ascorbic Acid Electroless Copper (No Nickel)

*(Identical to Version 1.0)*

### B1. Stock Solutions
- **Solution A (Copper Complex):** Dissolve 10 g copper sulfate pentahydrate and 30 g EDTA in 500 mL water.
- **Solution B (Reducing Agent):** Dissolve 5 g ascorbic acid and 0.5 g sodium dodecylbenzenesulfonate in 100 mL water (prepare fresh).
- **Solution C (Stabilizer):** Dissolve 10 mg potassium ferrocyanide and 1 mg thiourea in 100 mL water.

### B2. Working Bath (1 L)
1. Mix 500 mL of Solution A, 100 mL of Solution B, and 100 mL of Solution C.
2. Add 15 g boric acid.
3. Dilute to 1 L with deionized water.
4. Adjust pH to 6.5–7.0 using dilute NaOH or H₂SO₄.

### B3. Plating Conditions
- Temperature: 50–60°C
- Plating rate: ~0.5–1.5 µm per hour
- Agitation: Gentle movement recommended

---

## Appendix Z1: Zinc Precursor (Undoped, for nFET Channels)

| Component | Amount | Role |
|-----------|--------|------|
| Zinc acetate dihydrate | 10 g | Zinc source |
| 2-Propanol (isopropanol) | 100 mL | Solvent |
| Monoethanolamine | 2–3 mL | Stabilizer |

### Preparation
1. Dissolve zinc acetate in isopropanol at 60°C with stirring.
2. Add monoethanolamine dropwise while stirring; solution should become clear.
3. Cool to room temperature. Filter if necessary.
4. Use within a few hours; discard if precipitation occurs.

*Note: No dopant is added; undoped ZnO forms n-type due to native defects.*

---

## Troubleshooting

*(Expanded to cover both channel types)*

| Problem | Possible Cause | Solution |
|---------|----------------|----------|
| **pFET channel not dark** | Laser power too low for copper oxidation | Increase power; slow speed |
| **nFET channel not transparent** | Zinc precursor decomposed (too high power) | Reduce power; use multiple passes |
| **nFET shows p-type behavior** | Accidental doping or measurement error | Check hot probe; verify with gate bias |
| **Cross-contamination** | Zinc precursor affected copper oxide | Ensure thorough washing between steps; use separate flooding |
| **Polystyrene not adhering to ZnO** | Surface not activated | Ensure ZnO fully annealed; try brief oxygen plasma if available |
| **CMOS inverter not working** | Threshold voltages mismatched | Adjust gate oxide thickness or channel dimensions |
| **Poor adhesion of electroless copper** | Surface contamination | Clean with dilute acid (5% H₂SO₄) before plating |
| **Vias not filling completely** | Aspect ratio too high; solution not wetting | Use surfactant; apply multiple cycles |
| **Laser cutting not isolating** | Power too low; copper too thick | Increase power; multiple passes |
| **Polystyrene not polymerizing** | Temperature too low; no catalyst | Ensure copper oxide present; increase temperature |
| **LIFT transfer fails** | Vacuum insufficient; donor gap too large | Improve vacuum; reduce ridge thickness |
