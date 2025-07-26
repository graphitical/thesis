---
marp: true
theme: defense
paginate: true
math: katex
footer: |
    **Algorithmic Design-for-Manufacturing and Programmability of Metamaterials**
    **August 1, 2025**
---
<!-- _class: title -->
# Algorithmic Design-for-Manufacturing and Programmability of Metamaterials

## Daniel Revier

> ### August 1st, 20225
> Committee: 
> Jeffrey Lipton (chair), Gilbert Berstein, Lucas Meza, Adrianna Schulz

---
<!-- header: |
        <span class="current">**Intro**</span>
        **SLM**
        **FDE**
        **Litho**
        **Conclusion**
        -->

# The Core Problem

There is a persistent gap between what we can design digitally and what we can realize physically.

This is especially true for **metamaterials**, whose properties come from complex architectures that are hard to design and build. 

---
# Thesis

> Algorithmically integrating fabrication constraints and material behavior into the design process accelerates exploration of the design space, enabling rapid reasoning about physical performance and manufacturability-even for designers without deep subject-matter expertise. 

---
# Thesis (in plain terms)

Design tools should _directly_ guide a user's intention into physical form by handling two kinds of difficult tasks:
1.  **Predicting the physics of the fabrication process** directly into the design tool. 
2.  **Simplifying complex behaviors** into simple, programmable controls. 

<br>

This treats physical realization as an integral design parameter, not something to be dealt with later.

---

1. **Background**
1. **Reprogrammable 2D Extremal Metamaterials**
2. **Fabrication-Directed Entanglement (FDE) for Designing Chiral and Anisotropic Metamaterial Foams**
3. **Computational Design of 3D Printed Foam Lithophane Structures**
5. **Conclusion**

`Make this visual and put in the corner`

---

# Core Background Concepts

* **Metamaterials**
* **Homogenization Theory**
* **Linear Elasticity**
* **Extremal Metamaterials**
* **Viscous Thread Printing (VTP)**
* **Viscous Thread Simulation**

---
<!-- _class: image-with-title -->
# Metamaterials

![](./figures/misc/metamaterials.png)

---
<!-- _class: three-cols -->
# Difficulties in Metamaterial Design

<div class="left">

#### Large Design Spaces
![alt text](image-4.png)

</div>

<div class="center">

#### Many Construction Methods
![alt text](image-5.png)

</div>

<div class="right">

#### Complicated Behaviors
![alt text](image-6.png)

</div>

---
<!-- _class: three-cols -->
# Homogenization Theory

<div class="left">

$$
\Large
\begin{aligned}
C_{ij}^H &= \frac{1}{|V|} \int_V \sigma_i(\mathbf{x}){:}\varepsilon_j(\mathbf{x})~dV \\
\end{aligned}
$$

</div>

<div class="center">

</div>

<div class="right">

`Picture here`

</div>

<!-- notes:
- Hom. theory a foundation for metamaterials
-->

---
<!-- _class: two-cols -->

# Elasticity

<div class="left">

$$
\Huge
\begin{bmatrix}
\sigma_{xx} \\
\sigma_{yy} \\
\sigma_{xy}
\end{bmatrix}
=
\begin{bmatrix}
C_{11} & C_{12} & C_{13} \\
C_{21} & C_{22} & C_{31} \\
C_{31} & C_{32} & C_{33} \\
\end{bmatrix}
\begin{bmatrix}
\varepsilon_{xx} \\
\varepsilon_{yy} \\
\gamma_{xy}
\end{bmatrix}
$$

</div>

![alt text](./figures/misc/rubberband.png)

---
<!-- _class: two-cols -->

# Extremal Mechanical Metamaterials

<div class="left">

> #### Extremal Materials 
> Materials with the ability to deform easily, also known as "zero modes."

</div>

<div class="right">


</div>

---

![alt text](image-3.png)

Bring FDE paper Figure 1 Forward

---

<!-- _class: two-cols -->

# Viscous Thread Printing (VTP)


<div class="left">

$$
\Large
\begin{aligned}
V^* &= \frac{F}{U} \\
H^* &= \frac{H}{D_T} \\
\Delta s &\approx D_C
\end{aligned}
$$

</div>

![](./figures/misc/VTP_nozzle.png)

<!-- notes:
- Here's how I will generate these metamaterials. 
- Almost all metamaterials are constructed from lattices, but we use this stochastic process. 
- VTP is a proces of introducing structure via a stochastic process`
-->

---
<!-- _class: gif -->

![bg](./figures/misc/VTP_gif.gif)

---
# Viscous Thread Simulation

---

<!-- _class: title -->
<!-- header: |
        **Intro**
        <span class="current">**SLM**</span>
        **FDE**
        **Litho**
        **Conclusion**
        -->
# Part I: Reprogrammable 2D Extremal Metamaterials

---

# Motivation: Designing Metamaterials is Difficult

Designing microstructures to achieve specific properties is a complex, non-intuitive inverse problem.  Each new target response often requires a new, bespoke design effort. 

**My question:** Can we simplify this? Can we create a single, intuitive building block to program all 2D extremal behaviors?

---

<!-- _class: two-cols -->

# Key Insight 1: Zero Energy Mode Deformation

<div class="left">

The straight line mechanism (SLM) has one direction of motion with low energy. _It is inherently an unimodal extremal material._

</div>

![](./figures/slm/fig1(a-b).png)


---
<!-- _class: two-cols -->

# Key Insight 2: Design for Reprogrammability

<div class="left">

I constructed an SLM with rotational symmetry and a dovetail mechanical system to allow continuous rotation in situ.

</div>

![](./figures/slm/S-cad-array-1.png)

---
<!-- _class: image-with-title -->
# KI2: Reprogrammable Stiffness Measurements

![](./figures/slm/fig1(c-d).png)

---
<!-- _class: image-with-title --->

# Key Insight 3: Tiling, Parameterization, and Symmetry

![](./figures/slm/S-tiling(a).png)

---
<!-- _class: image-with-title --->

# KI3: Square Tiling and Symmetry

![](./figures/slm/S-tiling(b).png)


---
<!-- _class: image-with-title --->

# KI3: Hexagonal Tiling and Symmetry

![center](./figures/slm/S-tiling(c).png)

---
<!-- _class: two-cols -->
# Key Insight 4: An Analytical Model


<div>

`Include F matrix instead of text`


We can express the Voigt strain 
$\varepsilon=[\varepsilon_{xx}, \varepsilon_{yy}, \gamma_{xy}]^T$ parameterized by the degrees of freedom (DOFs) $q$ and then find an analytical model for the compliance matrix $S$ with spring constant matrix $K=\text{diag}(k_a,k_b)$ where $k_a$ and $k_b$ are the spring constants of the individual SLMs.

</div>

$$
\begin{aligned}
q &= [a,b]^T \\
\varepsilon(\theta) &= B(\theta)q \\
S(\theta) &= B(\theta)K^{-1}B(\theta)^T\\
\end{aligned}
$$

---
<!-- _class: two-cols -->

# KI4: 2*22 Model

$$
\begin{aligned}
    K &= \text{diag}(1,1) \\
    B(\theta)_{2^*22}&=
    \begin{bmatrix}
        \cos(\theta) & 0 \\
        0 & \cos(\theta) \\
        \sin(\theta) & \sin(\theta)
    \end{bmatrix} 
    \\
    S(\theta)_{2*22} &= 
    \frac{1}{2}
    \begin{bmatrix}
        1+\sin(2\theta) & \cos(2\theta) & 0 \\
        \cos(2\theta) & 1-\sin(2\theta) & 0 \\
        0 & 0 & 2\cos(2\theta) + 2
    \end{bmatrix}
\end{aligned}
$$

![](./figures/slm/2star22_CAD.png)

---
<!-- _class: two-cols -->

# KI4: 442 Model

$$
\begin{aligned}
    K &= \text{diag}(1,1) \\
    B(\theta)_{442} &= 
    \begin{bmatrix}
        \cos(\theta) & 0 \\
        0 & \cos(\theta) \\
        \sin(\theta) & -\sin(\theta)
    \end{bmatrix} 
\\
    S(\theta)_{442} &= 
    \frac{1}{2}
    \begin{bmatrix}
        1 & \cos(2\theta) & -\sin(2\theta) \\
        \cos(2\theta) & 1 & \sin(2\theta) \\
        -\sin(2\theta) & \sin(2\theta) & 2\cos(2\theta) + 2
    \end{bmatrix}
\end{aligned}
$$

![](./figures/slm/442_CAD.png)

---

# Result 1: A Zoo of Metamaterials

![](./figures/slm/fig1(e-g).png)

<!-- notes:
- Two distinct classes of materials that are easily parameterized.
- Continuously span negative to positive Poisson's ratio for square materials.
- Cover all 2D extremal types for isotropic materials, which has never been done before.
-->

---
<!-- _class: two-cols -->
# Result 2: Continuously Interpolating Property Space

<div class="left">

## FEA Modeled and Fit
![](./figures/slm/S-FEA_model_comparison-1.png)

</div>

<div class="right">

## Fabricated, Tested, and Fit
![](./figures/slm/fig2-1.png)

</div>

---
<!-- _class: image-with-title -->
# Punchline: Spanning the Extremal Gamut

![](./figures/slm/fig3-1.png)

---
<!-- _class: image-with-title -->

# Demo: Spatially Programmable Composites

![](./figures/slm/fig4-1.png)

---

# Reprogrammable 2D Extremal Metamaterials Conclusion

* SLMs provide a simple, geometric way to program zero modes. 
* This framework enables continuous, reversible tuning of extremal properties in a single structure. 
* I have shown that metamaterial design based on directions of compliance is a valid and robust method for metamaterial construction
* **But...** these are still attached to rigid lattice construction and are not completely arbitrary.

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **SLM**
        <span class="current">**FDE**</span>
        **Litho**
        **Conclusion**
        -->
# Part II: Fabrication-Directed Entanglement

---

# Motivation: Applying Abstract Design Principals to Physical Form

How can we take abstract, topology-optimized (TO) designs and turn them into monolithic foams with programmed mechanical behaviors?

**My question:** Can we harness the controlled coiling instability of Viscous Thread Printing (VTP) to embed directional stiffness and chirality directly into a single-material foam?

---

<!-- _class: two-cols -->

# Key Insight 1: TO + VTP = FDE

<div class="left">

TO generates a density field; VTP prints coils with varying density to realize spatial stiffness patterns.

This is _Fabrication-Directed Entanglement_.

</div>

<div class="right">

![](./figures/fde/fig1-1.png)

</div>

---

<!-- _class: two-cols -->

# Key Insight 2: Targeting Eigenstructures

<div class="left">

By specifying the desired eigenvalues and eigenvectors we can easily target any $C$ 
(or $S$) matrix.

1. $V$ sets the directions we care about
2. $\Lambda$ sets the stiffness of those directions

</div>

<div class="right">

$$
\huge
\begin{aligned}
C &= V \Lambda V^T
\end{aligned}
$$

</div>

<!-- notes:
REMEMBER! Extremal behavior is defined by the eigenstructure of the stiffness or compliance matrices ($C$ or $S$ respectively).

C is a symmetric positive definite matrix.
This gives us a few nice properties:
1. V must be orthogonal
2. All eigenvalues are real and non-negative
-->

---


<!-- _class: two-cols -->

# KI2: Inverse Homogenization Scheme

$$
\Large
\begin{aligned} \min_{\rho} \quad & {\lVert \hat{M} - T^* \rVert}_F^2 \ \\
\text{s.t.} \quad & K(\rho)u = f \\
\quad & g_n(\rho) \le 0
\end{aligned}
$$

$$
\begin{aligned}
\hat{M} &= 
\begin{cases}
\displaystyle C/{\lVert C\rVert}_2, & \text{for unimode}\\
\displaystyle S/{\lVert S\rVert}_2, & \text{for bimode}
\end{cases} \\
\Lambda &= \text{diag}(a, 1, 1),~a\ll 1\\
T^* &= V \Lambda V^T\\
\end{aligned}
$$

<!-- notes:
- I found I didn't need to do normal volume or minimum bulk to work within our bounds of 30:1
- We normalize by the spectral norm (which for SPD C is the largest eigenvalue)
- This means we can specify lambda easily with the largest eigenvalue of 1

-->

---

<!-- _class: image-with-title -->

# KI2: Target Eigenstructures $(V)$

![](./figures/fde/bases.png)

---


<!-- _class: two-cols -->

# Key Insight 3: Post-Fabrication Calibration Material

<div class="left">

- VTP is inherently limited by its coil size $R_C$ and must account for that error before or after modeling.
- We peform a post-fabrication calibration factor 

</div>

<div class="right">

$$
\Large
\min_{P \in \{E_{max}, E_{min}, \nu, \beta, \chi\}} \sum_{d \in D} \sum_{p \in \{E_1, E_2, \nu_{12}, \nu_{21}\}} w_p \left(\frac{p_{\text{sim}}(P) - p_{\text{measured}}}{p_{\text{measured}}}\right)^2
$$
where $D$ is the set of designs we printed and $w_p$ is a per property weighting factor.

</div>

<!-- notes:
$w_p = 1$ for $p \in \{E_1, E_2\}$ and $w_p = 0.1$ for $p \in \{\nu_{12}, \nu_{21}\}$
-->

---
<!-- _class: two-cols -->

# KI3: Pre- and Post-Fabrication Calibration Material Properties

<div class="left">

  ![](./figures/fde/pre-post-fab-cal.png)

</div>

<div class="right">

![](./figures/fde/S3-1.png)


</div>

---

<!-- _class: image-with-title -->
<!-- Add V matrices to this image -->

# Result 1: Unique Topologies and Properties

![](./figures/fde/fig2-1.png)

---
<!-- _class: image-with-title -->

# R1: Material Property Values

![](./figures/fde/mat-props.png)


---
<!-- _class: image-with-title -->

# Result 2: Efficient Exploration of the Material Space

![](./figures/fde/fig4-1.png)

`show individually and then toghet?`

---


<!-- _class: image-with-title -->

# Punchline: Programmed Chirality

![](./figures/fde/fig3-1.png)

---
<!-- _class: image-with-title -->

# Punchline: Programmed Chirality

![](./figures/fde/chirality-zoomed.png)

---

# FDE Conclusion

FDE embeds target eigenstructures into printed foams, enabling tuned anisotropy and programmed chirality.
This offers a generalizable fabrication-aware design philosophy.

*Next:* Apply this framework beyond mechanics.

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **SLM**
        **FDE**
        <span class="current">Litho</span>
        **Conclusion**
        -->

# Part III: Computational Design of Foam Lithophanes

---
<!-- _class: two-cols -->
# Motivation: Generalizing the Approach to Optics

<div class="left">

**Advantages of VTP Lithophanes:**
* Greater light transmission. 
* Uniform thickness for structural integrity. 
* Image is hidden when not backlit. 

</div>

<div class="right">

![](./figures/litho/teaser_v2-1.png)

</div>

---
<!-- _class: two-cols -->
# Key Insight 1: Porosity Encodes Brightness

<div class="left">

Varying the local porosity of VTP foams directly modulates light transmission, allowing us to program grayscale values while maintaining uniform thickness.

</div>

<div class="right">

![](./figures/litho/photography_setup.png)

</div>

---

<!-- _class: two-cols -->

# Key Insight 2: Structured Sweep Builds the LUT

<div class="left">

A comprehensive two-layer $(V^*,H^*)$ parameter sweep generates a dense LUT, enabling direct lookup from desired grayscale to print settings.

</div>

<div class="right">

![](./figures/litho/layout.png)

</div>

---

<!-- _class: two-cols -->
# Key Insight 3: Sim‑to‑Real Calibration Ensures Fidelity

<div class="left">

Calibrating the photorealistic renderer against physical prints closes the sim‑to‑real gap, so predicted brightness matches the fabricated foam.

</div>

<div class="right">

![](./figures/litho/render_calibration.png)

---

<!-- _class: two-cols -->

# KI3: Quantifying Grayscale

<div class="left">

We care about dark pixel percentage (DPP) where 

$$
DPP = \frac{N_{dark}}{N_{dark} + N_{light}}
$$
and 
$$
\begin{aligned}
N_{dark} &= \sum_{i} (p_i < 80) \\
N_{light} &= \sum_{i} (p_i > 160) \\
\end{aligned}
$$

</div>

<div class="right">

![](./figures/litho/compare_composite.png)

</div>

<!-- notes:
- Because VTP is chaotic we cannot guarantee exact match between coiling structure.
- That's OK! We really care about grayscale value so if we match grayscale histograms then we've hit our target
-->

---

<!-- _class: image-with-title -->
# KI3: DPP Error by $(V^*,H^*,\Delta s)$

<div class="right">

![](./figures/litho/compare_grayscale_black_white_ratio_percentage.png)

</div>

---

<!-- _class: image-with-title -->

# Key Insight 4: A Simplified Design Flow and Interface

<div>

![](./figures/litho/workflow_v1-1.png)

</div>

---

<!-- _class: image-with-title -->
# KI4: User Interface

<div>

![](./figures/litho/user_interface-1.png)

</div>

---

<!-- _class: image-with-title -->
# Result 1: VTP Grayscale Spread

![](./figures/litho/most_different_combinations_ratio_5.png)

---

<!-- _class: image-with-title -->

# R1: Post-Fabrication Calibration

![](./figures/litho/recalibration_v3-1.png)

---

<!-- _class: two-cols -->

# Result 2: High-Fidelity Foam Lithophanes

<div class="left">

![](./figures/litho/dark_evaluation_v3-1.png)

</div>

<div class="right">

![alt text](image.png)

</div>

---
<!-- _class: image-with-title -->
# R2: Structural Similarity Index Measure

![alt text](image-1.png)

---
<!-- _class: two-cols -->
# Result 3: Higher Transmittance than Standard Lithophanes

Our VTP lithophanes transmit significantly more light than standard, thickness-varying lithophanes made from the same material.

They achieve comparable contrast with a much dimmer backlight. 

![alt text](image-2.png)

---


# Conclusion

- We demonstrated a complete, fabrication-aware pipeline for exploiting the optical properties of VTP. 
- The core philosophy is general: abstract complex physics (light transmission) into a simple control (grayscale value) and embed a process model (VTP sim) to achieve the goal. 

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **SLM**
        **FDE**
        **Litho**
        <span class="current">**Conclusion**</span>
        -->

# Synthesis & Conclusion

---

### Synthesis of Contributions

This work presents a coherent methodology for designing complex physical objects:

1.  **Part I: Abstract the Goal.** We created an intuitive language (SLMs) to express complex mechanical intent. 
2.  **Part II: Embed Fabrication Physics.** We used that language as input for a tool (FDE) that understands the nuances of VTP to create novel mechanical foams. 
3.  **Part III: Generalize the Philosophy.** We applied the same pattern—abstracting physics and embedding a process model—to a completely different domain (optics). 

**Thesis Revisited:** Algorithmically embedding fabrication and material behavior into the design process simplifies and expands the design space by offloading the burden of reasoning about physical behavior and manufacturability from the designer.

---
# TODO

1. Add slide on VTP simulation
2. More videos, SLMs/VTP
3. Who will be using this work? 
4. Additional background per section
5. SLMs can produce a chiral material
6. 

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

---
<!-- _class: title -->

# Questions?

---
<!-- _class: title -->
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