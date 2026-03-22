```markdown
# Multilayer Process: Alternating NaCl Insulator and Sintered Copper Conductor

This document describes a DIY process for building alternating layers of sodium chloride (NaCl) insulator and laser‑sintered copper on a substrate that already contains copper wires, Cu₂O, and ZnO. The process is designed to be performed entirely in a fixed fixture with a dam, drain, and heated bed, using chemicals that can be synthesized or obtained from common sources.

---

## 1. Overview

The goal is to create a stack of thin, alternating insulating and conducting layers. Each insulator layer is deposited from a dilute aqueous NaCl solution, then dried to form a thin crystalline film. Each copper layer is deposited from a suspension of copper nanoparticles in anhydrous ethylene glycol (EG), then laser‑sintered to form a continuous, conductive film. The layers are built up cycle by cycle, with careful control of thickness and solvent compatibility.

| Layer | Material | Deposition Method | Solvent | Drying / Sintering |
|-------|----------|-------------------|--------|--------------------|
| Insulator | NaCl | Flood with dilute solution, drain, evaporate | Water | 60–80 °C heated bed |
| Conductor | Cu nanoparticles | Flood with suspension, drain | Anhydrous EG | Laser sintering |

Because NaCl is soluble in water but almost insoluble in pure EG, the copper suspension can be applied without damaging the insulator, provided the EG is thoroughly dried. The copper nanoparticles are synthesized in EG with a small amount of water, then washed and redispersed in dry EG to remove water and by‑products.

---

## 2. Materials and Equipment

### 2.1 Chemicals

| Item | Source / Notes |
|------|----------------|
| Sodium chloride (NaCl) | Table salt; dissolve in deionized water |
| Copper(II) chloride dihydrate (CuCl₂·2H₂O) | Chemical supplier (or make from CuSO₄ + HCl) |
| Ascorbic acid (vitamin C) | Pharmacy, health food store |
| Ethylene glycol (EG) | Automotive antifreeze (≥95% EG) or pure grade |
| 3A molecular sieves | Online, chemical supplier – for drying EG |
| Polyvinylpyrrolidone (PVP, optional) | Improves nanoparticle stability |
| Deionized water | Grocery store, distilled |

### 2.2 Equipment

- Fixed fixture with dam, drain, and heated bed
- Hot plate or stirrer (for nanoparticle synthesis)
- Centrifuge or settling vessel (for washing nanoparticles)
- Laser module (≥2 W, adjustable power)
- USB microscope
- Glass beakers, pipettes, filter paper

---

## 3. Preparation of Anhydrous Ethylene Glycol

Commercial EG contains 0.5–2 wt% water. To prevent dissolution of the NaCl insulator, the EG used for copper deposition must be dried to <0.1 wt% water.

1. **Activate molecular sieves**: Heat 3A molecular sieves in an oven at 200–250 °C for 2–3 hours. Cool in a sealed container.
2. **Add sieves to EG**: Place EG in a glass jar, add ~10 g of activated sieves per 100 mL EG. Seal tightly.
3. **Wait 24–48 hours** with occasional shaking.
4. **Filter** through a coffee filter to remove sieves. Store the dry EG in a sealed container.

---

## 4. Synthesis of Copper Nanoparticles and Preparation of Anhydrous Ink

Copper nanoparticles are synthesized in EG with a small amount of water (from the copper salt hydrate). After synthesis, they are washed and redispersed in dry EG to remove water and by‑products.

### 4.1 Materials for Synthesis

| Component | Amount |
|-----------|--------|
| CuCl₂·2H₂O | 0.68 g (4 mmol) |
| Ascorbic acid | 1.4 g (8 mmol) |
| Ethylene glycol (not dried) | 40 mL |
| PVP (optional) | 0.2 g |

### 4.2 Synthesis (Conventional Heating)

1. Dissolve CuCl₂·2H₂O and PVP (if using) in 20 mL EG in a glass beaker.
2. Dissolve ascorbic acid in 20 mL EG in a separate container.
3. Heat the copper solution to 80 °C with stirring.
4. Add the ascorbic acid solution quickly. The color will change from blue → green → yellow → red‑brown.
5. Maintain at 80 °C for 16 hours with stirring.
6. Cool to room temperature. The product is a colloidal suspension of copper nanoparticles in EG/water.

### 4.3 Washing and Redispersion in Dry EG

1. **Centrifuge** the suspension at high speed (or let settle overnight). Decant the supernatant (contains water, EG, and by‑products).
2. **Add fresh, dry EG** (from Section 3) to the nanoparticle pellet, shake or ultrasonicate to redisperse.
3. Repeat centrifugation and redispersion 2–3 times to reduce water content to negligible levels.
4. Finally, redisperse the washed nanoparticles in a small volume of dry EG to obtain a concentrated ink (5–20 wt% solids). Store in a sealed container.

**Verification**: The ink should be dark red‑brown, uniform, and stable for days.

---

## 5. Deposition of NaCl Insulator Layer

NaCl is deposited by controlled evaporation of a dilute aqueous solution. The thickness is controlled by the number of cycles.

### 5.1 Solution Preparation

- Prepare a 0.01–0.05 M NaCl solution in deionized water. (e.g., 0.3 g NaCl per 100 mL water for 0.05 M.)
- Optionally add a drop of non‑ionic surfactant (e.g., Triton X‑100) to improve wetting.

### 5.2 Deposition Cycle

1. **Clean substrate**: Rinse the substrate inside the dam with IPA and deionized water. Drain and dry on heated bed (50 °C).
2. **Flood dam** with NaCl solution, ensure full coverage.
3. **Let stand** 10–30 seconds, then open drain to remove solution.
4. **Dry** on heated bed at 60–80 °C until completely dry (5–10 minutes). The salt crystallizes as a thin film.
5. **Repeat** the cycle to build thickness. Each cycle deposits ~5–15 nm (depending on concentration). For a 100 nm target, use 10–20 cycles.

**Calibration**: On a test coupon, measure thickness after a set number of cycles using a profilometer or interference color on a reflective surface.

---

## 6. Deposition and Laser Sintering of Copper

### 6.1 Deposition of Copper Ink

1. **Ensure NaCl layer is dry** and at room temperature.
2. **Flood the dam** with the anhydrous copper nanoparticle ink. Cover the entire substrate.
3. **Let stand** 10–30 seconds, then drain. A thin, uniform film of ink remains on the surface.

### 6.2 Laser Sintering

The laser must sinter the copper without damaging the underlying NaCl.

1. **Set laser parameters** (calibrate on a dummy sample):
   - **Power**: 20–40% of maximum (e.g., 0.5–1 W for a 2 W diode)
   - **Scan speed**: 50–100 mm/s
   - **Spot size**: Focused or slightly defocused
   - **Single pass** – avoid overlapping dwell to prevent heat buildup
2. **Run G‑code** to scan the entire copper area (or only the desired patterns).
3. **Inspect**: The copper should appear metallic and continuous. Use a multimeter to verify conductivity.

**Note**: If the ink contains PVP or other organics, a brief pre‑bake at 100 °C on the heated bed can help remove residues before sintering.

---

## 7. Rinse and Dry Between Layers

After sintering, the substrate may have unsintered particles or residues. Rinse with dry EG to remove them without dissolving NaCl.

1. **Flood dam** with dry EG, let sit 10 seconds, drain.
2. **Repeat** if necessary.
3. **Dry** on heated bed at 60–80 °C.

Now the substrate is ready for the next NaCl layer.

---

## 8. Building Multiple Layers

Repeat Sections 5–7 for as many layers as needed. Each cycle adds one insulator layer and one conductor layer. The thickness of each can be independently controlled by the number of NaCl deposition cycles and the copper ink concentration.

**Thickness targets** (example):
- NaCl: 100 nm (10–20 cycles at 0.05 M)
- Copper: 100–200 nm after sintering (adjust ink concentration and number of flooding passes)

**Adhesion**: Ensure each NaCl layer adheres well to the previous copper. If needed, a brief plasma or UV‑ozone treatment (if available) can improve wetting.

---

## 9. Creating Vias (Optional)

If vias are needed through the stack, they can be laser‑ablated before depositing the next copper layer.

1. **Ablate via points** using the laser at slightly higher power (e.g., 50–60%, multiple passes) to remove the stack down to the underlying copper.
2. **Clean** with dry EG to remove debris.
3. **Fill vias** by flooding with copper ink (the ink will flow into the holes). Drain excess.
4. **Laser sinter** the vias (defocus slightly to cover the area).
5. **Inspect** conductivity between layers.

---

## 10. Troubleshooting

| Problem | Likely Cause | Solution |
|--------|--------------|---------|
| NaCl layer dissolves during copper deposition | Water in EG | Ensure EG is dried with molecular sieves; wash nanoparticles thoroughly. |
| Copper ink does not wet NaCl | Surface too hydrophobic | Add a small amount of surfactant (e.g., 0.1% Triton) to the ink; pre‑treat with mild plasma. |
| Poor copper conductivity after sintering | Incomplete sintering; organic residues | Increase laser power or number of passes; pre‑bake at 100 °C. |
| NaCl layer cracks or delaminates | Thick layer deposited too quickly | Use more cycles with lower concentration; dry slowly. |
| Laser damages NaCl | Too much heat | Reduce power, increase scan speed, use multiple passes. |

---

## 11. Safety Notes

- **Ethylene glycol** is toxic if ingested; handle with gloves, keep away from children and pets.
- **Copper nanoparticles** can be hazardous if inhaled; work in a well‑ventilated area, avoid creating dust.
- **Laser** – use appropriate eye protection, enclosure, or shield.
- **NaCl solutions** – non‑hazardous, but avoid spills on electronics.

---

## 12. Summary of Steps

1. **Prepare anhydrous EG** using 3A molecular sieves.
2. **Synthesize Cu nanoparticles** in EG (with some water), then wash and redisperse in anhydrous EG.
3. **Deposit NaCl insulator**: multiple cycles of dilute solution flooding, draining, drying.
4. **Deposit copper ink** (anhydrous), drain, laser sinter.
5. **Rinse with dry EG**, dry.
6. **Repeat** steps 3–5 for additional layers.
7. **Optionally create vias** by laser ablation, fill with ink, and sinter.

This process yields a robust multilayer structure using only wet chemistry and a laser, fully compatible with a fixed‑fixture, low‑tech setup.
```
