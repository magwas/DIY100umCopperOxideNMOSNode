# Replacement Process: Polyvinyl Formal (PVF) Gate Insulator

This document replaces the original **Phase 1.9–1.10** (flood polystyrene + LIFT gate) with a DIY‑synthesized **polyvinyl formal (PVF)** insulator that can withstand the subsequent laser sintering of copper gate electrodes. The process includes:

- Synthesis of PVF from polyvinyl alcohol (PVA) and formaldehyde
- Thin‑film deposition (spin‑coating or flood coating) onto the Cu₂O or ZnO channel
- Optional crosslinking for enhanced thermal stability
- Integration with gate metal deposition (e.g., laser‑cut stencil + conductive ink)

---

## 1. Materials

### 1.1 For PVF Synthesis

| Chemical | Purity / Form | Source |
|----------|---------------|--------|
| Polyvinyl alcohol (PVA) | 88–99% hydrolyzed, any molecular weight | Chemical supplier, craft store (used in slime) |
| Formaldehyde solution | 37% formalin (stabilized with methanol) | Hardware store, chemical supplier |
| Glacial acetic acid | ≥99% | Chemical supplier, vinegar (lower purity) |
| Sulfuric acid | 30% aqueous solution (dilute) | Chemical supplier, hardware store (battery acid) |
| Deionized water | – | Distilled or reverse osmosis |

*Safety*: Formaldehyde is toxic and carcinogenic; work in a well‑ventilated area or fume hood. Acetic acid and sulfuric acid are corrosive. Use gloves, goggles, and appropriate protective clothing.

### 1.2 For Film Deposition

| Item | Purpose |
|------|---------|
| Acetone or THF | Solvent for diluting the PVF solution |
| Spin coater (DIY) | For uniform thin films; can be made from a hard drive motor |
| Pipette or syringe | For applying solution |
| Heated bed | For drying and optional crosslinking |

---

## 2. Synthesis of Polyvinyl Formal (PVF)

This method is adapted from Chinese patent CN104892829B. It produces a PVF solution that can be used directly for coating or isolated as powder.

### 2.1 Reaction Mixture (by weight)

| Component | Mass (g) | Weight % |
|-----------|----------|----------|
| PVA | 20 | 15–25 |
| Deionized water | 27 | 22.5–32.5 |
| Glacial acetic acid | 25 | 19.5–35.5 |
| Formalin (37% formaldehyde) | 20 | 15–25 |
| 30% sulfuric acid | 5 | 4–6 |

**Total ~100 g**. Scale as needed; 50 g is sufficient for many substrates.

### 2.2 Procedure

1. **Dissolve PVA**  
   - Add deionized water to a glass beaker or reaction vessel.  
   - Add PVA powder.  
   - Heat to **90–100 °C** with stirring until completely dissolved (2–3 h).  
   - Cool the solution to **< 40 °C**.

2. **Add organic components**  
   - Stir in glacial acetic acid and formalin.  
   - Continue stirring for 1–2 h at room temperature.

3. **Catalyze the acetalization**  
   - Add the 30% sulfuric acid slowly while stirring.  
   - Heat the mixture to **85 °C** and maintain this temperature for **20 h** under gentle stirring. (A temperature‑controlled hot plate or heated bed with a stir bar works.)

4. **Cool and store**  
   - Allow the reaction mixture to cool to 50 °C.  
   - The resulting PVF solution can be used directly for coating. If isolation is desired, spray‑dry or precipitate into a non‑solvent (e.g., water), then wash and dry the powder.

**Notes**:  
- The reaction time can be shortened to 20–30 min at 85 °C for partial conversion, but the 20 h protocol ensures high formalization (>80%) and better thermal stability.  
- The final PVF solution is typically viscous and light yellow.

---

## 3. Thin‑Film Deposition

The synthesized PVF solution must be diluted to a low concentration (1–5 wt%) to achieve a film thickness of ~100 nm. Use acetone or THF as diluent.

### 3.1 Dilution

- Take 1 mL of the crude PVF solution and add 10–20 mL of acetone. Stir until homogeneous.  
- Filter through a 0.2 µm syringe filter if particles are visible (optional but improves uniformity).

### 3.2 Spin‑Coating (Preferred)

1. **Clean the substrate** (Cu₂O or ZnO channel area) with IPA and dry.  
2. Place the substrate on the spin coater chuck.  
3. Apply 0.5–1 mL of the diluted PVF solution onto the center of the channel area.  
4. Spin at **2000–4000 rpm** for 30–60 seconds.  
5. Dry on the heated bed at **80 °C** for 10 min to remove residual solvent.

*Thickness calibration*:  
- 1 wt% solution → ~30–50 nm (adjust concentration or spin speed to reach 100 nm).  
- Use a dummy copper slide to verify thickness by interference color or a profilometer.

### 3.3 Flood‑Coating (Alternative if no spin coater)

1. Mask off areas that should remain uncoated (source/drain pads) with Kapton tape.  
2. Pipette the diluted PVF solution into the dam, covering the channel.  
3. Drain excess after 10 s, leaving a thin liquid layer.  
4. Dry on the heated bed at 80 °C for 10–15 min.

---

## 4. Optional Crosslinking for Higher Thermal Stability

PVF can be crosslinked with acids or isocyanates to raise its softening point. A simple crosslinking treatment:

1. After the PVF film is dry, apply a few drops of a **10% p‑toluenesulfonic acid in ethanol** solution onto the film.  
2. Spread evenly with a glass rod and let sit for 1 min.  
3. Rinse with ethanol to remove excess acid.  
4. Heat the film to **150 °C for 30 min** on the heated bed.

Crosslinked PVF will withstand brief exposure to higher temperatures during laser sintering.

---

## 5. Integration into the FET Process

After the PVF insulator is deposited and dried (or crosslinked), the substrate is ready for gate metal deposition.

### 5.1 Gate Electrode

Use the **laser‑cut stencil + conductive ink** method described in the earlier replacement document:

1. Cut a stencil from Kapton tape with openings for the gate electrodes.  
2. Align and apply the stencil over the PVF‑coated channel.  
3. Spread copper or silver nanoparticle ink, then laser‑sinter.  
4. Remove stencil and rinse.

### 5.2 Verification

- **Insulation**: Measure resistance between the gate area and source/drain. It should be > MΩ.  
- **Continuity**: The gate metal should show low resistance.  
- **Thickness**: PVF film should be uniform, without pinholes.

---

## 6. Troubleshooting

| Problem | Likely Cause | Solution |
|--------|--------------|---------|
| PVF solution too viscous | High polymer concentration | Dilute further with acetone/THF. |
| Film thickness too high | Spin speed too low or solution too concentrated | Increase spin speed or reduce concentration. |
| Pinholes | Dust or bubbles | Filter solution; clean substrate; use slower acceleration. |
| Poor insulation after gate metal | PVF layer too thin or not covering channel | Increase concentration or apply second coat (dried between coats). |
| PVF degrades during laser sintering | Incomplete crosslinking or dwell time too long | Crosslink the PVF; increase scan speed and reduce power. |

---

## 7. Safety & Disposal

- Formaldehyde, acetic acid, and sulfuric acid are hazardous. Neutralize acid waste with sodium bicarbonate before disposal.  
- Formaldehyde waste should be collected separately and disposed of according to local regulations.  
- Work in a fume hood or well‑ventilated area when handling chemicals.  
- Wear nitrile gloves, safety glasses, and a lab coat.

---

## 8. Summary of Replaced Steps

| Original Step | Replacement Step |
|---------------|-----------------|
| 1.9 Flood polystyrene + polymerize | **Synthesize PVF, dilute, and deposit on channel** |
| 1.10 LIFT gate electrodes | **Deposit gate metal via laser‑cut stencil + conductive ink** (or continue with your preferred gate method) |

The PVF insulator provides better thermal stability than polystyrene and is fully DIY‑accessible, with synthesis from PVA and formaldehyde. It survives the brief thermal pulse of laser‑sintered copper gates, enabling reliable gate insulation.

---

*For any questions or troubleshooting, refer to the main project documentation.*
