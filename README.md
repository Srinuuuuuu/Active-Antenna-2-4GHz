# Design and Simulation of a High-Gain Active Antenna (2–4 GHz)

**Project ID3801 · Wideband Patch Antenna and Printed Monopole Antenna**

Srinivas Bangaru (122401007) and Aman Meena (122401004)
Mentor: Dr. Sukomal Dey · Department of Electrical Engineering, IIT Palakkad · August–November 2026

📄 **Full presentation:** [`docs/ID3801_Antenna_Development.pdf`](docs/ID3801_Antenna_Development.pdf)

---

## Overview

The project started as an **active (non-Foster) matching network** for a small antenna. Every component of a
negative-impedance converter (NIC) depends on the impedance of the antenna it matches, so a working antenna
model came first. The work then split into two parts, both simulated in **CST Studio Suite**:

| | **Part 1: Wideband patch antenna** | **Part 2: Printed monopole antenna** |
|---|---|---|
| Target band | 2–4 GHz | 0.5–1 GHz (revised from 0.3–1.3 GHz) |
| Board size | 65 × 65 mm | 100 × 50 mm (four-cut); 140 × 85 mm (folded) |
| Antenna alone | −10 dB over **2.3–4.2 GHz** (59 % fractional bandwidth) | Four-cut: 0.58–1.06 GHz; folded: lower edge 0.73 GHz |
| With ideal LC network | Worst case **−10.09 dB across 2–4 GHz: met** | Worst case −3.74 dB: not met |
| Efficiency (linear) | Radiation 78–96 %, total 66–93 % | Total 39 % at 0.3 GHz, 92 % at 0.85 GHz |
| Gain | Realised gain **5.05–6.1 dBi** | Max gain −14 to +1.3 (0.3–1.3 GHz) |
| Intended use | Tracking | Communication |
| Status | Simulation only | Simulation only |

<p align="center">
  <img src="images/patch_s11_matched.png" width="640" alt="Unmatched patch S11 compared with the ideal five-element LC network"><br>
  <em>Headline result: the patch antenna alone (blue) versus the patch with the ideal five-element LC network (orange), which keeps S11 below −10 dB from 2 to 4 GHz.</em>
</p>

---

## Design flow

```mermaid
flowchart TD
    A([Goal: high-gain active antenna, 2–4 GHz]) --> B[Literature: non-Foster / NIC active matching<br/>White 2012 · Shih &amp; Behdad 2018 · Shukoor 2024]
    B --> C{NIC values depend on<br/>antenna impedance}
    C -->|Need an antenna model first| P0
    C --> M0

    subgraph P[Part 1: Wideband patch]
        direction TB
        P0[SIW ME-dipole, Deng et al.<br/>Port problems, 88–110 GHz: dropped] --> P1[Replicate Zhang et al. patch<br/>resonance near 5.3 GHz ✔]
        P1 --> P2[Rescale to 2–4 GHz<br/>17-run sweep: about 2–3.5 GHz]
        P2 --> P3[Replace discrete port with<br/>SMA coax feed, Zref 48.5 Ω]
        P3 --> P4[Parameterise geometry +<br/>Trust Region optimiser]
        P4 --> P5[Final patch alone<br/>2.3–4.2 GHz, −1.9 dB at 2 GHz]
        P5 --> P6[Extract impedance from Touchstone<br/>5.63 − j8.91 Ω at 2 GHz]
        P6 --> P7[Ideal 5-element LC network<br/>minimax sizing]
        P7 --> P8([✅ −10.09 dB worst case over 2–4 GHz])
    end

    subgraph M[Part 2: Printed monopole]
        direction TB
        M0[Replicate Shukoor et al. VHF/UHF monopole<br/>lower edge about 0.40 GHz] --> M1[Rescale to 2–4 GHz<br/>band 1.4–4.7 GHz]
        M1 --> M2[Requirement change:<br/>100 × 50 mm, low band 0.3–1.3 GHz]
        M2 --> M3[Scaling, slots, tails<br/>lower edge stuck near 0.75 GHz]
        M3 --> M4[Four-cut radiator<br/>−14.7 dB at 0.78 GHz]
        M4 --> M5[Mentor review:<br/>150 × 100 mm, 0.5–1 GHz, 50 Ω]
        M5 --> M6[Rounded prototype → folded radiator<br/>12-run sweep, lower edge 0.73 GHz]
        M6 --> M7[Ideal LC matching on run 7]
        M7 --> M8([⚠️ −3.74 dB worst case: target not met])
    end
```

### Timeline

| Month | Part 1: Patch antenna | Part 2: Printed monopole |
|---|---|---|
| August | Non-Foster matching literature; SIW ME-dipole tried and dropped | Replicated Shukoor et al. VHF/UHF monopole; lower edge 0.40 GHz |
| September | Zhang et al. patch replicated (5.3 GHz) and rescaled to about 2–3.5 GHz | Rescaled to 2–4 GHz; −10 dB band 1.4–4.7 GHz |
| October | SMA coax feed; parameterised model; optimiser | 100 × 50 mm low-band target; four-cut radiator |
| November | Final patch 2.3–4.2 GHz; LC matching gives 2–4 GHz in simulation | Mentor review; 150 × 100 mm, 0.5–1 GHz; folded radiator; LC matching reaches −3.74 dB |

---

## Part 1: Wideband patch antenna

### 1.1 Starting point: active matching, then an antenna

The original plan was a non-Foster NIC: a floating cross-coupled BJT pair, current-mirror bias,
anti-series varactors, stability networks and a cascaded LNA. It stayed a theoretical design, because no
component value could be fixed without the real antenna impedance.

The first antenna tried was the **SIW magneto-electric dipole** of Deng et al. It was built by hand in the CST
Learning Edition and gave a far-field pattern at 99 GHz. It was dropped for three reasons: port errors (a
full-board port reflected almost everything, and a narrower one gave an evanescent mode), mesh-cell limits that
forced a half model, and an operating band of 88–110 GHz, far from 2–4 GHz.

<p align="center">
  <img src="images/siw_farfield_99ghz.png" width="420" alt="SIW ME-dipole far-field at 99 GHz">
  <img src="images/zhang_patch_replica.png" width="300" alt="Replicated Zhang et al. patch"><br>
  <em>Left: SIW ME-dipole far-field at 99 GHz. Right: the replicated Zhang et al. (IEEE TAP 2022) patch, which resonates near 5.3 GHz as the paper reports.</em>
</p>

### 1.2 Realistic feed

After the patch was rescaled (a 17-run sweep reached only about 2–3.5 GHz), the idealised discrete port was
replaced by an **SMA-style coaxial feed** carried through an intermediate conductor. This keeps the
connector out of the radiating region.

| Feed parameter | Value |
|---|---|
| Inner conductor (d_inner) | 1.27 mm |
| Outer conductor (d_outer) | 4.1 mm |
| Pin length (L_pin) | 5 mm |
| Feed height (ph) | 10 mm |
| Substrate thickness (hs) | 2.4 mm |
| Port reference impedance | 48.5 Ω |

<p align="center">
  <img src="images/patch_sma_feed.png" width="380" alt="SMA-style coax feed">
  <img src="images/patch_3d.png" width="300" alt="Final patch antenna 3D model">
</p>

### 1.3 Parameterisation and optimisation

Every dimension was made editable (see [`cst-macros/patch/patch_editable_final_v2.mcs`](cst-macros/patch/patch_editable_final_v2.mcs)).
Manual sweeps were followed by **Trust Region optimisation** of `l0`, `l3`, `patch_y0` and `w3`, with the
priority of pushing the upper −10 dB edge past 4 GHz.

<table>
<tr>
<td><img src="images/patch_geometry.png" width="320" alt="Final patch geometry with marked dimensions"></td>
<td>

| Parameter (mm) | Initial | Final |
|---|---|---|
| l0 (patch side) | 25 | **20.01** |
| l3 (coupling stub) | 6.3 | **2.59** |
| patch_y0 | 18 | **9.54** |
| w3 (feed strip width) | 1.2 | **3.79** |
| g2 (coupling gap) | 4 | **2** |
| h / hs | 15 / 2.4 | 15 / 2.4 |
| Board | 65 × 65 | 65 × 65 |

</td>
</tr>
</table>

### 1.4 Antenna-alone results

<p align="center">
  <img src="images/patch_s11_alone.png" width="560" alt="Final patch S11, antenna alone"><br>
  <em>−10 dB band 2.3–4.2 GHz (59 %), minima −24 dB at 2.6 GHz and −23 dB at 3.8 GHz, worst in-band −11.3 dB.
  At 2 GHz S11 is only −1.9 dB, so about 35 % of the power is accepted.</em>
</p>

| Frequency | Directivity | Radiation eff. | Total eff. |
|---|---|---|---|
| 2.5 GHz | 5.95 dBi | 93 % | 93 % |
| 3.0 GHz | 6.65 dBi | 94 % | 88 % |
| 3.4 GHz | 6.19 dBi | 94 % | 88 % |
| 4.0 GHz | 6.02 dBi | 93 % | 91 % |

<p align="center">
  <img src="images/patch_farfield_3ghz.png" width="420" alt="Far-field directivity at 3 GHz">
  <img src="images/patch_realised_gain.png" width="380" alt="Maximum realised gain 2.5–4 GHz"><br>
  <em>Far-field directivity at 3 GHz (peak 6.65 dBi), and maximum realised gain of about 5.05–6.1 dBi from 2.5 to 4 GHz.</em>
</p>

### 1.5 Passive LC matching

The impedance was extracted from the 50 Ω Touchstone export
([`touchstone/patch/final_patch_antenna_alone.s1p`](touchstone/patch/final_patch_antenna_alone.s1p)).
At 2 GHz it is **5.63 − j8.91 Ω**. From 2.5 GHz upward it stays near 28–42 Ω with a small reactance, so a passive
network was tried before going back to active matching.

<p align="center">
  <img src="images/patch_impedance.png" width="460" alt="Patch input impedance 2–4 GHz">
</p>

The network uses ideal L and C only. A resistor was ruled out because it could fake an S11 improvement by
absorbing power that should be radiated. The five values come from a **minimax search** for the lowest
worst-case S11 over 2–4 GHz, and the CST Design Studio schematic reproduced the prediction.

<table>
<tr>
<td><img src="images/patch_matching_schematic.png" width="460" alt="CST Design Studio matching schematic"></td>
<td>

| Element | Position | Value |
|---|---|---|
| L1 | Series | 3.364 nH |
| C1 | Series | 0.891 pF |
| L2 | Shunt | 1.632 nH |
| C2 | Series | 4.552 pF |
| C3 | Shunt | 2.197 pF |

</td>
</tr>
</table>

| Quantity | Antenna alone | With LC network |
|---|---|---|
| −10 dB band | 2.3–4.2 GHz | **≈ 2–4 GHz** |
| S11 at 2 GHz | −1.9 dB | −10.1 dB |
| Power accepted at 2 GHz | 35 % | 90 % |
| Fractional bandwidth | 59 % | 67 % |
| Worst case across 2–4 GHz | n/a | −10.09 dB (only 0.09 dB of margin) |

**Limits:** the results are from simulation only, with no prototype measured. The components are ideal (no
ESR, finite Q, self-resonance or layout parasitics). The far-field results do not include the matching network.
Building the network physically into the 3D model ran into port and meshing errors and reached only about
2.31–2.44 GHz.

---

## Part 2: Printed monopole antenna

### 2.1 Replication and rescaling

The CST replica of the Shukoor et al. printed monopole (active-system band 60 MHz–1.31 GHz) gave
Zref ≈ 50.22 Ω, S11 minima near 0.45 and 0.87 GHz, and a lower edge of about 0.40 GHz (the reference reaches
0.286 GHz). Scaling it down and sweeping 17 combinations moved the band to **1.4–4.7 GHz**, with −14 dB at
1.8 GHz and −17.6 dB at 3.8 GHz.

<p align="center"><img src="images/monopole_rescaled_3d.png" width="360" alt="Rescaled monopole 3D view"></p>

### 2.2 Compact 100 × 50 mm low-band target

The requirements then changed to a 100 × 50 mm footprint covering about 0.3–1.3 GHz. At 0.3 GHz that board
is only 0.10 λ. Scaling, edge slots, stretched tails and interleaved slots could not move the lower edge below
about 0.75 GHz. A controlled **four-cut radiator** (two cuts per side, to lengthen the current path) did best.

<p align="center">
  <img src="images/monopole_four_cut.png" width="320" alt="Four-cut monopole top view">
  <img src="images/monopole_four_cut_s11.png" width="480" alt="Four-cut monopole S11"><br>
  <em>Four-cut design: minimum −14.7 dB near 0.78 GHz, −10 dB from 0.58 to 1.06 GHz (65 Ω reference).</em>
</p>

### 2.3 Mentor review → folded radiator

The mentor review asked for S11 below −15 dB from 200 MHz at a 50 Ω reference, linear efficiency, realised
gain, and patterns at 7 or more frequencies. The footprint was relaxed to 150 × 100 mm and the target became
**0.5–1 GHz**. A rounded radiator with a **folded branch** (140 × 85 mm board, 0.8 mm substrate, εr = 3,
tan δ = 0.002) was swept over 12 runs of `fold_tip_x` and `fold_drop_y`.

<p align="center">
  <img src="images/monopole_folded.png" width="320" alt="Folded monopole radiator">
  <img src="images/monopole_folded_sweep.png" width="480" alt="Folded monopole S11 sweep, 12 runs"><br>
  <em>Most runs keep a lower −10 dB edge near 0.73 GHz and a strong match around 0.85–1 GHz. The fold parameters mainly shift the upper response.</em>
</p>

### 2.4 LC matching of folded run 7

The same ideal-LC approach used for the patch was applied to the exported S-parameters of run 7
(`fold_tip_x` 20 mm, `fold_drop_y` 45 mm):

| Element | Connection | Value |
|---|---|---|
| C1 | Series | 6.663 pF |
| L1 | Shunt | 11.400 nH |
| C2 | Series | 3.289 pF |
| L2 | Shunt | 10.374 nH |
| L3 | Series | 6.539 nH |

<p align="center">
  <img src="images/monopole_lc_matching.png" width="520" alt="LC matching of folded run 7"><br>
  <em>The best worst-case S11 over 0.5–1 GHz was −3.74 dB, so the −10 dB target was not met. This is a numerical result for this geometry, not a fundamental matching limit.</em>
</p>

---

## Repository contents

```
.
├── docs/
│   └── ID3801_Antenna_Development.pdf   Final presentation (45 slides)
├── cst-macros/                          CST Studio Suite VBA macros (.mcs / .mcr / .bas)
│   ├── patch/                           Patch baseline, height sweep, editable final model, LC matching
│   ├── monopole/                        100×50 low-band, four-cut, rounded/folded 140×85 variants
│   └── siw-and-reference/               SIW ME-dipole, Shukoor et al. monopole, CPW elliptical studies
├── touchstone/                          Exported S-parameters (.s1p, 50 Ω unless noted)
│   ├── patch/final_patch_antenna_alone.s1p
│   └── monopole/                        four_cut_monopole_100x50.s1p, folded_monopole_run01–12.s1p
├── spice/                               Gummel-Poon BJT models (BFP650, BFU730F) for CST NIC studies
└── images/                              Figures used in this README
```

### Using the macros

1. Open **CST Studio Suite** and create a new, empty **High Frequency, Time Domain** project (units mm / GHz / ns).
2. Go to **Home → Macros → Edit/Run VBA macro**, open a `.mcs` / `.bas` file and run it. `.mcr` files are control macros that drive a sweep or optimisation.
3. The macros record every step through `AddToHistory`, so the **Parameter List, Parameter Sweep and Optimizer** all work on the generated model.

The final patch model is built by [`cst-macros/patch/patch_editable_final_v2.mcs`](cst-macros/patch/patch_editable_final_v2.mcs).
Note that its start values are from an earlier optimiser run; the final values are in the table in §1.3.

### Using the Touchstone data

Any RF tool can read the `.s1p` files. For example, with [scikit-rf](https://scikit-rf.readthedocs.io):

```python
import skrf as rf
ant = rf.Network("touchstone/patch/final_patch_antenna_alone.s1p")
ant.plot_s_db()            # S11 in dB
print(ant["2ghz"].z)        # input impedance at 2 GHz
```

---

## References

- Shukoor et al., *Design of Miniaturized Active Matching Network Integrated Ultrabroadband VHF/UHF Monopole Antenna for Direction Finding Array Applications*, IEEE AWPL, 2024.
- Zhang et al., *A Simple Dual-Polarized Patch Antenna Array for Wi-Fi 6/6E Application*, IEEE TAP, 2022.
- Deng et al., *Design of SIW-Based W-Band Magnetoelectric Dipole Antenna for Active Phased Antenna Array*.
- White et al., *A Non-Foster VHF Monopole Antenna*, IEEE AWPL, 2012.
- Shih and Behdad, *Wideband Non-Foster Impedance Matching of Electrically Small Transmitting Antennas*, IEEE TAP, 2018.

> **Note:** all results are from simulation. No hardware prototype was built or measured in this phase of the project.
