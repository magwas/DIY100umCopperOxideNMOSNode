# Complete DIY FET Fabrication Process (Snapmaker 2.0)

**Plate remains fixed on Snapmaker bed throughout all phases.**  
**All coordinates recorded for alignment of vias and top layers.**  
**Unwanted copper is ablated before applying nanoparticle bridge (1.4).**

---

## 📦 **Materials & Equipment**

### Consumables
- Glass plate (e.g., microscope slide or 2"×2")
- Copper sulfate (root killer)
- Corn syrup (grocery)
- White vinegar
- Dish soap
- Styrene monomer (≥99%, chemical supplier)
- Ascorbic acid (health food store) – for nanoparticles
- Sodium hydroxide (optional, for pH adjustment)
- Ethanol or isopropyl alcohol
- Distilled water
- Chlorosulfonic acid (⚠️ extreme caution, fume hood)
- Hydrazine solution (5% and 80%, ⚠️ toxic)
- Ammoniacal copper solution (copper sulfate + ammonia)
- Vacuum grease
- Donor glass slides (for LIFT)
- Copper foil or wire (for electroplating anode)

### Equipment
- Snapmaker 2.0 with 10W laser module
- Heated bed (optional but helpful)
- USB microscope with adjustable arm
- Multimeter
- DC power supply (0-5V, 0-1A)
- Small vacuum pump (used refrigeration pump, venturi, or hand pump)
- Vacuum tubing and fittings
- Thick glass or acrylic for vacuum dome (must clear laser head)
- Silicone gasket or 3D‑printed dam with vacuum port
- Spacers (tape, foil, or precision shims, 100–500 µm)
- Pipettes, syringes, soft brushes, lint‑free wipes
- Fume extraction (for laser and chemical steps)

---

## ⚠️ **Critical Safety Notes**
- Chlorosulfonic acid reacts violently with water – use in fume hood, have sodium bicarbonate on hand.
- Hydrazine is toxic and possibly carcinogenic – handle with gloves, work in fume hood.
- Styrene monomer is flammable and has a strong odor – use in well‑ventilated area.
- Laser processing may produce fumes – ensure exhaust or wear appropriate respirator.
- Wear nitrile gloves, safety glasses, and lab coat for all wet chemistry.

---

## 📐 **Phase 0: Setup & Calibration**

| Step | Action | Details |
|------|--------|---------|
| 0.1 | Clean glass plate | Scrub with soap, rinse, wipe with isopropyl alcohol, air dry. |
| 0.2 | Mount plate | Secure with clamps on Snapmaker bed, ensure no movement. |
| 0.3 | Install containment dam | 3D‑printed or silicone dam around plate, sealed with vacuum grease if needed. Height >1mm but lower than laser head clearance. |
| 0.4 | Set work origin | Set X0,Y0 at a corner of the plate; record for all future patterns. |
| 0.5 | Focus laser | Use Snapmaker focus tool to focus on glass surface. |
| 0.6 | Prepare stock solutions | See Appendix A for recipes. |

---

## 🔬 **Phase 1: Bottom FET (Source, Drain, Channel, Gate)**

### **1.1 Deposit Copper Salt Layer (Sacrificial)**

| Step | Action | Details |
|------|--------|---------|
| 1.1.1 | Clean surface | Wipe with isopropyl alcohol inside dam, wick dry. |
| 1.1.2 | Apply copper salt solution | Pipette enough to cover entire plate (use recipe A1). Spread gently. |
| 1.1.3 | Dry | Room temp 1–2 h or heated bed 40–50°C until film is dry and uniform. |
| 1.1.4 | Inspect | USB microscope – film should be crack‑free. |

### **1.2 Laser Pattern Source/Drain Wires (Seed Layer)**

| Step | Action | Details |
|------|--------|---------|
| 1.2.1 | Material test grid | Laser small squares with varying power (30–80%) and speed (200–800 mm/min). |
| 1.2.2 | Select parameters | Choose settings that give metallic appearance and low resistance (probe with multimeter). |
| 1.2.3 | Laser wires | Run design with L=100 µm, W=200 µm for source and drain. **Include a thin sacrificial connection between source and drain** (e.g., a 50µm wide line) to ensure electrical continuity for electroplating. **Record coordinates of pads.** |
| 1.2.4 | Cool down | Wait 30 s. |

### **1.3 Wash Away Unsintered Salt**

| Step | Action | Details |
|------|--------|---------|
| 1.3.1 | Apply warm water | Fill dam, soak 2–3 min. |
| 1.3.2 | Agitate gently | Soft brush or pipette stream. |
| 1.3.3 | Wick away | Use syringe or absorbent wick to remove liquid. |
| 1.3.4 | Rinse | Fresh water 2–3×, wick each time. |
| 1.3.5 | Dry | Air dry or gentle warm air. |
| 1.3.6 | Inspect & verify | Wires visible; multimeter shows continuity between source and drain (due to sacrificial bridge). |

### **1.4 Electroplate to Thicken Wires**

| Step | Action | Details |
|------|--------|---------|
| 1.4.1 | Prepare electroplating bath | Copper sulfate + sulfuric acid (recipe A4). |
| 1.4.2 | Connect electrical contacts | Use alligator clips to contact the seed layer (via the sacrificial bridge). Connect plate as cathode, copper anode. |
| 1.4.3 | Plate | Apply current 0.3–0.5 A for 10–30 min to achieve several µm thickness. |
| 1.4.4 | Rinse and dry | Remove from bath, rinse with water, dry gently. |

### **1.5 Laser Ablate Sacrificial Bridge (Separate Source/Drain)**

| Step | Action | Details |
|------|--------|---------|
| 1.5.1 | Locate sacrificial bridge | Use USB microscope and coordinates. |
| 1.5.2 | Laser cut | Use moderate power (e.g., 50–70%) to ablate the thin bridge, fully separating source and drain electrically. |
| 1.5.3 | Verify isolation | Multimeter between source and drain should show open circuit (high resistance). |

### **1.6 Deposit Nanoparticle Ink for Channel Bridge**

| Step | Action | Details |
|------|--------|---------|
| 1.6.1 | Clean surface | Gentle isopropyl alcohol wipe, avoid disturbing wires. |
| 1.6.2 | Prepare Cu nanoparticles | Ascorbic acid reduction of copper sulfate (recipe A2). |
| 1.6.3 | Apply ink | Flood entire plate inside dam, spread evenly. |
| 1.6.4 | Partial dry | Air dry 20–30 min until tacky. |
| 1.6.5 | Verify coverage | USB microscope – film covers gap and wires. |

### **1.7 Laser Bridge & Oxidize Channel**

| Step | Action | Details |
|------|--------|---------|
| 1.7.1 | Material test grid | On a corner of the nanoparticle film, test power/speed for sintering + oxidation. |
| 1.7.2 | Select parameters | Look for dark brown/black colour, slight conductivity. |
| 1.7.3 | Laser channel | Scan a 200 µm wide line between source and drain. |
| 1.7.4 | Cool down | 30 s. |

### **1.8 Wash Unsintered Nanoparticles**

| Step | Action | Details |
|------|--------|---------|
| 1.8.1 | Apply warm water + soap | Fill dam, soak 2–3 min. |
| 1.8.2 | Agitate gently | Soft brush or pipette. |
| 1.8.3 | Wick away | Remove liquid. |
| 1.8.4 | Rinse thoroughly | Multiple water rinses. |
| 1.8.5 | Dry | Air dry. |
| 1.8.6 | Inspect | Channel should be dark; wires shiny. |

### **1.9 Gate Insulator – Flood Polystyrene**

| Step | Action | Details |
|------|--------|---------|
| 1.9.1 | Prepare styrene solution | 2% styrene in ethanol (or toluene). |
| 1.9.2 | Flood entire plate | Apply enough to cover all features; spin or tilt for uniformity. |
| 1.9.3 | Polymerize | Heat bed 60–70°C for 30–60 min. Polystyrene grows on all copper oxide surfaces. |
| 1.9.4 | Inspect | Should see interference colours; target ~200 nm on channel (light blue). |

### **1.10 Gate Electrode – LIFT**

| Step | Action | Details |
|------|--------|---------|
| 1.10.1 | Prepare donor slide | Coat donor glass with thin copper (~50–100 nm) using electroless or sputtering. |
| 1.10.2 | Position donor | Place donor copper‑side DOWN on spacers (100–200 µm thick) over gate area. |
| 1.10.3 | Install vacuum dome | Place glass dome over dam, seal with vacuum grease. Connect to vacuum pump. |
| 1.10.4 | Evacuate | Pump down to <1 mbar (rotary vane pump recommended). |
| 1.10.5 | Laser transfer | Use power/speed from LIFT test (e.g., 60–80%, 200–400 mm/min) to scan gate pattern. |
| 1.10.6 | Vent & remove | Slowly vent, remove dome and donor. |
| 1.10.7 | Inspect gate | USB microscope – gate should be visible; multimeter shows conductivity. |

*Note: Pads are still covered with polymer; they will be opened later as vias.*

---

## 📐 **Phase 2: Multi‑layer Buildup (Thick Insulator, Vias, Top Copper)**

### **2.1 Apply Thick Polystyrene Insulator**

| Step | Action | Details |
|------|--------|---------|
| 2.1.1 | Clean surface | Gentle isopropyl alcohol wipe. |
| 2.1.2 | Flood styrene (higher conc.) | Use 5–10% styrene in solvent; repeat coats to build 20–50 µm. Dry between coats (60°C bed). |
| 2.1.3 | Fully polymerize | Final cure at 60–70°C for 2–4 h. |

### **2.2 Laser Vias (to Pads and Gate)**

| Step | Action | Details |
|------|--------|---------|
| 2.2.1 | Material test vias | On a dummy sample, find parameters that ablate polystyrene but stop at copper (copper acts as etch stop). |
| 2.2.2 | Drill vias | Using recorded coordinates, laser vias at source pad, drain pad, and gate pad. Diameter 200–300 µm. |
| 2.2.3 | Inspect | USB microscope – should see shiny copper at via bottom. |
| 2.2.4 | Clean vias | Gentle solvent rinse, blow dry. |

### **2.3 Fill Vias with Copper (Nanoparticle Sintering)**

| Step | Action | Details |
|------|--------|---------|
| 2.3.1 | Prepare Cu nanoparticle paste | Concentrate nanoparticle ink to a thick paste (by evaporation). |
| 2.3.2 | Apply paste into vias | Use a fine needle or syringe to fill vias completely. Slight overfill is okay. |
| 2.3.3 | Dry | Room temp or gentle heat to remove solvent. |
| 2.3.4 | Laser sinter | Use moderate power (e.g., 30–50%) to scan over vias, fusing nanoparticles into dense copper. |
| 2.3.5 | Inspect & test | Multimeter from top of via to underlying pad – should show low resistance. |

### **2.4 Deposit Top Copper Layer (LIFT)**

| Step | Action | Details |
|------|--------|---------|
| 2.4.1 | Prepare donor | Copper film on donor (200–500 nm thick). |
| 2.4.2 | Align donor | Over the area needing top traces (e.g., bond pads, interconnects). Use spacers and vacuum dome. |
| 2.4.3 | Evacuate | <1 mbar. |
| 2.4.4 | Laser transfer | Pattern top copper features (including pads over vias). |
| 2.4.5 | Vent & remove | |
| 2.4.6 | Inspect | USB microscope; conductivity test between top pads and bottom pads through vias. |

### **2.5 (Optional) Further Patterning**

If you need to isolate additional traces, use laser ablation at low power to cut unwanted copper. (This step is optional and not required if your LIFT pattern already defines all traces.)

---

## 🔌 **Phase 3: Testing**

| Step | Action | Expected Result |
|------|--------|-----------------|
| 3.1 | Visual inspection | All layers aligned, vias filled, no visible shorts. |
| 3.2 | Source–drain resistance | High (FET off) – measure with multimeter. |
| 3.3 | Gate control | Apply gate voltage, measure drain current modulation (requires external circuit). |
| 3.4 | Via continuity | Low resistance between top pads and bottom pads through vias. |
| 3.5 | Inter‑layer isolation | High resistance between different nets. |

---

## 🧪 **Appendix A: Solution Recipes**

### A1. Copper Salt Solution (for sacrificial layer)
- Copper sulfate pentahydrate: 12 g
- Corn syrup: 20 mL
- White vinegar: 30 mL
- Dish soap: 2–3 drops
- Stir until dissolved.

### A2. Copper Nanoparticle Ink (ascorbic acid reduction)
- Dissolve 5 g copper sulfate in 100 mL water.
- Dissolve 7 g ascorbic acid in 50 mL water (separately).
- Slowly add ascorbic acid to copper sulfate while stirring; dark precipitate forms.
- Let settle, decant supernatant, wash particles with water/ethanol, redisperse in ethanol with a drop of surfactant.

### A3. Electroless Copper Seed (for vias and LIFT donors)
*For chlorosulfonation method (use only if comfortable with hazardous chemicals):*
- Chlorosulfonic acid (neat)
- 80% hydrazine solution
- Ammoniacal copper: dissolve 5 g copper sulfate in 50 mL water, add concentrated ammonia until deep blue.

**Safer alternative:** Use commercial electroless copper kits (e.g., from plating suppliers) or simply sputter a thin seed layer.

### A4. Electroplating Bath
- Copper sulfate pentahydrate: 250 g/L
- Sulfuric acid (3M): 50 mL/L (add acid to water, never reverse)
- Distilled water

### A5. Polystyrene Coating Solution
- Styrene monomer: 2–10 vol% in toluene or ethanol (for thick layers, use higher concentration).
- Store in fridge, use fresh.

---

## 🔧 **Appendix B: Building the Mini Vacuum Cell**

- **Dam:** 3D‑print a ring with a groove for an O‑ring and a barbed fitting for vacuum hose. Height ~2 mm.
- **Top window:** 3 mm thick borosilicate glass, cut to size, with polished edges.
- **Sealing:** Apply vacuum grease to dam top, place glass, press gently.
- **Spacers:** Use strips of Kapton tape or metal shims to set donor–target gap (100–500 µm).

**Pump-down procedure:** Connect pump, evacuate slowly to avoid disturbing donor. Check for leaks.

---

## 📝 **Final Notes**

- **Coordinate logging:** After each laser step, record the coordinates of critical features (pads, gate) in a notebook or spreadsheet. This is essential for aligning later vias.
- **Test coupons:** Always run material tests on separate dummy slides before processing your main FET.
- **Documentation:** Take photos at every step with the USB microscope; note any failures and successes.

This complete process combines flood coating, LIFT, electroplate‑all‑then‑cut, pad‑as‑via, and nanoparticle‑sintered vias. It is a comprehensive DIY recipe for a multi‑layer FET using only a Snapmaker and basic chemistry.
