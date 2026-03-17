# Complete DIY pMOS Integrated Circuit Fabrication Process
## Using 3D Printer with Laser Head and Heated Bed, Ascorbic Acid Electroless Copper

This document outlines a complete, step-by-step process for fabricating a pMOS integrated circuit on a glass substrate using a 3D printer equipped with a laser head and heated bed, along with DIY-friendly chemical methods. The process is designed so that the substrate remains fixed on the bed throughout all phases, with all coordinates pre-programmed in G-code files for precise alignment.

---

## Table of Contents
1. [Materials & Equipment](#materials--equipment)
2. [Safety Notes](#safety-notes)
3. [Phase 0: Setup & Calibration](#phase-0-setup--calibration)
4. [Phase 1: Bottom Layer FETs (Source, Drain, Channel, Gate)](#phase-1-bottom-layer-fets-source-drain-channel-gate)
5. [Phase 2: Multi-Layer Buildup (Insulator, Vias, Top Copper)](#phase-2-multi-layer-buildup-insulator-vias-top-copper)
6. [Phase 3: Testing](#phase-3-testing)
7. [Appendix A: Solution Recipes](#appendix-a-solution-recipes)
8. [Appendix B: Ascorbic Acid Electroless Copper](#appendix-b-ascorbic-acid-electroless-copper)
9. [Appendix C: Mini Vacuum Cell for LIFT](#appendix-c-mini-vacuum-cell-for-lift)
10. [Troubleshooting](#troubleshooting)

---

## Materials & Equipment

### Consumables
- Glass plate (microscope slide or 2"×2")
- Copper sulfate pentahydrate (root killer)
- Corn syrup (grocery)
- White vinegar
- Dish soap (any liquid detergent)
- Styrene monomer (≥99%, chemical supplier)
- Ascorbic acid (Vitamin C, health food store)
- EDTA (ethylenediaminetetraacetic acid) or Rochelle salt (potassium sodium tartrate)
- Nickel sulfate hexahydrate (optional but recommended)
- Boric acid
- Potassium ferrocyanide (stabilizer)
- Sodium dodecylbenzenesulfonate (surfactant) or Tween-80
- Thiourea (optional stabilizer)
- Sodium hydroxide or sulfuric acid (pH adjustment)
- Deionized or distilled water
- Isopropyl alcohol (IPA)
- Copper foil or wire (for electroplating anode)
- Donor glass slides (for LIFT)
- Vacuum grease
- Spacers (tape, foil, or precision shims, 100–500 µm)

### Equipment
- 3D printer with laser head (e.g., 10W or higher) and heated bed
- USB microscope with adjustable arm
- Multimeter
- DC power supply (0–5V, 0–1A)
- Small vacuum pump (used refrigeration pump, venturi, or hand pump)
- Vacuum tubing and fittings
- Thick glass or acrylic for vacuum dome (must clear laser head)
- Silicone gasket or 3D-printed dam with vacuum port
- Pipettes, syringes, soft brushes, lint-free wipes
- Fume extraction (for laser and some chemical steps)
- pH meter or pH paper (range 5–8)
- Thermometer
- Hot plate or heat source (optional)

---

## Safety Notes
- **Laser safety:** Never look directly at laser; use enclosure or safety glasses. Ensure good ventilation as laser processing may produce fumes.
- **Chemical safety:** Wear nitrile gloves, safety glasses, and lab coat. Work in a well-ventilated area.
- **Styrene monomer:** Flammable, strong odor – use in fume hood or with ventilation.
- **Copper salts:** Moderately toxic – avoid ingestion; wash hands after handling.
- **Ascorbic acid/EDTA:** Generally safe but may irritate skin; rinse with water.
- Dispose of chemical waste according to local regulations.

---

## Phase 0: Setup & Calibration

| Step | Action | Details |
|------|--------|---------|
| 0.1 | Clean glass plate | Scrub with soap, rinse, wipe with IPA, air dry. |
| 0.2 | Mount plate | Secure with clamps on heated bed; ensure no movement. |
| 0.3 | Install containment dam | 3D-printed or silicone dam around plate, sealed with vacuum grease if needed. Height >1 mm but lower than laser head clearance. |
| 0.4 | Set work origin | Set X0, Y0 at a corner of the plate; all G-code files reference this origin. |
| 0.5 | Focus laser | Use focus tool to focus on glass surface. |
| 0.6 | Prepare stock solutions | See Appendix A for recipes. |
| 0.7 | Load G-code files | Prepare G-code files for each laser step (wires, bridge, vias, LIFT, etc.) with all coordinates pre-programmed. |

---

## Phase 1: Bottom Layer FETs (Source, Drain, Channel, Gate)

### 1.1 Deposit Copper Salt Layer (Sacrificial)

| Step | Action | Details |
|------|--------|---------|
| 1.1.1 | Clean surface | Wipe with IPA inside dam, wick dry. |
| 1.1.2 | Apply copper salt solution | Pipette enough to cover entire plate (recipe A1). Spread gently. |
| 1.1.3 | Dry | Room temp 1–2 h or heated bed 40–50°C until film is dry and uniform. |
| 1.1.4 | Inspect | USB microscope – film should be crack‑free. |

### 1.2 Laser Pattern Source/Drain Wires (Seed Layer)

| Step | Action | Details |
|------|--------|---------|
| 1.2.1 | Material test grid | Run test G-code with varying power (30–80%) and speed (200–800 mm/min) on a corner. |
| 1.2.2 | Select parameters | Choose settings that give metallic appearance and low resistance. Update main G-code accordingly. |
| 1.2.3 | Laser wires | Run G-code for source/drain pattern. **Include a thin sacrificial connection network** connecting all copper features that will later be electroplated. This ensures electrical continuity for uniform plating. **All coordinates are pre-programmed.** |
| 1.2.4 | Cool down | Wait 30 s. |

### 1.3 Wash Away Unsintered Salt

| Step | Action | Details |
|------|--------|---------|
| 1.3.1 | Apply warm water | Fill dam, soak 2–3 min. |
| 1.3.2 | Agitate gently | Soft brush or pipette stream. |
| 1.3.3 | Wick away | Use syringe or absorbent wick to remove liquid. |
| 1.3.4 | Rinse | Fresh water 2–3×, wick each time. |
| 1.3.5 | Dry | Air dry or gentle warm air. |
| 1.3.6 | Inspect & verify | Wires visible; multimeter shows continuity across the entire sacrificial network. |

### 1.4 Electroplate to Thicken Wires

| Step | Action | Details |
|------|--------|---------|
| 1.4.1 | Prepare electroplating bath | Copper sulfate + sulfuric acid (recipe A3). |
| 1.4.2 | Connect electrical contacts | Use alligator clips to contact the seed layer at multiple points. Connect plate as cathode, copper anode. |
| 1.4.3 | Plate | Apply current 0.3–0.5 A for 10–30 min to achieve several µm thickness. |
| 1.4.4 | Rinse and dry | Remove from bath, rinse with water, dry gently. |

### 1.5 Laser Ablate Sacrificial Connections (Isolate Devices)

| Step | Action | Details |
|------|--------|---------|
| 1.5.1 | Run isolation G-code | Run pre-programmed G-code that cuts through all sacrificial connections, electrically isolating each FET and component. |
| 1.5.2 | Verify isolation | Multimeter between source and drain of each FET should show open circuit (high resistance). |

### 1.6 Deposit Nanoparticle Ink for Channel Bridges

| Step | Action | Details |
|------|--------|---------|
| 1.6.1 | Clean surface | Gentle IPA wipe, avoid disturbing wires. |
| 1.6.2 | Prepare Cu nanoparticles | Ascorbic acid reduction of copper sulfate (recipe A2). |
| 1.6.3 | Apply ink | Flood entire plate inside dam, spread evenly. |
| 1.6.4 | Partial dry | Air dry 20–30 min until tacky. |
| 1.6.5 | Verify coverage | USB microscope – film covers all gaps and wires. |

### 1.7 Laser Bridge & Oxidize Channels

| Step | Action | Details |
|------|--------|---------|
| 1.7.1 | Material test grid | On a corner, test power/speed for sintering + oxidation. |
| 1.7.2 | Select parameters | Look for dark brown/black colour, slight conductivity. Update G-code. |
| 1.7.3 | Laser channels | Run G-code that scans all channel regions (typically 200 µm wide lines between source and drain of each FET). |
| 1.7.4 | Cool down | 30 s. |

### 1.8 Wash Unsintered Nanoparticles

| Step | Action | Details |
|------|--------|---------|
| 1.8.1 | Apply warm water + soap | Fill dam, soak 2–3 min. |
| 1.8.2 | Agitate gently | Soft brush or pipette. |
| 1.8.3 | Wick away | Remove liquid. |
| 1.8.4 | Rinse thoroughly | Multiple water rinses. |
| 1.8.5 | Dry | Air dry. |
| 1.8.6 | Inspect | Channels should be dark; wires shiny. |

### 1.9 Gate Insulator – Flood Polystyrene

| Step | Action | Details |
|------|--------|---------|
| 1.9.1 | Prepare styrene solution | 2% styrene in ethanol (or toluene). |
| 1.9.2 | Flood entire plate | Apply enough to cover all features; spin or tilt for uniformity. |
| 1.9.3 | Polymerize | Heat bed 60–70°C for 30–60 min. Polystyrene grows on all copper oxide surfaces. |
| 1.9.4 | Inspect | Should see interference colours; target ~200 nm on channels (light blue). |

### 1.10 Gate Electrodes – LIFT

| Step | Action | Details |
|------|--------|---------|
| 1.10.1 | Prepare donor slide | Coat donor glass with thin copper (~50–100 nm) using ascorbic acid electroless copper (Appendix B). |
| 1.10.2 | Position donor | Place donor copper‑side DOWN on spacers (100–200 µm thick) over gate areas. |
| 1.10.3 | Install vacuum dome | Place glass dome over dam, seal with vacuum grease. Connect to vacuum pump. |
| 1.10.4 | Evacuate | Pump down to <1 mbar (rotary vane pump recommended). |
| 1.10.5 | Laser transfer | Run LIFT G-code that scans all gate patterns. |
| 1.10.6 | Vent & remove | Slowly vent, remove dome and donor. |
| 1.10.7 | Inspect gates | USB microscope – gates should be visible; multimeter shows conductivity. |

*Note: Pads are still covered with polymer; they will be opened later as vias.*

---

## Phase 2: Multi-Layer Buildup (Insulator, Vias, Top Copper)

### 2.1 Apply Thick Polystyrene Insulator

| Step | Action | Details |
|------|--------|---------|
| 2.1.1 | Clean surface | Gentle IPA wipe. |
| 2.1.2 | Flood styrene (higher conc.) | Use 5–10% styrene in solvent; repeat coats to build 20–50 µm. Dry between coats (60°C bed). |
| 2.1.3 | Fully polymerize | Final cure at 60–70°C for 2–4 h. |

### 2.2 Laser Vias (to Pads and Gates)

| Step | Action | Details |
|------|--------|---------|
| 2.2.1 | Material test vias | On a dummy sample, find parameters that ablate polystyrene but stop at copper. |
| 2.2.2 | Drill vias | Run via-drilling G-code (all pad and gate coordinates pre-programmed). Diameter 200–300 µm. |
| 2.2.3 | Inspect | USB microscope – should see shiny copper at via bottoms. |
| 2.2.4 | Clean vias | Gentle solvent rinse, blow dry. |

### 2.3 Fill Vias with Copper (Electroless via Ascorbic Acid)

| Step | Action | Details |
|------|--------|---------|
| 2.3.1 | Prepare ascorbic acid electroless copper bath | See Appendix B for full recipe. |
| 2.3.2 | Pre-wet vias | Apply a drop of IPA into each via to ensure wetting. |
| 2.3.3 | Apply plating solution | Using a fine pipette, fill each via with electroless solution. |
| 2.3.4 | Heat | Set heated bed to 45–50°C. |
| 2.3.5 | Plate | Maintain temperature for 30–60 minutes; replenish solution if needed. |
| 2.3.6 | Rinse | Gently rinse with water, wick dry. |
| 2.3.7 | Inspect & test | Multimeter from top of via to underlying pad – should show low resistance. Repeat if necessary. |

### 2.4 Deposit Top Copper Layer (LIFT)

| Step | Action | Details |
|------|--------|---------|
| 2.4.1 | Prepare donor | Copper film on donor (200–500 nm thick) using electroless or other method. |
| 2.4.2 | Align donor | Over the area needing top traces (e.g., bond pads, interconnects). Use spacers and vacuum dome. |
| 2.4.3 | Evacuate | <1 mbar. |
| 2.4.4 | Laser transfer | Run top-layer LIFT G-code (includes pads over vias and interconnects). |
| 2.4.5 | Vent & remove | |
| 2.4.6 | Inspect | USB microscope; conductivity test between top pads and bottom pads through vias. |

### 2.5 (Optional) Further Patterning

If additional isolation is needed, run G-code for laser ablation at low power to cut unwanted copper traces.

---

## Phase 3: Testing

| Step | Action | Expected Result |
|------|--------|-----------------|
| 3.1 | Visual inspection | All layers aligned, vias filled, no visible shorts. |
| 3.2 | Source–drain resistance per FET | High (FET off) – measure with multimeter. |
| 3.3 | Gate control | Apply gate voltage, measure drain current modulation (requires external circuit). |
| 3.4 | Via continuity | Low resistance between top pads and bottom pads through vias. |
| 3.5 | Inter‑layer isolation | High resistance between different nets. |

---

## Appendix A: Solution Recipes

### A1. Copper Salt Solution (for sacrificial layer)
- Copper sulfate pentahydrate: 12 g
- Corn syrup: 20 mL
- White vinegar: 30 mL
- Dish soap: 2–3 drops
- Stir until dissolved.

### A2. Copper Nanoparticle Ink (ascorbic acid reduction)
- Dissolve 5 g copper sulfate in 100 mL water.
- Dissolve 7 g ascorbic acid in 50 mL water (separately).
- Slowly add ascorbic acid to copper sulfate while stirring; dark precipitate forms.
- Let settle, decant supernatant, wash particles with water/ethanol, redisperse in ethanol with a drop of surfactant.

### A3. Electroplating Bath
- Copper sulfate pentahydrate: 250 g/L
- Sulfuric acid (3M): 50 mL/L (add acid to water, never reverse)
- Distilled water

### A4. Polystyrene Coating Solution
- Styrene monomer: 2–10 vol% in toluene or ethanol (for thick layers, use higher concentration).
- Store in fridge, use fresh.

---

## Appendix B: Ascorbic Acid Electroless Copper

This is the primary method for electroless copper deposition, used for via filling and donor preparation. It is safer than formaldehyde-based systems.

### B1. Stock Solutions
Prepare the following stock solutions for easy mixing:
- **Solution A (Copper Complex):** Dissolve 8 g copper sulfate pentahydrate, 25 g EDTA, and 0.8 g nickel sulfate hexahydrate in 500 mL water.
- **Solution B (Reducing Agent):** Dissolve 3.2 g ascorbic acid and 0.5 g sodium dodecylbenzenesulfonate in 100 mL water (prepare fresh).
- **Solution C (Stabilizer):** Dissolve 7 mg potassium ferrocyanide and 0.5 mg thiourea in 100 mL water.

### B2. Working Bath (1 L)
1. Mix 500 mL of Solution A, 100 mL of Solution B, and 100 mL of Solution C.
2. Add 15 g boric acid.
3. Dilute to 1 L with deionized water.
4. Adjust pH to 6.5–7.0 using dilute NaOH or H₂SO₄.

### B3. Plating Conditions
- Temperature: 45–60°C
- Plating rate: ~1–3 µm per hour
- Agitation: Gentle movement recommended to release hydrogen bubbles
- Substrate activation: Copper surfaces are auto-catalytic; no separate sensitization needed if copper is clean.

### B4. Troubleshooting
- **No plating:** Increase temperature, check pH, ensure nickel catalyst is present.
- **Black deposit:** Stabilizer too low; add more potassium ferrocyanide.
- **Slow plating:** Increase temperature; replenish ascorbic acid.

---

## Appendix C: Mini Vacuum Cell for LIFT

- **Dam:** 3D-print a ring with a groove for an O‑ring and a barbed fitting for vacuum hose. Height ~2 mm.
- **Top window:** 3 mm thick borosilicate glass, cut to size, with polished edges.
- **Sealing:** Apply vacuum grease to dam top, place glass, press gently.
- **Spacers:** Use strips of Kapton tape or metal shims to set donor–target gap (100–500 µm).

**Pump-down procedure:** Connect pump, evacuate slowly to avoid disturbing donor. Check for leaks.

---

## Troubleshooting

| Problem | Possible Cause | Solution |
|---------|----------------|----------|
| **Poor adhesion of electroless copper** | Surface contamination | Clean with dilute acid (5% H₂SO₄) before plating |
| **Vias not filling completely** | Aspect ratio too high; solution not wetting | Use surfactant; apply multiple cycles |
| **Laser cutting not isolating** | Power too low; copper too thick | Increase power; multiple passes |
| **Polystyrene not polymerizing** | Temperature too low; no catalyst | Ensure copper oxide present; increase temperature |
| **LIFT transfer fails** | Vacuum insufficient; donor gap too large | Improve vacuum; reduce spacer thickness |
| **Short between layers** | Insulator too thin; pinholes | Apply thicker polymer; multiple coats |
| **FET not modulating** | Gate oxide too thick; channel not oxidized | Adjust oxidation parameters; measure oxide thickness via color |

---

This complete process integrates all the techniques: copper salt patterning, electroplating, nanoparticle sintering, ascorbic acid electroless copper, LIFT, and polystyrene insulation. All laser steps are pre-programmed in G-code, ensuring precise alignment without manual coordinate measurement. The result is a fully functional pMOS integrated circuit with multi-layer interconnect capability, all fabricated on a stationary substrate using a 3D printer with laser head and heated bed.

Good luck with your fabrication!
