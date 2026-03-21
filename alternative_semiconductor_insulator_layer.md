Below is a replacement for the original **Phase 1: Bottom Layer FETs** steps **1.6 through 1.9**, implementing the controlled oxidation of a sintered copper bridge to form both the **Cu₂O semiconductor channel** and the **CuO gate insulator**. 
This revision eliminates the separate deposition of nanoparticle ink for the channel (step 1.6) and the flood polystyrene insulator (step 1.9), resulting in a more durable insulator layer.

---

## Revised Phase 1: Bottom Layer FETs (Steps 1.6–1.9)

### 1.6 Deposit Copper Bridge (Channel)

The source and drain wires are already isolated (step 1.5). The gap between them must be filled with solid copper of controlled thickness.

#### Option A: Laser Sintering of Nanoparticle Ink (Original Method)
- Prepare copper nanoparticle ink (recipe A2 or commercial).
- Flood the dam to cover the entire substrate; ensure the source‑drain gap is filled.
- Dry partially until the ink is tacky.
- **Laser sinter**: Run G‑code that scans only the channel regions (the 100 µm wide gaps) with parameters previously calibrated to yield fully dense copper.  
  *Target thickness*: 200–300 nm (the final Cu₂O layer will be slightly thicker due to volume expansion).

#### Option B: Electroless Copper Plating (Preferred for Thickness Control)
- Use the ascorbic acid electroless copper bath (Appendix B).
- Activate the gap by cleaning with dilute sulfuric acid (5%) and rinsing.
- Fill the dam with electroless solution, heat to 50 °C, and allow plating until the gap is completely bridged (monitor visually).  
  *Typical time*: 1–2 hours for a 200 nm copper layer.
- Drain, rinse with water, and dry.

**After this step**: A continuous copper bridge of known thickness (e.g., 200 nm) connects source and drain.

---

### 1.7 Stage 1 Oxidation: Copper → Cu₂O (Full Conversion)

Convert the entire copper bridge to cuprous oxide (Cu₂O) without forming cupric oxide (CuO).

| Parameter | Setting | Notes |
|-----------|--------|-------|
| **Temperature** | 180–190 °C (below 460 K) | Prevents CuO formation |
| **Oxygen pressure** | 1–10 mbar | Above oxidation threshold, avoids mixed‑phase region |
| **Time** | 30–60 min (calibrate) | Full conversion of 200 nm Cu layer |
| **Atmosphere** | Vacuum with controlled O₂ | Use your fixture’s vacuum capability |

- Ramp the heated bed to 180 °C under vacuum (<1 mbar).  
- Backfill with oxygen to 1–10 mbar.  
- Hold for the calibrated time.  
- Cool to room temperature under the same oxygen pressure (oxidation stops below ~150 °C).

**Verification**: The bridge should appear **reddish‑brown** (Cu₂O). No black spots (CuO) should be visible.

---

### 1.8 Laser Surface Preparation (Optional but Recommended)

Before growing the CuO insulator, use the laser to densify and reduce defects on the Cu₂O surface. This sharpens the subsequent Cu₂O/CuO interface.

- **Atmosphere**: Nitrogen or vacuum (<1 mbar O₂) to prevent further oxidation.
- **Laser power**: Low, sub‑ablative (calibrate on a dummy sample).
- **Scan speed**: 100–200 mm/s, single pass over channel areas.
- **Effect**: Surface recrystallization and defect reduction.

---

### 1.9 Stage 2 Oxidation: Cu₂O Surface → CuO (100 nm Insulator)

Grow a controlled thickness of cupric oxide (CuO) on top of the Cu₂O to serve as the gate insulator.

| Parameter | Setting | Notes |
|-----------|--------|-------|
| **Temperature** | 250–280 °C (500–550 K) | Above CuO formation threshold at elevated O₂ pressure |
| **Oxygen pressure** | 100–200 mbar | Stabilizes CuO and avoids mixed phases |
| **Time** | 90–120 min (calibrate) | Aims for ~100 nm CuO (growth rate ~1 nm/min at 350 °C; adjust for lower T) |
| **Atmosphere** | Vacuum with controlled O₂ | Backfill to desired pressure after evacuation |

- Ramp the heated bed to 250 °C under vacuum.  
- Backfill with oxygen to 100–200 mbar.  
- Hold for the calibrated time.  
- Cool slowly to room temperature under oxygen to maintain stoichiometry.

**Verification**: The top surface should be **black** (CuO). A multimeter probe on the surface vs. a source/drain wire should show high resistance (> MΩ), confirming insulation.

---

### 1.10 (Optional) Laser Sintering of CuO Layer

A final low‑power laser scan in air can further densify the CuO and reduce defects without damaging the underlying Cu₂O.

- **Atmosphere**: Air (or 200 mbar O₂).  
- **Laser power**: Low, below ablation threshold.  
- **Effect**: Improves crystallinity and reduces leakage.

---

## 🔁 Integration with the Rest of the Process

After step 1.9 (or 1.10), you have:

- **Channel**: Cu₂O (p‑type semiconductor) with a thickness slightly greater than the original copper bridge (volume expansion ~65%).
- **Gate insulator**: CuO, approximately 100 nm thick, grown directly on the channel.

You can now proceed with **gate electrode deposition** (original step 1.10) using any method that does not damage the CuO layer. The laser‑cut stencil + conductive ink method described earlier is well suited, as it avoids the vacuum complexity of LIFT.

If you choose to continue with the original Phase 2 (multi‑layer buildup), note that the source/drain wires are now covered with CuO. Vias will need to be laser‑drilled through the CuO and Cu₂O to expose the underlying copper before electroplating or top‑layer deposition.

This revised sequence replaces the original nanoparticle bridge deposition (1.6), laser bridge & oxidation (1.7), washing (1.8), and flood polystyrene (1.9) with a unified, vacuum‑assisted oxidation process that creates both the semiconductor and its gate insulator in two controlled steps.

