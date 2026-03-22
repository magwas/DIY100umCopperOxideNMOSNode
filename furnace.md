# DIY Tube Furnace for High‑Temperature Processing (Up to 1200 °C)

This guide describes how to build a tube furnace using a quartz tube, Kanthal resistance wire, refractory cement, and ceramic fibre insulation. The furnace can reach 1200–1300 °C and is suitable for activating molecular sieves, calcining materials, and other high‑temperature steps needed in semiconductor fabrication. All materials are available from hardware stores, pottery suppliers, or online.

---

## 1. Overview

| Property | Value |
|----------|-------|
| **Max temperature** | 1200 °C (continuous) |
| **Heating zone length** | 200–300 mm (depends on wire winding) |
| **Tube material** | Quartz (fused silica) |
| **Heating element** | Kanthal A‑1 or D wire (FeCrAl), 1.0 mm diameter |
| **Insulation** | Refractory cement + ceramic fibre blanket |
| **Control** | PID controller with ramp/soak capability, solid‑state relay (SSR) |
| **Power** | 230 VAC or 120 VAC, 800–1500 W |

---

## 2. Materials and Equipment

### 2.1 Core Components

| Item | Specifications | Source / Notes |
|------|----------------|----------------|
| Quartz tube | OD 30–50 mm, wall ≥2 mm, length 300–500 mm | Scientific glass supplier, online |
| Kanthal A‑1 or D wire | 1.0 mm diameter, total resistance ~60 Ω (for 230 V) or ~15 Ω (for 120 V) | Heating wire supplier, eBay, Amazon |
| Refractory cement | High‑alumina, rated >1200 °C | Hardware store, pottery supply |
| Ceramic fibre blanket | 1400 °C rating, 25 mm thick, 1–2 m² | Online, kiln supply |
| PID controller | Ramp/soak type (e.g., CJD‑9000P, Mypin TA4‑RNR) | Automation, eBay, Amazon |
| Solid‑state relay (SSR) | 25–40 A, 240 VAC, DC control | Match PID output (e.g., 3–32 VDC) |
| Thermocouple | Type K, 0.5 mm wire, ceramic insulator | PID supplier, industrial supply |
| Sheet metal tube | 120–150 mm diameter, length 500 mm | HVAC duct, custom‑rolled steel |
| Electrical box | Metal or plastic, with DIN rail | Hardware store |

### 2.2 Optional / Alternative

| Item | Purpose |
|------|---------|
| Calcium aluminate cement | For aerated castable insulation |
| Aluminium powder (75 µm) | Foaming agent for lightweight refractory |
| Sodium silicate | Binder for refractory cement |
| High‑temperature leads | Nickel or copper with fibre‑glass insulation |

---

## 3. Step‑by‑Step Construction

### 3.1 Prepare the Quartz Tube
- Clean the tube with isopropanol to remove grease.
- Apply a thin layer of refractory cement (mixed to a paste) to the outer surface where the heating wire will be wound. This creates a key for the wire and prevents direct contact with the quartz. Let it dry at room temperature for 24 h.

### 3.2 Wind the Heating Element

1. **Calculate wire length** (example for 230 V, 1000 W):  
   \(R = V^2 / P = 230^2 / 1000 = 52.9\ \Omega\).  
   Kanthal 1.0 mm wire has resistance ≈1.72 Ω/m → needed length ≈30.8 m.  
   For 120 V, aim for ~1000 W → R ≈14.4 Ω → length ≈8.4 m.  
   *Adjust based on your target power and wire gauge.*

2. **Wind the wire** evenly around the cemented tube, leaving 20 cm tails at each end for connections. Keep spacing constant (3–5 mm between turns). Use a lathe or slowly rotate the tube by hand while guiding the wire.  
   *Tip: Wind the wire slightly tighter than the tube, then slip it over.*

### 3.3 Embed the Wire in Refractory Cement

1. Mix refractory cement with water to a creamy consistency. For added strength, a small amount of sodium silicate can be blended in (optional).
2. Apply the cement over the wound wire, forcing it into the gaps. Ensure the wire is completely covered and electrically isolated.
3. Smooth the surface with a spatula. Allow to dry at room temperature for 24 h, then bake at 100 °C for 2 h (e.g., in a kitchen oven or by running the furnace at low power).

### 3.4 Add Insulation Layers

1. Wrap the tube with ceramic fibre blanket. Use multiple layers to achieve 50–80 mm total thickness. Compress the blanket lightly to fit inside the outer shell.
2. Secure the blanket with high‑temperature wire or Kanthal strapping.
3. Slide the assembly into the sheet metal outer tube (or place inside a custom‑built box). Ensure the wire tails and thermocouple have exit holes.

### 3.5 Install the Thermocouple

1. Drill a small hole through the insulation and the refractory cement layer near the centre of the heating zone.
2. Insert the thermocouple tip until it touches the quartz tube. Seal the hole with refractory cement to prevent heat loss.
3. Extend the thermocouple leads to the PID controller using thermocouple extension wire (type K).

### 3.6 Wiring and Control

1. Connect the heating wire tails to high‑temperature leads (nickel or copper with glass‑fibre insulation) using crimp lugs. These leads go to the SSR output terminals.
2. Wire the mains power (L, N) through a fused switch to the SSR input. Connect the SSR output to the heating element.
3. Connect the SSR control terminals to the PID controller’s control output (typically DC 3–32 V). Use a separate small power supply if required (some PIDs provide the DC voltage directly).
4. Wire the thermocouple to the PID’s thermocouple input, respecting polarity (red = negative, yellow = positive for type K).
5. Place all electrical components in a separate enclosure for safety.

**Example schematic** (230 VAC):

```
Mains L --- Fuse --- SSR input (AC) --- Heating element --- Mains N
                      SSR control (DC) --- PID output
Thermocouple --- PID input
```

---

## 4. PID Controller Programming (Ramp/Soak)

Quartz tubes are sensitive to thermal shock. **Never exceed 15 °C/min** heating or cooling. Program the controller with a slow ramp and soak.

Typical program (CJD‑9000P syntax):

| Step | Setpoint (°C) | Time (min) | Action |
|------|---------------|------------|--------|
| 1 | 25 | 80 | Ramp to 1000 °C (≈12 °C/min) |
| 2 | 1000 | 120 | Soak for 2 h |
| 3 | 1000 | 80 | Ramp down to 25 °C |
| 4 | 25 | 10 | End |

For PID tuning, start with \(K_p\) moderate (e.g., 10), \(K_i\) small (e.g., 0.1), \(K_d\) = 0, then adjust based on overshoot and stability.

---

## 5. Curing (Bake‑out) of the Refractory

Refractory cement contains chemically bound water that must be removed slowly to prevent cracking or steam explosion.

1. **Initial drying:** Run the furnace at 100 °C for 2–4 hours with the tube ends open.
2. **Intermediate cure:** Ramp to 500 °C at 2 °C/min, hold for 2 h.
3. **Final cure:** Ramp to 1000 °C at 5 °C/min, hold for 2 h.  
   The cement will turn grey/white when fully cured.

After curing, the furnace is ready for high‑temperature use.

---

## 6. Aerated Refractory Concrete Alternative (Lightweight Insulation)

If commercial refractory cement is expensive, an aerated calcium aluminate concrete can be cast directly around the heating element.

**Recipe** (by volume):
- 1 part calcium aluminate cement
- 1 part chamotte or silica sand
- 0.05–0.1 part aluminium powder (75 µm, spherical)
- 0.05 part calcium hydroxide
- A drop of dishwashing detergent
- Water to achieve a runny consistency

Mix quickly and pour into a mould around the quartz tube. The mixture will foam and expand within minutes. Dry and cure with a very slow ramp (1 °C/min) to avoid collapse.

---

## 7. Safety Notes

- **Electrical:** Use proper fusing, grounding, and an RCD. Inspect wiring regularly for heat damage.
- **Thermal:** The outer shell can exceed 100 °C even with good insulation. Place furnace on a fire‑resistant surface and keep away from combustibles.
- **Quartz:** Never exceed 15 °C/min heating or cooling; sudden temperature changes can shatter the tube.
- **Refractory fibres:** Wear gloves and a dust mask when handling ceramic fibre blankets; they can irritate skin and lungs.
- **Ventilation:** First firings may release fumes from cement binders; operate in a well‑ventilated area.

---

## 8. Summary

A DIY tube furnace capable of 1200 °C can be built using a quartz tube, Kanthal wire, refractory cement, ceramic fibre insulation, and a PID controller. The construction is well‑documented in hobbyist and academic literature, and all materials are accessible. With careful winding, embedding, and insulation, the furnace will serve reliably for high‑temperature processes such as molecular sieve activation, calcination, and thermal treatments in semiconductor fabrication.

**Key parameters to remember:**
- Heating wire resistance matched to mains voltage
- Even winding and complete cement encapsulation
- Thick insulation with ceramic fibre blanket
- Slow ramp/soak programming for quartz safety
- Proper curing of refractory before first use

Once built, the furnace will be a versatile tool for your DIY semiconductor project.
