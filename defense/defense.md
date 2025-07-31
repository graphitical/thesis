---
marp: true
theme: defense
math: katex
class: image-with-title
paginate: true
footer: "**Algorithmic Design-for-Manufacturing and Programmability of Metamaterials**
    **August 1, 2025**"
---
<!-- _class: title -->
<!-- _paginate: skip -->
# Algorithmic Design-for-Manufacturing and Programmability of Metamaterials

## Daniel Revier

> ### August 1st, 20225
> Committee: 
> Jeffrey Lipton (chair), Gilbert Berstein, Lucas Meza, Adrianna Schulz

---
<!-- header: |
        <span class="current">**Intro**</span>
        **Part I: SLMs**
        **Part II: FDE**
        **Part III: Lithophanes**
        **Conclusion**
        -->

# The Core Problem

There is a persistent gap between what we can imagine, what we can design, and what we can physically create.

This is especially true for **metamaterials**, whose properties come from complex architectures that are hard to design and build. 

---

# Thesis

> <span class="thesis-stmt-placeholder">PLACE HOLDER</span>

---
# Thesis (in plain terms)

Design tools should _directly_ guide a user's intention into physical form by handling two kinds of difficult tasks:

1.  **Accounting for the manufacturing and assembly process** behind the scenes, and 
2.  **Enabling simple, programmable control knobs** that still enable complex behaviors. 

<!-- notes:
- This elevates the production to the level of design as co-design targets 
-->

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_0.png)

---
<!-- paginate: hold -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_1.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_2.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_3.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_4.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_5.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_6.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_7.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_8.png)

---

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_9.png)

---
<!-- paginate: true -->


# Today's Presentation

1.  **Part I: SLMs** _Simple Controls, Complex Results_ 
I create an intuitive design language to express and realize complex mechanical metamaterials. 
1.  **Part II: FDE** _Fabrication-Aware Inverse Design_
I use that language as input to an advanced 3D printing method to create novel mechanical metamaterial foams.
1.  **Part III: Lithophanes** _Generalize the Philosophy_
I apply the same pattern—intuitive design language plus advanced 3D printing—to a completely different domain (lithophanes).

---

# Core Background Concepts

* **Metamaterials**
* **Homogenization Theory**
* **Linear Elasticity**


---
<!-- _class: definition -->
# Metamaterials

<div class="left">

> #### Metamaterial
> A material made of many small, repeating shapes so its overall behavior comes from the pattern rather than the base substance.

</div>

<div class="right">

![](./figures/misc/metamaterials.png)


</div>

---
<!-- _class: image-with-title -->

# The Most Common Metamaterial
![blur](./figures/misc/Plain-Twill-Satin-Woven-Fabric-1024x262.jpeg)

---
<!-- _class: image-with-title -->

# The Most Common Metamaterial
[![](./figures/misc/Plain-Twill-Satin-Woven-Fabric-1024x262.jpeg)](https://hoshima-int.com/what-is-woven-fabric-what-are-the-different-types-of-woven-fabric.html)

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
<!-- _class: definition -->
# Homogenization Theory

<div class="left">

> #### Homogenization
> A way to "average out" a metamaterial's tiny repeating patterns so you can treat it like a simple uniform material to predict its behavior.

</div>

<div class="right">

![](./figures/misc/metamaterial-homogenization.png)

</div>


<!-- <div class="right">
LOOK HERE FOR THE HOMOGENIZATION EQUATION
$$
\Large
\begin{aligned}
C_{ij}^H &= \frac{1}{|V|} \int_V \sigma_i(\mathbf{x}){:}\varepsilon_j(\mathbf{x})~dV \\
\end{aligned}
$$

</div> -->

<!-- notes:
- Hom. theory a foundation for metamaterials
-->

---

<!-- _class: definition -->

# Elasticity

<div class="left">

> #### Elasticity
> A material’s ability to stretch, bend, or compress under a force and then spring back to its original shape once the force is removed.

</div>

<div class="right">

![alt text](./figures/misc/rubberband.png)

</div>

---
<!-- _class: definition -->

# 2D Linear Elasticity

<div class="left">

$$
\Huge
\sigma=C\varepsilon
$$

</div>

<div class="right">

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


<!-- notes:
- The mathematics of elasticity takes many forms, but we focus on what is called linear elasticity
- If you don't remember your linear algebra that is OK
- The important part is that we have this matrix C that tells us how a material behaves when we stretch it.
- So to get a material to behave how we want we need to focus on making C look a certain way.
-->



---
<!-- _class: title -->
<!-- header: |
        **Intro**
        <span class="current">**Part I: SLMs**</span>
        **Part II: FDE**
        **Part III: Lithophanes**
        **Conclusion**
        -->
# Part I: Design and Reprogrammability of Zero Modes in 2D Materials from a Single Element

---
<!-- _class: two-cols -->
# Motivation: Designing Metamaterials is Difficult

<div class="left">

Designing a metamaterial is a complex, non-intuitive problem.  Each new target response often requires a new, bespoke design effort. 

**Core question:** Can we simplify this? Can we create a single, intuitive building block to easily program metamaterial behaviors?

</div>

<div class="right">

![alt text](image-4.png)

</div>

---

> # _The Key Elements_
> 1. Extremal Mechanical Metamaterials
> 1. Straight-Line Mechanism Zero Energy Mode Deformation
> 2. Symmetric Reprogrammable Design

---
<!-- _class: definition -->

# Element 1: Extremal Mechanical Materials

<div class="left">

> #### Extremal Mechanical Materials 
> Materials with the ability to deform easily, also known as "zero energy modes." 
> 
> Usually metamaterials.

</div>

<div class="right">

![alt text](image-7.png)

</div>

<!-- notes:
- At the core of this idea is "extremal mechanical metamterials"
- In the theory of linear elasticity extremal materials take things to, well, the extreme
- These are materials with "zero modes", the ability to deform and squish incredibly easily
- While they are usually metamaterials, I think it is helpful to also think of a sponge as an extremal material.
- It is very squishy in all directions
- But I don't want to design a sponge, I want to design something cool
- So we have to introduce stiffer materials as well.
- IMPORTANT!: The most important takeaway from this slide is that if we can create extremal materials, then we can create any metamaterial we want.
-->
---

<!-- _class: two-cols -->

# Element 2: SLM Zero Energy Mode Deformation

<div class="left">

The straight line mechanism (SLM) _is inherently an extremal material with one zero energy mode (i.e., unimodal)._

</div>

![](./figures/misc/Roberts_Linkage.gif)

<!-- notes:
- The SLM tip of the triangle traces out a straight line in the middle.
- By design, the SLM is easily moved along this line, but not in any other direction
- It is inherently an extremal material with 1 zero energy mode (which we call unimodal).
- This simple mechanisms is the basis of our design.
- PUNCHLINE!: Hey, if we have a building block that is a zero mode, then how do we construct it to create any metamaterial we want?
-->

---
<!-- _class: image-with-title -->
# E2: My Compliant SLM

![alt text](SLM_overlay.png)

<!-- <div class="left">


</div> -->

<!-- notes:
- We take the structure we saw on the previous slide and mirror it and build it out of one continuous plastic part without joints.
- Now we have two halves that slide against each other along the staight line and also try to snap back to the starting point like a rubber band.
- This is pretty neat!
- PUNCHLINE!: We can mathematically describe the zero mode using the deformation gradient F and then the resultant linear strain tensor epsilon (important to remember for later).
-->

---
<!-- _class: image-with-title -->

# Element 3: Design for Reprogrammability

![](./figures/slm/S-cad-array-1.png)

<!-- notes:
- I constructed an SLM with rotational symmetry and a dovetail mechanical system to allow continuous rotation in situ.
- REMEMBER!: An extremal material has a stiff material and a soft material. In this case the stiff material is the plastic and the soft material is the air, or void region.
-->

---
<!-- _class: image-with-title -->
# E3: Reprogrammable Stiffness Measurements

![](./figures/slm/fig1(c-d).png)

<!-- notes:
- Why would you want to do this?
- Here we seee the stiffness measurements of the SLM in the top plot. 
- A steeper line indicates higher stiffness.
- Down below we see the SLM with the red arrow indicating the direction of loading.
- The black bar is the direction we are pulling.
- The purple line in the plot indicates low stiffness when the red arrow is aligned with the black bar (0 and 180 degrees).
- The pink line indicates high stiffness when the red arrow is perpendicular to the black bar (90 degrees).
- PUNCHLINE!: The angle of the SLM relative to the black bar directly controls stiffness in the direction of the black bar. Meaning we can reprogram the stiffness along that direction with simple rotations.
-->
---

![bg contain](./figures/misc/static_array.JPG)

![bg contain](./figures/misc/array_adjust.gif)

<!-- notes:
- Here I demonstrate the reprogramming process
- On the left you see the array in a static configuration
- On the right is a 4x timelapse of me reprogramming the array in situ
- Whereas the SLMs started vertically oriented, they are now horizontally oriented with simple effort.
-->

---

> # _The Key Insights_
> 1. Tiling, Parameterization, and Symmetry
> 1. Model-Based Design from a Single Element
---
<!-- _class: image-with-title --->

# Insight 1: Tiling, Parameterization, and Symmetry

![](./figures/slm/S-tiling(a).png)

<!-- notes:
- We can create a generalized lattice construction along the lattice lines L1 and L2, parameterized by individual phi and theta
- At this point we haven't really helped our case because now we still have a large design space to coordinate these DOFs across.
-->
---
<!-- _class: image-with-title -->
<!-- paginate: hold -->
# Insight 1: Tiling, Parameterization, and Symmetry

![](./figures/slm/Simplified-Tiling.png)

<!-- notes: 
- However as we'll see, by applying symmetry, we can significantly reduce the space and still achieve unique properties
- TAKEAWAY!: With only two angles (theta and phi) we can achieve a very broad spectrum of different extremal material designs!!!
- SIGNIFICANCE!: This is significant because it means we can construct the wide variety of different metamaterials we might want to.
-->

---
<!-- _class: two-cols -->
<!-- paginate: true -->
# I1: Symmetry

<div class="left">

## Square
![](./figures/slm/S-tiling(b).png)

</div>

<div class="right">

## Hexagonal
![center](./figures/slm/S-tiling(c).png)

</div>

<!-- notes:
- Here symmetry allows us to use one phi=pi/2 and sweep theta to get different material behaviors
- Note the overlap in the Venn diagram here
- What we see is that there are regimes where different symmetry patterns produce the same net effect
- Here we use two different hexagonal lattice constructions (phi=pi/3 and phi=2pi/3)
- TAKEAWAY/SIGNFICANCE!: With two different thetas (pi/2 and 0) and three different phis (pi/3, pi/2, and 2pi/3) we have 6 unique structures that cover a wide range of extremal behaviors
-->

---
<!-- _class: two-cols -->
# Insight 2: Model-Based Design from a Single Element


<div class="left">

![](./figures/slm/fig1(a-b).png)

</div>

<div class="right">

$$
\Large
\begin{aligned}
F(\theta)
&=
\begin{bmatrix}
1 + a\cos\theta & 0 \\
a\sin\theta & 1
\end{bmatrix} \\
\varepsilon(\theta)
&=
a
\begin{bmatrix}
\cos\theta \\
0 \\
\sin\theta
\end{bmatrix}
\end{aligned}
$$
</div>

<!-- notes:
- Remember this slide?
- We can express the strain in the more standard engineering notation (a vector instead of a matrix).
-->

---
<!-- _class: two-cols -->
# I2: The Strain-DOF Map $B(\theta)$

![](./figures/slm/strain-dof-illustration.png)

$$
\Large
\begin{aligned}
q &= [a,b]^T \\
\varepsilon(\theta) &= B(\theta)q \\
S(\theta) &= B(\theta)K^{-1}B(\theta)^T\\
K&=\text{diag}(k_a,k_b) \\
C&=S^{-1}
\end{aligned}
$$

<!-- notes:
- On the lattices we have more than one independent DOF
- We can express this more complex behavior using the strain-DOF map B
- Using B and the SLM stiffnesses in K we can derive the compliance matrix S
- S is the inverse of the elasticity matrix C which is the one we have been caring about all along
- PUNCHLINE!: We then have a way of taking our arbitrary lattice definitions, constraining it with symmetry, and analytically deriving the expected elastic behavior! 
-->
---
<!-- _class: two-cols -->

# I2: 2*22 Characterisic Model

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

# I2: 442 Characteristic Model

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

> # _The Key Results_
> 1. A Zoo of Metamaterial Designs
> 1. A Continuous, Interpolative Property Space
> 1. Materials that Span the Extremal Gamut
> 1. Spatially Programmable Composites

---
<!-- _class: image-with-title -->
# Result 1: A Zoo of Metamaterial Designs

![](./figures/slm/fig1(e-g).png)

<!-- notes:
- Two distinct classes of materials that are easily parameterized.
- Continuously span negative to positive Poisson's ratio for square materials.
- Cover all 2D extremal types for isotropic materials, which has never been done before.
-->

---
<!-- _class: image-with-title -->
# Result 2: A Continuous, Interpolative Property Space

![](./figures/slm/fig2-1.png)


---
<!-- _class: image-with-title -->
# Result 3: Materials that Span the Extremal Gamut

![](./figures/slm/fig3-1.png)

---
<!-- _class: image-with-title -->

# Result 4: Spatially Programmable Composites

![](./figures/slm/fig4-1.png)

---
# Conclusion

The reprogrammable extremal SLM materials validate the thesis statement:
- **Programmable Abstractions**: It abstracted complex mechanics of extremal mechanical metamaterials into a high-level design language (symmetry and strain-DOF map).
- **Algorithmic DfM**: It unified this abstraction with a model-based design informed by the SLM fabrication process.
- **Next-Generation Metamaterials**: It enabled reprogrammable, novel metamaterial designs that span the extremal gamut including chiral, orthotropic, and isotropic materials.

**But**...these are still attached to rigid lattice construction.

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **Part I: SLMs**
        <span class="current">**Part II: FDE**</span>
        **Part III: Lithophanes**
        **Conclusion**
        -->
# Part II: Fabrication-Directed Entanglement (FDE) for Designing Anisotropic Metamaterial Foams

---
<!-- _class: two-cols -->
# Motivation: Applying Abstract Design Principles to Physical Form

<div class="left">
While the SLM framework elegantly reprograms zero modes through pivotable lattice elements, it lacks the capacity for more general control.

**Core question:** Could VTP, guided by eigenstructure theory, achieve graded programming of local density and mechanical response in entangled foams?

</div>

---

> # _The Key Elements_
> 1. Entangled Materials
> 1. Viscous Thread Printing (VTP)
> 1. VTP + IH = FDE

---
<!-- _class: three-cols -->
# Element 1: Entangled Materials

<div class="left">

#### [DNA](https://www.nature.com/scitable/topicpage/dna-is-a-structure-that-encodes-biological-6493050/)
![alt text](image-19.png)

</div>

<div class="center">

#### [Electrospun Mats](https://doi.org/10.1021/acs.chemrev.8b00593)
![alt text](image-20.png)

</div>

<div class="right">

#### [Entangled Wire Materials](https://doi.org/10.1038/nmat4429)
![alt text](image-18.png)

</div>


---

<!-- _class: definition -->
# Element 2: Viscous Thread Printing (VTP)

<div class="left">

> #### VTP
> A 3D-printing process that extrudes a soft, noodle-like filament to self-coil into lightweight, foam structures.

</div>

<div class="right">

![alt text](image-14.png)

</div>

<!-- notes:
- Here's how I will generate these metamaterials. 
- Almost all metamaterials are constructed from lattices, but we use this inherently stochastic, or random, process. 
- TAKEAWAY!: VTP is a proces of introducing structure via a stochastic process.
-->

---
<!-- _class: gif -->

<!-- ![bg](./figures/misc/VTP_gif.gif) -->
![bg](./figures/misc/vtp_real_print_2x.gif)

---

<!-- _class: two-cols -->

# E3: Controlling VTP

<div class="left">

$$
\Large
\begin{aligned}
V^* &= \frac{F}{U} \\
H^* &= \frac{H}{D_T} \\
\Delta s &\approx R_C
\end{aligned}
$$

</div>

![](./figures/misc/VTP_nozzle.png)


---
<!-- _class: image-with-title -->
# E2: A Quasi-Two-Phase Foam System

![](image-17.png)

<!-- notes:
- Because we can program VTP density spatially we can create a quasi-two-phase foam system
- This means we can create a foam that has a soft phases and stiff phases
- Here we see clever work done by my colleague, Brett Emery, where he patterned softer material at the joints to allow for preferential bending of the fingers. 
- PUNCHLINE!: We can create a foam that has a soft phase and a stiff phase from a single filament, which is the basis of FDE.
-->
---
<!-- _class: definition -->

# Element 3: TO + VTP = FDE

<div class="left">

> #### Fabrication-Directed Entanglement
> Using topology optimization (TO) to generate patterned macrostructures with an underlying entangled mesostructure produced via VTP

</div>

<div class="right">

![](./figures/fde/fig1-1.png)

</div>

---

> ## _The Key Insights_
> 1. Eigenstructures as Design Targets
> 1. Embracing Fabrication Uncertainty

---

<!-- _class: two-cols -->

# Insight 1: Eigenstructures as Design Targets

<div class="left">

$$
\huge
\begin{aligned}
T^* &= V \Lambda V^T
\end{aligned}
$$

</div>

<div class="right">


- $V$ sets the directions we care about
- $\Lambda$ sets which of those are the "zero modes"

</div>

<!-- notes:
- Before, stiffness directions were dictated by lattices and symmetry.
REMEMBER! Extremal behavior is defined by the eigenstructure of the stiffness or compliance matrices ($C$ or $S$ respectively).

C is SPD.
This gives us a few nice properties:
1. V is orthogonal
2. All eigenvalues of Lambda are real and positive


Now, we prescribe target directions and _discover_ the topology that achieves them as $T^*$.
-->

---


<!-- _class: definition -->

# I2: Topology Optimization Scheme

<div>

#### Mathematically 

$$
\begin{aligned} \min_{\rho} \quad & {\lVert \hat{M}(\rho) - T^* \rVert}_F^2 \ \\
\text{s.t.} \quad & K(\rho)u = f \\
\quad &0 \le \rho \le 1 \\
\quad & g_n(\rho) \le 0 \\
\end{aligned}
$$


$$
\small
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

</div>

<div>

> #### In Plain Terms
> We want to find a metamaterial shape whose homogenized matrix ($C$ for unimodes, $S$ for bimodes) fits some eigenstructure implicit to $T^*$ that is set directly by the user.

</div>

<!-- notes:
- I found I didn't need to do normal volume or minimum bulk to work within our bounds of 30:1
- We normalize by the spectral norm (which for SPD C is the largest eigenvalue)
- This means we can specify lambda easily with the largest eigenvalue of 1
-->

---
<!-- _class: two-cols -->
# Element 2: Embracing Fabrication Uncertainty

<div class="left">

![](./figures/fde/FDE_Venn_Diagram.png)

</div>

<div class="right">

![](./figures/fde/rotating_squares_with_insets.png)

</div>

---

> # _The Key Results_
> 1. Emergent Topologies from Fundamental Modes
> 2. Efficient Exploration of the Material Space
> 3. Programmable Chirality

---
<!-- _class: image-with-title -->
# Result 1: Emergent Topologies from Fundamental Modes

![](./figures/fde/fig2-1.png)

---
<!-- _class: gif -->
<!-- paginate: hold -->
![bg fit](./figures/fde/fig2-1.png)

---
<!-- class: image-with-title -->

# Result 2: Efficient Exploration of the Material Space

![](./figures/fde/fig4-1.png)

<!-- notes:
- Here we will look at the spread of metamaterials we can created with FDE.
- All of these values account for the fabrication calibration.
- The black dashed line capped by hexagons represents the simulated material properties.
- The colored dots represent the measured material properties.
- The colors represent the different target eigenstructures.
- Representative topologies for each color are shown on the LHS.
- PUNCHLINE!: We can create a wide variety of metamaterials with different target eigenstructures that are outside the line that connects the quasi-two-phase homogeneous simulated properties (black hexagons).
-->

---
# R2: Programmable Anisotropic Young's Moduli

![](./figures/fde/Sx_scatter_B.png)

---
# R2: Programmable Poisson's Ratio

![](./figures/fde/Sx_scatter_C.png)

---
# R2: Programmable Chirality

![](./figures/fde/Sx_scatter_D.png)

---
# R2: Extremal Comparisons

![](./figures/fde/Sx_scatter_E.png)

---

# Result 3: Programmed Normal-Shear Coupling in Foams

![](./figures/fde/1310_NSC_m1_compression_animation.gif)

---
<!-- _class: two-cols -->
# Result 3: Programmed Normal-Shear Coupling in Foams

![](./figures/fde/1310_NSC_m1_compression_animation.gif)

![](./figures/fde/fig3-1.png)

---
<!-- _class: section -->
# Conclusion

FDE validates the thesis statement:
- **Programmable Abstractions**: It abstracted complex mechanics into a high-level design language (eigenstructures).
- **Algorithmic DfM**: It unified this abstraction with an optimization informed by the VTP fabrication process.
- **Next-Generation Metamaterials**: It enabled novel monolithic foam structures, like handed-shearing chiral foams.

**But**...can this methodology be generalized to control other physical phenomena?

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **Part I: SLMs**
        **Part II: FDE**
        <span class="current">Part III: Lithophanes</span>
        **Conclusion**
        -->

# Part III: Computational Design of 3D Printed Foam Lithophane Structures

---
<!-- _class: two-cols -->
# Motivation: Generalizing the Approach to a Visual Medium

<div class="left">

From Parts I & II, I demonstrated the ability to abstract and realize extremal mechanical metamaterial design; however, that is a highly technical subject matter expertise.

**Core question**: Can we generalize the approach of abstracting "control knobs" and integrating fabrication to other domains?

</div>

<div class="right">

![](./figures/litho/teaser_v2-1.png)

</div>


---

> # Elements
> 1. Lithophanes Encode Brightness
> 2. Simulating the VTP Process
> 3. An Automated Bitmap $\rightarrow$ G-Code Pipeline

---
<!-- _class: two-cols -->
# [Element 1: Lithophanes Encode Brightness](https://en.wikipedia.org/wiki/Lithophane)

<div class="left">

## Front lit
![](./figures/litho/Lithophanie1_auflicht.jpg)

</div>

<div class="right">

## Backlit
![](./figures/litho/Lithophanie1_durchlicht.jpg)

</div>

<!-- notes:
- Here we see a traditional lithophane as lit from the front (left) and back (right).
- It creates its illusion of the grayscale image by having thicker material where it is darker and thinner where it is lighter.
- You can see ridges and valleys on the LHS that map to darker and lighter areas on the RHS.
- PUNCHLINE!: 
-->
---

<!-- _class: two-cols -->
# E1: VTP Entanglement Encodes Brightness

![](./figures/litho/einstein.png)

![](./figures/litho/einstein_inset.png)

<!-- notes:
- While it may seem obvious, the key feature of VTP (its entangled structure) is what allows us to create lithophanes from it.
- Here we once again spatially vary the VTP parameters, but instead of focusing on the mechanical properties, we focus on the visual brightness.
- You can see on the left the input bitmap with 3 different colors.
- On the right we have 3 distinct densities of coiling.
- Low density: Red
- Medium density: Blue
- High Density: Green
- PUNCHLINE!: By mapping VTP parameters to different brightnesses and darknesses then we can create an automated 
-->

---
<!-- _class: two-cols -->
# Element 2: The Simulation-Based Approach

![](./figures/litho/print_sim_anim.gif)

![](./figures/litho/print_sim_top.png)

<!-- notes:
- We model the thread as a visco-elastic extrusion, but able to maintain its overall shape.
- Not like pouring honey, more like a ramen noodle.
- We use a damped discrete elastic rod model to capture this behavior.
- This allows us to us a very simple explicit time integrator at the cost of having to tune damping coefficients that are not tied explicitly to the rheology of the material.
-->
---
# E2: Sim-Reality Fidelity

![](./figures/litho/render_calibration.png)

<!-- notes:
- What we see here is a physically printed sample on the LHS and the simulated and rendered sample on the RHS.
- The actual printer and the simulated printer were both fed the exact same G-Code and the elastic and damping coefficient parameters were tuned to match the approximate coiling characteristics.
- PUNCHLINE!: While there are some visual differences, for lithophanes, we actually care about perceived brightness and not the exact coiling pattern. So, as long as the coiling radius and density is approximately correct, the simulation is considered sufficient.
-->

---
<!-- _class: image-with-title -->
# Element 3: An Automated Bitmap $\rightarrow$ G-Code Pipeline

![](./figures/litho/workflow_v1-1.png)

<!-- notes:
- The final key element to this work is the development of our automated bitmap to G-Code pipeline.
- This is made possible by the 
-->
---

> # _The Key Insights_
> 1. Physics-Informed Simulation Acceleration
> 2. Approximating Transmission as the Dark Pixel Percentage
> 3. Compositing Simulated VTP Layers

---
<!-- _class: two-cols -->
# Insight 1: Physics-Informed Simulation Acceleration

![](./figures/litho/VTP_FREEZE.png)

![](./figures/litho/coil_stack.png)

<!-- notes:
- Besides using regular collision detection speed ups like AABB trees, we also take advantage of unique a property of VTP over other viscous threads.
- Because the material solidifies after extrusion it will not interpenetrate like say honey
- This means that ones the thread comes to rest we can "freeze" it and avoid any other visco-elastic physics calculations.
- This gives us a 2-5x speed up over real-time printing!
--->

---
<!-- _class: two-cols -->
# Insight 2: Approximating Brightness as the Dark Pixel Percentage

<div class="left">

- We do not care about structure, we care about transmission/occlusion. 
- We quantify this as a dark pixel percentage (DPP) over a region.

**This is a homogenization metric!**

</div>

$$
\begin{aligned}
DPP &= \frac{N_{dark}}{N_{dark} + N_{light}} \\
N_{dark} &= \sum_{i} (p_i < 80) \\
N_{light} &= \sum_{i} (p_i > 160) \\
\end{aligned}
$$

<!-- notes:
- Because VTP is chaotic we cannot guarantee exact match between coiling structure.
- That's OK! We really care about grayscale value so if we match grayscale histograms then we've hit our target
-->

---

# I2: Photo vs. Render Comparison
<div class="right">

![](./figures/litho/dL1.5_54_compare.png)

</div>

---
<!-- _class: image-with-title -->
# Insight 3: Compositing Simulated VTP Layers

![](./figures/litho/compare_composite.png)

---

> # _The Key Results_
> 1. Efficient Parameter Discovery
> 2. VTP Lithophanes are Brighter
> 3. Bitmap Fidelity and Structural Similarity

---
<!-- _class: image-with-title -->
# Result 1: Efficent Parameter Discovery

![](./figures/litho/most_different_combinations_ratio_5.png)

---
<!-- _class: two-cols -->

# R1: Non-Bijective Space

![](./figures/litho/sampling_test.jpg)

![](./figures/litho/regional_sampling_ratio.png)

---
<!-- _class: two-cols -->
# Result 2: VTP Lithophanes are Brighter

![](./figures/litho/terrier_comp-1.png)

![alt text](image-21.png)

---
<!-- _class: two-cols -->

# Result 3: High-Fidelity Foam Lithophanes

<div class="left">

![](./figures/litho/dark_evaluation_v3-1.png)

</div>

<div class="right">

![alt text](image.png)

</div>

---
<!-- _class: two-cols -->
# R3: Structural Similarity Index Measure

<div class="left">

![](./figures/litho/dark_evaluation_v3-1.png)

</div>

![alt text](image-1.png)

---
# Conclusion

The VTP lithophane pipeline validates the thesis statement:
- **Programmable Abstractions**: It abstracted complex mechanics of light transmission into a high-level design language (dark pixel percentage).
- **Algorithmic DfM**: It unified this abstraction with a model-based design informed by the VTP fabrication process.
- **Next-Generation Metamaterials**: It enabled novel, high-fidelity lithophane designs that are brighter than traditional methods.

---
<!-- _class: title -->
<!-- header: |
        **Intro**
        **Part I: SLMs**
        **Part II: FDE**
        **Part III: Lithophanes**
        <span class="current">**Conclusion**</span>
        -->

# Synthesis & Conclusion

---

# Thesis (Revisited)

> <span class="thesis-stmt-placeholder">PLACEHOLDER</span>

<!-- notes:
- So let's revisit the thesis statement from the beginning of this presentation
- [READ THESIS STATEMENT]
- I tackled this in 3 ways
-->

---

# Synthesis of Contributions

1.  **Part I: SLMs** _Simple Controls, Complex Results_ 
I created an intuitive design language using (SLMs) to express complex mechanical intent including chirality, orthotropy, and isotropy. 
2.  **Part II: FDE** _Fabrication-Aware Inverse Design_
I used that language as input for a tool (FDE) that utlized the nuances of VTP to create novel mechanical metamaterial foams. 
3.  **Part III: Lithophanes** _Generalize the Philosophy_
 We applied the same pattern—abstracting physical phenomena and applying a VTP process model—to a completely different domain (light). 


---

# Limitations

* **2D to 3D:** The SLM framework is 2D; extending to 3D is a significant next step. 
* **VTP Constraints:** Process resolution (~1.2mm) and moderate stiffness contrast (~30:1) limit performance and fidelity. 
* **Sim-to-Real Gap:** Current workflows rely on post-fabrication calibration; more predictive _a priori_ models are needed. 

<!-- notes:
- There are, however, real limitations to this work.
- First...[LIST THE THINGS]
-->

---

# Future Directions

* **New Physics & Processes:** Apply this framework to fluidics, thermal management, or electromagnetism using different manufacturing processes. 
* **Higher-Level Abstractions:** Move towards goal-oriented, natural language design inputs. (e.g., "design a compliant gripper"). 
* **Autonomous Discovery:** Couple these tools with ML/generative algorithms to autonomously discover novel structures with optimal properties. 

<!-- notes:
- I am excited, though, about interesting avenues that this line of thought could pursue.
- [LIST THE THINGS]
-->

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

# Questions & Discussion

<!-- notes:
- Thank you and now I would like to open it up for questions and discussion.
-->

---
<!-- _class: title -->
<!-- paginate: skip -->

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

---

<!-- _class: image-with-title -->

# I2: Target Eigenstructures $(V)$

![](./figures/fde/bases.png)

---
<!-- _class: two-cols -->
# I2: Previous IH Work

<div class="left">

## [Topology Optimization](https://www.sciencedirect.com/science/article/abs/pii/S0167663613002093?via%3Dihub)
![alt text](image-15.png)

</div>

<div class="right">

## [Discrete Elastic Rods](https://dl.acm.org/doi/10.1145/3197517.3201278)
![alt text](image-16.png)

</div>

---
<!-- _class: image-with-title -->
# Extremal Material Timeline
![alt text](image-11.png)

---
<!-- _class: definition -->

# R1: Post-Fabrication Calibration Material

<div class="left">

- VTP print resolution is limited by its coil size $R_C$
- Accounting for this in simulation results in dilated topologies.

</div>

<div class="right">

$$
\Large
\min_{P \in \{E_{max}, E_{min}, \nu, \beta, \chi\}} \sum_{d \in D} \sum_{p \in \{E_1, E_2, \nu_{12}, \nu_{21}\}} w_p \left(\frac{p_{\text{sim}}(P) - p_{\text{measured}}}{p_{\text{measured}}}\right)^2
$$

</div>

<!-- notes:
- $w_p = 1$ for $p \in \{E_1, E_2\}$ and $w_p = 0.1$ for $p \in \{\nu_{12}, \nu_{21}\}$
- where $D$ is the set of designs we printed and $w_p$ is a per property weighting factor.
-->
---
<!-- _class: definition -->

# R1: Fabrication Calibration Material Properties

<div class="left">

  ![](./figures/fde/pre-post-fab-cal.png)

</div>

<div class="right">

![](./figures/fde/S3-1.png)


</div>

---

<!-- _class: two-cols -->
# E2: VTP as Entangled Foams

<div class="left">

## [Homogeneous VTP](https://repositories.lib.utexas.edu/items/7046f6e8-5bbb-4ebb-93ef-2a67df679fb3)
![alt text](image-14.png)

</div>

<div class="right">

## [Heterogeneous VTP](https://advanced.onlinelibrary.wiley.com/doi/10.1002/advs.202408062)
![alt text](image-17.png)

</div>
---
<!-- _class: definition -->
# E3: Inverse Homogenization

<div class="left">

> #### Inverse Homogenization
> Using optimization and homogenization theory to find the unit cell of a metamaterial that gives us the large-scale behavior we want.

</div>

<div class="right">

![](./figures/misc/metamaterial-homogenization.png)

</div>


---
<!-- _class: definition -->
<!-- paginate: true -->
# R1: Targeted Anisotropy and Bulk/Shear Response

![](./figures/fde/fig2-1.png)

<div class="right">

## Measured and (Simulated) Properties
![](./figures/fde/mat-props.png)

</div>

<!-- notes:
- Tested under compression.
- The resulting properties are now the result of the FDE process, not the target.
- We can target anisotropic Young's moduli, Poisson's ratio, and chirality.
-->

---
<!-- _class: image-with-title -->
# I2: Photo vs. Render DPP Error

![](./figures/litho/compare_grayscale_black_white_ratio_percentage.png)

<!-- notes:
- Each large square represents a different line-line spacing (\Delta s)
- Each small square represents a different V*/H* pair
- Red means the simulated image is darker than what we measured
- Blue means the simulated image is lighter than what we measured
-->
---

<!-- _class: image-with-title -->
# I3: Compositing Strategy

![](./figures/litho/layout.png)

<!-- notes:
- This figure may look obtuse but it is substantial.
- One the left we see one V*/H* grid for a set \Delta s that has 9 unique V*/H* combinations.
- Because we use compositing, we only need to simulate these 9 single layer V*/H* combinations and then combine them in a smart way to get all 81, 2 layer V*/H* combinations.
- Furthermore, because the transmission tends to be reciprocal we can actually capture all 81 points with only 9 simulations and 45 renderings instead of 45 simulations and 45 renderings.
-->
---
<!-- _class: two-cols -->
# R1: Empirical Validation of the Parameters

![](./figures/litho/recalibration_v3-1.png)

![alt text](image-22.png)
