# Insulator Formation via Zinc Acetate Carboxylate Treatment (Updated)

This document replaces the separate gate insulator deposition (polystyrene, PVF, etc.) by converting the top surface of both Cu₂O and ZnO regions into a thin, insulating carboxylate coordination layer. **All required chemicals can be synthesized or obtained from common sources**, making the process fully DIY‑friendly.

---

## 1. Overview

| Aspect | Details |
|--------|--------|
| **Goal** | Create an ~100 nm insulating layer on both Cu₂O and ZnO simultaneously |
| **Mechanism** | Zinc acetate forms a carboxylate coordination layer on both oxides, passivating the surface |
| **Primary chemical** | Zinc acetate dihydrate – can be synthesized from zinc oxide and vinegar |
| **Optional additional insulation** | Polyvinyl formal (PVF) layer – can be synthesized from polyvinyl alcohol and formaldehyde |
| **Equipment** | Heated bed, glass beaker, pipette, fixture with dam/drain |
| **Temperature** | Room temperature for immersion; drying at 60–80 °C |

---

## 2. Synthesis of Zinc Acetate Dihydrate

Zinc acetate dihydrate (Zn(CH₃COO)₂·2H₂O) is the key active ingredient. It can be made in one afternoon using common hardware‑store items.

### Materials

| Item | Source | Notes |
|------|--------|-------|
| Zinc oxide (ZnO) | Art supply (zinc white pigment) or chemical supplier | Pure, fine powder |
| White vinegar | Grocery store | 5% acetic acid |
| Distilled or deionized water | Grocery store, pharmacy | – |
| Glass container | Any heat‑resistant glass | Beaker, jar, or measuring cup |
| Coffee filter or filter paper | – | For optional filtration |

### Procedure

1. **Measure** 100 mL of white vinegar into a glass container.
2. **Add** 10 g of zinc oxide powder slowly while stirring. A gentle warming occurs.
3. **Stir** occasionally for 30–60 minutes until the solution becomes clear. If some powder remains undissolved, add a few more milliliters of vinegar.
4. **Filter** the solution through a coffee filter to remove any unreacted particles (optional but gives purer product).
5. **Evaporate** by pouring the solution into a wide, shallow dish (e.g., a glass baking dish). Leave at room temperature for 1–3 days. White crystals of zinc acetate dihydrate will form.
6. **Collect** the crystals with a spatula. Spread them on a paper towel and let them air dry at room temperature. Do not heat above 100 °C or the water of hydration will be lost.

**Yield**: Approximately 20 g of crystals from 10 g ZnO.

**Storage**: Keep in a sealed container at room temperature; it is stable for months.

---

## 3. Preparation of Working Solutions

### 3.1 Zinc Acetate Solution (0.2 M)

Dissolve the synthesized crystals in a 4:1 mixture of ethanol (or isopropanol) and deionized water.

- **For 50 mL**:  
  - Weigh **2.2 g** of zinc acetate dihydrate.  
  - Dissolve in **40 mL** ethanol + **10 mL** deionized water.  
  - Stir until fully dissolved. The solution may be slightly hazy; it can be used as is or filtered.

### 3.2 Optional: Polyvinyl Formal (PVF) Solution for Additional Insulation

If a thicker or more robust insulator is needed, a PVF top coat can be applied. PVF is synthesized from polyvinyl alcohol (PVA) and formaldehyde (formalin) and is thermally stable up to ~300 °C.

**Synthesis of PVF** (adapted from CN104892829B):

| Component | Weight % |
|-----------|----------|
| PVA | 15–25 |
| Deionized water | 22.5–32.5 |
| Glacial acetic acid | 19.5–35.5 |
| Formalin (37% formaldehyde) | 15–25 |
| 30% sulfuric acid | 4–6 |

1. Dissolve PVA in water at 90–100 °C, then cool to <40 °C.
2. Add acetic acid and formalin, stir 1–2 h.
3. Add sulfuric acid, heat to 85 °C, and hold for 20 h.
4. Cool to 50 °C. The resulting solution can be used directly or diluted with ethanol for coating.

**For thin‑film application**, dilute the PVF solution with ethanol or acetone to 1–5 wt% solids.

---

## 4. Substrate Preparation

Before treatment, the substrate must have clean, exposed Cu₂O and ZnO surfaces.

1. **Rinse** the substrate inside the fixture with IPA, then deionized water. Drain and dry on the heated bed (50 °C).
2. **Inspect** under USB microscope to ensure no debris remains.
3. **Mask** any areas that should not be coated (e.g., source/drain pads) with Kapton tape if desired.

---

## 5. Treatment Procedure

### 5.1 Base Carboxylate Layer (Zinc Acetate)

1. **Fill the dam** with the 0.2 M zinc acetate solution until the substrate is fully immersed.
2. **Let stand** at room temperature for **10–30 minutes**. Do not agitate.
3. **Open the drain** to remove the solution.
4. **Rinse** with fresh ethanol or IPA to remove excess salts. Drain again.
5. **Dry** on the heated bed at **60–80 °C** for 5–10 minutes.

This single cycle deposits a thin carboxylate layer (estimated 10–30 nm). To reach ~100 nm, repeat the cycle **3–5 times**, drying between cycles.

### 5.2 Optional: Polyvinyl Formal Top Coat (For Extra Insulation)

After the desired number of zinc acetate cycles, an additional PVF layer can be applied:

1. Dilute the synthesized PVF solution to 1–2 wt% with ethanol.
2. Flood the dam with the diluted PVF solution.
3. Let sit for **5–10 minutes**.
4. Drain and dry at **80 °C** for 10 minutes.
5. **Optional crosslinking**: Heat at **150 °C for 30 minutes** to further stabilize the film.

This top coat adds ~30–50 nm of insulation and helps seal any pinholes in the carboxylate layer.

### 5.3 Post‑Treatment (Optional)

For improved densification, heat the entire substrate on the heated bed at **150 °C for 30 minutes** after the final drying step.

---

## 6. Integration into Device Flow

Insert this treatment **after the Cu₂O and ZnO channels are formed** and **before gate metal deposition**.

| Original Step | Replacement |
|---------------|------------|
| 1.9–1.10 (polystyrene + LIFT) | **Zinc acetate carboxylate treatment (3–5 cycles)** + optional PVF top coat |
| Gate metal deposition | Proceed with your chosen method (e.g., laser‑cut stencil + conductive ink) |

Because the treatment leaves a thin, insulating layer over the channel areas, the gate metal can be deposited directly on top.

---

## 7. Verification of Insulation

After treatment and drying, verify that the surface is electrically insulating:

1. **Use a multimeter** in resistance mode.
2. Place one probe on the treated channel area (on ZnO or Cu₂O) and the other on a source/drain pad or another channel area.
3. **Expected resistance**: > MΩ (ideally > 10 MΩ).

If resistance is low (< 100 kΩ), add more zinc acetate cycles or apply the PVF top coat.

---

## 8. Troubleshooting

| Problem | Likely Cause | Solution |
|--------|--------------|---------|
| No insulation after 1 cycle | Layer too thin | Apply more cycles (3–5) |
| Non‑uniform appearance | Uneven wetting or drying | Ensure dam is level; dry slowly at lower temperature |
| White residue after drying | Excess zinc acetate not rinsed | Rinse more thoroughly with ethanol |
| Poor adhesion of gate metal | Surface too smooth or contaminated | Gently clean with IPA before gate deposition; use a mild plasma or UV‑ozone if available |
| Insulation degrades after gate sintering | Thermal damage to carboxylate layer | Apply PVF top coat; increase number of zinc acetate cycles |

---

## 9. Safety and Disposal

- **Zinc acetate** is a mild irritant; avoid inhalation of dust. Use gloves and safety glasses.
- **Ethanol and IPA** are flammable; keep away from open flames.
- **Formaldehyde** (if synthesizing PVF) is toxic and carcinogenic – work in a well‑ventilated area or fume hood.
- **Acetic acid and sulfuric acid** (PVF synthesis) are corrosive; handle with care.
- **Disposal**: Neutralize acid waste with sodium bicarbonate. Aqueous zinc acetate waste can be diluted and flushed down the drain (if allowed locally). Formaldehyde waste should be collected separately and disposed of according to local regulations.

---

## 10. Summary

This process provides a complete DIY path to a thin, insulating gate dielectric:

1. **Synthesize zinc acetate dihydrate** from zinc oxide and vinegar.
2. **Prepare the working solution** in ethanol/water.
3. **Apply multiple cycles** of zinc acetate immersion to build a carboxylate layer on Cu₂O and ZnO.
4. **Optionally add a PVF top coat** for extra insulation and thermal stability.
5. **Deposit gate metal** directly on the insulated channel.

All steps use your existing fixture (dam, drain, heated bed) and chemicals that are either commercially available or easily synthesized at home. The resulting insulator withstands the brief thermal pulse of laser‑sintered copper gates, enabling reliable FET operation.
