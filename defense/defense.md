---
marp: true
theme: your-theme
paginate: true
---

## Algorithmic Design-for-Manufacturing and Programmability of Metamaterials

**Daniel Lee Revier**

Dissertation Defense
August 1st, 2025

Committee: 
Jeffrey Lipton (chair), Gilbert Berstein, Lucas Meza, Adrianna Schulz

---


---

## The Core Problem

There is a persistent gap between what we can design digitally and what we can realize physically.

This is especially true for **metamaterials**, whose properties come from complex architectures that are hard to design and build. 

![bg right:40% fit]()

---

## Thesis

Design tools should directly translate a user's high-level intent into physical form by managing complexity on two fronts:

1.  **Abstracting complex material behavior** into simple, programmable controls. 
2.  **Embedding the physics of the fabrication process** directly into the design environment. 

This treats physical realization as an integral design parameter, not an afterthought. 

---

## Roadmap: Three Contributions

1.  **A New Design Abstraction**
    A framework for programming metamaterial properties using reconfigurable Straight-Line Mechanisms (SLMs). 

2.  **Fabrication-Aware Mechanics**
    A method to design and 3D print entangled foams with targeted anisotropy and chirality. 

3.  **Fabrication-Aware Optics**
    A computational pipeline to create foam-based lithophanes by controlling porosity. 

---

## Background: Key Concepts

* **Metamaterials**: Properties from structure, not just substance. 
* **Extremal Materials**: A subclass that reaches the theoretical bounds of linear elasticity, defined by their zero-energy "soft" modes. 
* **Viscous Thread Printing (VTP)**: A 3D printing method that uses coiling instability to create open-cell foam structures from a single filament. 

---
# Title
## Title 2
### Title 3
_Italics_
**Bold**
~~Strike~~

![bg right](./figures/slm/fig1-1.png)

---
## Background: Metamaterials

---
## Background: Extremal Materials

---
## Background: Viscous Thread Printing (VTP)

---

## Part I: Reprogrammable Materials via Straight-Line Mechanisms
**(Chapter 3)**

---

### Ch. 3 Motivation: Designing for Extremality is Hard

Designing microstructures to achieve specific extremal properties is a complex, non-intuitive inverse problem.  Each new target response often requires a new, bespoke design effort. 

**My question:** Can we simplify this? Can we create a single, intuitive building block to program all 2D extremal behaviors?

---

### Key Idea: The Straight-Line Mechanism (SLM)

The SLM is a compliant mechanism with one, and only one, direction of easy motion (a zero mode). It is inherently a unimodal extremal material. 

I designed a rotationally symmetric, reprogrammable SLM. By rotating it in place, you reprogram the zero mode. 

![bg right:40% fit](figures/3.1_abcd.png)

---

### Technique: Composing Zero Modes with Symmetry

By embedding these SLMs into 2D lattices (square, hexagonal), we can coordinate their individual zero modes to produce a desired global extremal behavior. 

The overall lattice structure is preserved; only the internal SLMs rotate. 

![bg right:40% fit](figures/3.1_efg.png)

---

### Result 1: A Zoo of Materials from One Lattice

A single square lattice can produce a variety of orthotropic materials by simply rotating the SLMs.

![w:1000px](figures/3.1e.png)

---

### Result 2: Spanning the Isotropic Extremal Set

Using two types of hexagonal tiling, we can numerically realize all four isotropic extremal classes: nullmode, unimode, bimode, and trimode. 

![w:1000px](figures/3.1_fg.png)

---

### Result 3: Continuously Interpolating Property Space

Because the SLMs rotate continuously, the material properties vary smoothly. The same lattice can be dialed from negative to positive Poisson's ratio or from achiral to chiral. 

![w:1000px](figures/3.7.png)

---

### Punchline: Spanning the Extremal Gamut

The normalized eigenvalue space shows how these materials transition smoothly from bimodal to unimodal, tracing the theoretical boundary of extremal behavior. 

This framework can access the full range of possible 2D mechanical responses.

![bg right:40% fit](figures/3.8a.png)

---

### Demo: Spatially Programmable Composites

By varying the SLM orientation ($\theta$) field across a single lattice, we can create programmable composites for applications like soft robotics. 

![w:1000px](figures/3.9.png)

---

### Ch. 3 Conclusion

* SLMs provide a simple, geometric way to program zero modes. 
* This framework enables continuous, reversible tuning of extremal properties in a single structure. 
* **But...** these are abstract designs. How do we physically *manufacture* such complex structures?

---

## Part II: Fabrication-Directed Entanglement
**(Chapter 4)**

---

### Ch. 4 Motivation: From Abstract Design to Physical Foam

How can we physically realize complex topologies, especially those with fine features or requiring high-contrast materials?

**My idea:** Instead of fighting the stochastic nature of a fabrication process, let's leverage it. Can we use the controlled coiling of Viscous Thread Printing (VTP) to create foams with programmed entanglement? 

---

### Key Idea: Fabrication-Directed Entanglement (FDE)

FDE integrates computational design (Topology Optimization) with advanced manufacturing (VTP).

The optimizer creates a density map. The VTP process realizes this map by spatially varying coiling patterns (dense vs. sparse) from a single, continuous filament. 

![w:1000px](figures/4.1.png)

---

### Technique: Targeting Eigenstructures

Instead of optimizing for scalar properties (like Poisson's ratio), we optimize for a target **eigenstructure** (principal directions and stiffnesses) inspired by Ch. 3. 

This allows us to directly specify desired anisotropy or coupled behaviors.

![w:1000px](figures/4.4_modes.png)

---

### Result 1: Targeted Anisotropy & Bulk Response

FDE successfully produced foams with programmed anisotropy ($E_1/E_2 \approx 1.87$) , low Poisson's ratio ($\nu \approx 0.06$) , and high Poisson's ratio ($\nu \approx 0.56$).

![w:1000px](figures/4.4_abc_fabricated.png)

---

### Result 2: Programmed Chirality & Normal-Shear Coupling

By targeting a coupled vertical-shear strain, the optimizer *discovered* a chiral topology. 

This is the first demonstration of programmed chirality in a monolithic foam from a single filament. 

![bg right:40% fit](figures/4.4d_fabricated.png)

---

### Punchline: Making it Real

The fabricated chiral foam exhibits significant normal-shear coupling ($\eta_{212} \approx 0.72$), matching the design intent.  Vertical compression produces a clear, coupled shear deformation.

![w:1000px](figures/4.5.png)

---

### Ch. 4 Conclusion

* FDE successfully translates high-level directional stiffness goals into manufacturable, monolithic foams. 
* It unlocks complex behaviors like programmed chirality, previously inaccessible in these materials. 
* **But...** is this fabrication-aware philosophy general? Can it apply beyond mechanics?

---

## Part III: Computational Design of Foam Lithophanes
**(Chapter 5)**

---

### Ch. 5 Motivation: Generalizing the Approach to Optics

Can we create 3D printed lithophanes by varying **porosity** instead of thickness? 

**Advantages:**
* Greater light transmission. 
* Uniform thickness for structural integrity. 
* Image is hidden when not backlit. 

![bg right:40% fit](figures/litho_concept.png)

---

### Key Idea: Control Light via Porosity

We use VTP to create foams where light transmission is controlled by the local density of the filament coils. 

The challenge: the relationship between VTP print parameters ($V^*, H^*$) and perceived brightness is complex and non-linear. 

---

### Technique: A Calibrated Sim-to-Real Pipeline

We developed a pipeline that uses a fast, custom physics simulation of VTP and a photorealistic renderer to predict the brightness for a given set of print parameters. 

This creates a Look-Up Table (LUT) that maps a desired grayscale value to the VTP parameters needed to produce it. 

![w:1000px](figures/5.2.png)

---

### Result: High-Fidelity Foam Lithophanes

The system automatically translates digital images into manufacturable, uniform-thickness VTP toolpaths. 

We fabricated a range of examples from quantized images with up to four distinct gray levels.

![w:1000px](figures/5.1.png)

---

### Punchline: Higher Transmittance than Standard Lithophanes

Our VTP lithophanes transmit significantly more light than standard, thickness-varying lithophanes made from the same material.

* **VTP:** 12.9% (dark) to 44.8% (light) 
* **Standard:** 0.9% (dark) to 17.5% (light) 

They achieve comparable contrast with a much dimmer backlight. 

![w:1000px](figures/5.11.png)

---

### Ch. 5 Conclusion

* We demonstrated a complete, fabrication-aware pipeline for creating optical metamaterials. 
* The core philosophy is general: abstract complex physics (light transmission) into a simple control (grayscale value) and embed a process model (VTP sim) to achieve the goal. 

---

## Synthesis & Conclusion
**(Chapter 6)**

---

### Synthesis of Contributions

This work presents a coherent methodology for designing complex physical objects:

1.  **Chapter 3: Abstract the Goal.** We created an intuitive language (SLMs) to express complex mechanical intent. 
2.  **Chapter 4: Embed Fabrication Physics.** We used that language as input for a tool (FDE) that understands the nuances of VTP to create novel mechanical foams. 
3.  **Chapter 5: Generalize the Philosophy.** We applied the same pattern—abstracting physics and embedding a process model—to a completely different domain (optics). 

**Thesis Revisited:** By algorithmically integrating the means of production into the act of creation, we enable more expressive, accessible, and efficient design workflows. 

---

### Limitations

* **2D to 3D:** The SLM framework is 2D; extending to 3D is a significant next step. 
* **VTP Constraints:** Process resolution (~1.2mm) and moderate stiffness contrast (~30:1) limit performance and fidelity. 
* **Sim-to-Real Gap:** Current workflows rely on post-fabrication calibration; more predictive *a priori* models are needed. 

---

### Future Directions

* **New Physics & Processes:** Apply this framework to fluidics, thermal management, or electromagnetism using different manufacturing processes. 
* **Higher-Level Abstractions:** Move towards goal-oriented, natural language design inputs. (e.g., "design a compliant gripper"). 
* **Autonomous Discovery:** Couple these tools with ML/generative algorithms to autonomously discover novel structures with optimal properties. 

---

# Thank You

**Committee:**
* Jeffrey I. Lipton (Chair)
* Gilbert L. Bernstein
* Lucas R. Meza
* Adriana Schulz

**Funding:** NSF, Ford Motor Company, Murdock Charitable Trust 

**Questions?**

---
---

# Backup Slides

---

### Backup: Ch 3 - Analytical Model for SLM Compliance

We can derive an analytical model for the effective compliance matrix $S(\theta)$ of the SLM lattices. 

The model starts with the strain-DOF operator matrix $B(\theta)$ and assumes each SLM is a spring. 

$$S(\theta) = B(\theta)K^{-1}B(\theta)^T$$ 

The model fits both FEA data and experimental data well, capturing the characteristic behaviors of the materials. 

![w:1000px](figures/3.6.png)

---

### Backup: Ch 3 - Array Construction and Testing

* A $4\times18$ square lattice array was fabricated from UMA-90 on a Carbon 3D M1. 
* Modular design uses snap-fits and a rotational dovetail for reconfigurability. 
* Tested on an Instron UTM in tension and shear. 
* Optical trackers and DIC used to measure local strain and coupling ratios. 

![w:1000px](figures/3.4_and_3.5.png)

---

### Backup: Ch 4 - FDE Optimization Formulation

The optimization seeks to match the eigenstructure of the homogenized material matrix $\hat{M}$ to a target matrix $T^*$. 

-   $M = C$ (stiffness) for unimodes. 
-   $M = S$ (compliance) for bimodes. 
-   $T^* = V \Lambda V^T$ where $V$ defines target principal directions and $\Lambda$ defines relative stiffnesses. 

**Objective:**
$$min_{\rho} ||\hat{M} - T^*||^2_F$$ 

This approach is more fundamental than optimizing for scalar summaries like Poisson's ratio. 

---

### Backup: Ch 4 - Post-Fabrication Calibration

Initial simulations didn't perfectly match experiments due to VTP resolution limits causing feature thickening. 

A calibration was performed by optimizing the TO **projection dilation factor ($\chi$)** to minimize error between simulated and measured properties ($E_1, E_2, \nu_{12}, \nu_{21}$). 

The optimal value was $\chi=0.15$ (down from 0.5), which significantly improved agreement. All reported sims use this calibrated value. 

![w:900px](figures/4.6.png)

---

### Backup: Ch 4 - Expanded Property Space (Simulated)

Simulations show FDE-patterned foams (markers) occupy a much richer property space than simple blends of the base materials (line). 

* **b) Anisotropy:** Designs can be targeted to be on or off the $E_1=E_2$ diagonal.
* **c) Poisson's Ratio:** Achieves a wide range of $\nu_{21}$ values.
* **d) Chirality:** Explicitly creates materials with positive or negative normal-shear coupling $\eta_{212}$.

![w:900px](figures/4.7.png)

---

### Backup: Ch 5 - VTP Simulation Details

* Based on Discrete Elastic Rods (DER) with time-parallel transport. 
* **Freezing Mechanism:** To improve performance, rod segments are "frozen" (removed from physics updates) upon self-contact. This makes simulation 2x-5x faster than real-world printing. 
* **G-Code Input:** The simulator ingests raw G-Code to create a "digital twin" of the print process. 
* **Calibration:** Simulation and rendering parameters were tuned to match photos of physical calibration prints, using "Dark Pixel Percentage" (DPP) as the metric. 

![w:900px](figures/5.5.png)

---

### Backup: Ch 5 - Print Parameter Discovery

A bilevel optimization finds the best parameters:
1.  **Outer Loop:** Sweep raster spacing values ($\Delta s$) for each of the two layers. Found that $(\Delta s_1, \Delta s_2) = (1.5mm, 4.5mm)$ gave the best range of transmission. 
2.  **Inner Loop:** For the fixed $\Delta s$ pair, sweep VTP parameters ($V^*, H^*$) and render all 1,296 combinations to find the set that produces the most distinct grayscale values. 

This process populates the final Look-Up Table (LUT). 

![w:900px](figures/5.8.png)

---

### Backup: Ch 5 - Quantitative Validation (SSIM)

Structural Similarity Index Measure (SSIM) confirms the perceptual match between the expected DPP map and the measured DPP map from the fabricated lithophanes. 

SSIM values are all ~$0.7$, indicating good structural similarity. 

| Example               | DPP SSIM |
| :-------------------- | :------- |
| Mona Lisa             | 0.6916   |
| Sky and Water I       | 0.6951   |
| Albert Einstein       | 0.6743   |
| West Highland Terrier | 0.7487   |
| Cameraman             | 0.7213   |
| SCF Logo              | 0.6157   |