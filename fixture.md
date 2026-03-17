# Integrated Processing Bath Design for pMOS IC Fabrication

## Design Overview

This document describes a multi-purpose processing bath that serves as both a chemical containment vessel and a vacuum chamber for Laser-Induced Forward Transfer (LIFT). The design keeps the substrate fixed on the printer bed throughout all fabrication steps, with all laser operations pre-programmed in G-code.

---

## 1. Design Architecture

### 1.1 Outer Box
- Main structure that mounts directly to the printer bed
- Material: 3D printed ABS (or similar temperature-resistant plastic)
- Post-print treatment: Full epoxy coating on all interior and exterior surfaces for chemical resistance
- Mounting features:
  - Screw holes with heat-set metal inserts for secure fastening
  - Flat surfaces for bed clamps
- Top surface: Machined flat with groove for silicone O-ring
- Vacuum port: Located on box wall, positioned above maximum liquid level to prevent chemical contact
- Bottom: Sloped to a drain pit for liquid collection

### 1.2 Inner Block
- Raised platform within the box containing all processing areas
- Epoxy-coated after assembly
- Contains nested features from innermost to outermost:

| Layer | Feature | Description |
|-------|---------|-------------|
| Innermost | Substrate bed | Recessed area sized to hold glass substrate with minimal wall clearance (0.5-1mm gap). Optional silicone seal ring. |
| Next | Metal ridge | Precision-thickness metal insert (e.g., stainless steel shim stock) for setting LIFT donor-target gap. Thickness 100-500µm as needed. |
| Next | Perimeter dam | Wall surrounding processing area, height 10mm, to contain liquid during wet processing. |
| Next | Drain hole | Opening through block down to overflow area. Accepts silicone tube inserted from above for active liquid removal. |
| Outermost | Clearance to box walls | Sufficient space for liquid overflow and access. |

### 1.3 Drain System
- Separate from vacuum system
- Silicone tube inserted from above into drain pit when needed
- Used to actively pump out chemicals from dam area
- No permanent seal required; tube removed when not in use
- Enables controlled flooding and draining of processing area

### 1.4 Vacuum System
- Vacuum glass: 4mm thick flat glass plate
- Seals on O-ring in box top surface (not on inner block)
- Vacuum port: On box wall, elevated above any possible liquid level
- Used only for LIFT steps (gate electrode and top copper deposition)
- Inner block remains inside vacuum volume during operation

---

## 2. Material Strategy

| Component | Material | Treatment |
|-----------|----------|-----------|
| Box and block | ABS print | Full epoxy coating |
| O-ring groove | Machined ABS | Smooth finish for sealing |
| Metal ridge | Stainless steel shim | Precision thickness, epoxy-coated edges |
| Substrate bed | Epoxy-coated ABS | Minimal clearance to glass |
| Screw connections | Heat-set brass inserts | Installed in printed parts |
| Drain tube | Silicone | Flexible, chemical resistant |
| Vacuum seal | Silicone O-ring | Standard size in machined groove |

---

## 3. Dimensional Specifications

| Feature | Dimension | Notes |
|---------|-----------|-------|
| Dam height | 10 mm | Contains liquid during wet processing |
| Vacuum glass thickness | 4 mm | Flat, clear glass |
| Glass-to-dam clearance | 5 mm | Vertical clearance for laser focus |
| Metal ridge thickness | 100-500 µm | Precision shim, user-selectable |
| Substrate bed gap | 0.5-1 mm | Minimal clearance to reduce chemical trapping |
| Box wall thickness | ≥5 mm | With reinforcing ribs for vacuum rigidity |
| O-ring groove | Standard dimensions | Matches selected O-ring cross-section |

**Laser Focus Calculation:**
- Vacuum glass: 4mm
- Clearance: 5mm
- Dam height: 10mm
- Total focus distance required: 19mm
- Well within 50mm focal length of typical laser modules

**Printer Z Clearance:**
- Box height + vacuum glass thickness
- Easily within 3D printer Z-axis range

---

## 4. Optional Features

### 4.1 Wire Routing Holes
- Small holes through block to near substrate edge
- Enable fixed electrical contacts for repeatable probing
- Sealed with epoxy after wire installation

### 4.2 Fixed Pin Fixture
- Small separate fixture mounted near substrate
- Holds pins aligned to pad positions
- Pins can be laser-welded to pads using printer
- Design left to user preference

### 4.3 Embedded Heating Element
- Cartridge heater or resistive film embedded under substrate position
- Provides faster, more uniform heating than bed diffusion alone
- Requires careful sealing and thermal design

### 4.4 Reinforcing Ribs
- Added to box walls during print design
- Prevent deflection under vacuum pressure
- Recommended for larger box sizes

### 4.5 Metal Threaded Inserts
- Heat-set brass inserts for all screw connections
- Provide durable, repeatable mounting

---

## 5. Process Integration Summary

| Phase | Steps | Configuration Required |
|-------|-------|------------------------|
| 1.1-1.3 | Copper salt coating, dry, wash | Dam only; drain tube for washing; vacuum port capped |
| 1.4 | Electroplating | Dam with solution; wires from above; drain tube ready |
| 1.5 | Laser ablation | Dry; vacuum glass removed |
| 1.6-1.8 | Nanoparticle processing | Same as 1.1-1.3 |
| 1.9 | Polystyrene flood | Dam with styrene; heated bed 60-70°C; drain tube after |
| 1.10 | LIFT gate | Vacuum glass installed; vacuum port connected; donor on ridge |
| 2.1 | Thick polystyrene | Same as 1.9 |
| 2.2 | Laser vias | Dry; vacuum glass removed |
| 2.3 | Via filling | Dam with electroless solution; heated bed 45-50°C; drain tube after |
| 2.4 | Top copper LIFT | Same as 1.10 |

---

## 6. Design Verification Checklist

- [ ] Box and block printed in ABS or equivalent
- [ ] Full epoxy coating applied and cured
- [ ] O-ring groove machined to correct depth and width
- [ ] Metal ridge installed at precise height
- [ ] Heat-set inserts installed in all screw locations
- [ ] Vacuum port located above maximum liquid level
- [ ] Drain pit accessible for tube insertion
- [ ] Substrate bed clearance verified with test glass
- [ ] Box rigidity tested under vacuum (dummy run)
- [ ] All G-code coordinates verified with reference origin

---

## 7. Summary

This integrated bath design provides:

- Single fixture for all processing steps
- Substrate remains fixed for perfect alignment
- Separate vacuum and drain systems prevent cross-contamination
- Epoxy coating ensures chemical resistance
- Metal ridge enables precision LIFT gap
- Z-height well within laser module focus range
- Optional features for enhanced functionality

The design is self-consistent, addresses all previously identified issues, and provides a practical platform for multi-layer pMOS IC fabrication using a 3D printer with laser head and heated bed.

---

## Appendix: Bill of Materials (Minimum)

| Item | Quantity | Notes |
|------|----------|-------|
| ABS filament | 1 spool | For box and block printing |
| Epoxy coating | 1 kit | Chemical-resistant formulation |
| Silicone O-ring | 1 | Size to match box top groove |
| Vacuum glass plate | 1 | 4mm thick, clear |
| Stainless steel shim stock | 1 | 100-500µm as needed |
| Heat-set brass inserts | 4-8 | For screw holes |
| Silicone tubing | 1m | For drain and vacuum connections |
| Vacuum pump | 1 | Used refrigeration pump or venturi |
| Vacuum port fitting | 1 | Barbed fitting for tubing |
| Tapered silicone plugs | 2-3 | For optional sealing |
| Screws | As needed | For mounting to bed |
