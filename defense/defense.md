---
marp: true
theme: defense
math: katex
paginate: true
footer: "**Algorithmic Design-for-Manufacturing and Programmability of Metamaterials**
    **August 1, 2025**"
---
<!-- _class: title -->
<!-- _paginate: skip -->
# Algorithmic Design-for-Manufacturing and Programmability of Metamaterials

## Daniel Revier

> ### August 1st, 2025
> Committee: 
> Jeffrey Lipton (chair), Gilbert Berstein, Lucas Meza, Adrianna Schulz

---
<!-- header: |
        <span class="current">**Intro**</span>
        <span>**Part I: SLMs**</span>
        <span>**Part II: FDE**</span>
        <span>**Part III: Lithophanes**</span>
        <span>**Conclusion**</span>
        -->

# The Core Problem

A gap persists between what we can imagine, what we can design, and what we can physically create.

This is especially true for **metamaterials**, whose properties come from complex architectures that are hard to design and build. 

---

# Thesis

> <span class="thesis-stmt-placeholder">PLACE HOLDER</span>

---
# Thesis (in plain terms)

Design tools should _directly_ guide a user's intention into physical form by handling two kinds of difficult tasks:

1.  **Accounting for the manufacturing and assembly process** behind the scenes.
2.  **Enabling simple, programmable control knobs** that still enable complex behaviors. 

<!-- notes:
- This elevates the production to the level of design as co-design targets 
-->

---
<!-- _class: image-with-title -->
# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_0.png)

<!-- notes:
- So where does this thesis fit into the broader scope of work?
- I'll break the space down along two axes: production complexity, encompassing both fabrication and assembly, and design methodology.
-->

---
<!-- paginate: hold -->
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_1.png)

<!-- notes:
- Over here in the top left...
-->

---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_2.png)

<!-- notes:
- As we move right we start to fabricate things and by necessity must account for fabrication, but this is still primarily based on heursitics and intuition.
-->

---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_3.png)

<!-- notes:
- In the top-right we have metamaterials that are very intricate, including things like reprogrammable metamaterials; however, are still very manually designed and implemented.
-->

---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_4.png)

<!-- notes:
- As we move down we start to introduce computational power into the mix.
- In some cases, this means using computers to search large databases and predict properties, but not necessarily design or create new things.
-->
---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_5.png)

<!-- notes:
- All the way down in the bottom-left we have full computational design.
- This is where we let the computer run wild without care for how we'll make the object.
-->
---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_6.png)

<!-- notes: 
- Again as we move over we start to introduce fabrication by necessity to realize the structures; however, they can often still be heuristic based and not nessarily fabrication-aware.
- -->
---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_7.png)

<!-- notes:
- This finally brings us to my work which will sit here in the right side of the chart.
- In the first part I will show how to create elaborate mechanical metamaterials using simple controls and analytical models.
-->
---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_8.png)

<!-- notes:
- Then I will increase the computational power and allow the computer to dictate mechanical metamaterial designs based on high-level controls.
-->
---
<!-- _class: image-with-title -->

# The Scope of Work
![](./figures/misc/thesis_framing/thesis_framing_9.png)

<!-- notes:
Finally, I will demonstrate the same philosophy (abstracting phyical phenomena and implementing a fabrication aware design tool) and apply it to a different domain, light transmission.
-->

---
<!-- paginate: true -->
# Today's Presentation

1.  **Part I: SLMs** _Simple Controls, Complex Results_ 

2.  **Part II: FDE** _Fabrication-Aware Inverse Design_

3.  **Part III: Lithophanes** _Generalize the Philosophy_

---
<!-- _class: title -->
# Metamaterials Primer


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

<!-- notes:
TAKEAWAY: The unit cell is the building block of the metamaterial.
-->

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



<!-- notes:
- You might ask "How do we know that a metamaterial will behave this way given a unit cell".
- This is where homogenization theory comes into play.
-->

---
<!-- _class: title -->
<!-- header: |
        <span>**Intro**</span>
        <span class="current">**Part I: SLMs**</span>
        <span>**Part II: FDE**</span>
        <span>**Part III: Lithophanes**</span>
        <span>**Conclusion**</span>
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

![](./figures/misc/thesis_framing/thesis_framing_7.png)

</div>

<!-- notes: 
- Designing metamaterials is difficult, but can we find a way to simplify it down to even simpler building blocks than before?
- It turns out yes, and there are a few key elements 
-->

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
- At the core of this idea is "extremal mechanical metamaterials"
- These are materials with "zero modes", the ability to deform and squish incredibly easily
- [Reference Sponge]
- IMPORTANT!: The most important takeaway from this slide is that if we can create extremal materials, then we can create any metamaterial we want.
-->


---
<!-- _class: definition -->

# E1: 2D Linear Elasticity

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
- We discuss extremal materials in the context of linear elasticity, specifically 2D linear elasticity for this work.
- If this slide looks complicated, that's alright, but the key takeaway is this.
- TAKEAWAY: We describe a material based on its C-values or C matrix. If we can tailor the C matrix, then we can make any linear elastic metamaterial.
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

</div> -->

<!-- notes:
- We take the structure we saw on the previous slide and mirror it and build it out of one continuous plastic part without joints.
- Now we have two halves that slide against each other along the staight line and also try to snap back to the starting point like a rubber band.
- We now have our unit cell, or building block.
-->

---
<!-- _class: image-with-title -->

# Element 3: Design for Reprogrammability

![](./figures/slm/S-cad-array-1.png)

<!-- notes:
- To expand the capabilties of my metamaterial I constructed an SLM with rotational symmetry and a dovetail mechanical system to allow continuous rotation in situ.
- This gives us continuous tunability of the SLMs independent of each other.
- PUNCHLINE: This means we can arbitrarily program the zero modes of each SLM.
-->

---
<!-- _class: image-with-title -->
# E3: Reprogrammable Stiffness Measurements

![](./figures/slm/fig1(c-d).png)

<!-- notes:
- We can characterize the reprogrammability of the SLM by measuring its stiffness.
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
- We can create a generalized lattice construction along the lattice lines L1 and L2, parameterized by phi and individual thetas for each SLM in the unit cell.
- But at this point it might seem like I've worked backwards.
- The goal is to build a simple design system, not one with infinite configurations.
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
- Here we see 3 different lattice tilings, one square and two hexagonal.
- However, we can implement multiple different symmetry patterns within a square lattice as seen on the left, with mirror symmetry on the far left and rotational symmetry on the right. 
- Conversely, we can also implement multiple different lattice tilings for a single hexagonal symmetry pattern as shown on the right.
- TAKEAWAY: The key takeway is that we can take that highly open design space I've created and constrain via symmetry it to a tractable design space while maintaining the ability to generate extremal materials. 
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
- I also developed an analytical model.
- Based on the key insight that the SLMs zero mode can be expressed geometrically, we can express the SLM deformation kinematically.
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
- This means that as we construct larger lattices we can express the kinematics of the system and apply a simple spring model to fully derive the anticipated C matrix.
- Remember, it is the C matrix we're after!
- TAKEAWAY: And so we now have a way of taking our arbitrary lattice definitions, constraining it with symmetry, and analytically deriving the expected elastic behavior! 
-->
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
- This creates distinct classes of materials that are easily parameterized.
- With square materials we can continuously span negative to positive Poisson's ratio for square materials.
- With hexagonal materials we can cover all 2D extremal types for isotropic materials, which has never been done before.
-->

---
<!-- _class: image-with-title -->
# Result 2: A Continuous, Interpolative Property Space

![](./figures/slm/fig2-1.png)

<!-- notes:
- Another key result is that we have a property space that we can intrpolate across.
- Here I show the measured and modeled data for these two different square symmetry materials. 
- After testing, we fit the coefficients of the analytical model to the measured data and saw good agreement.
- TAKEAWAY: This validates the analytical model and also indicates that this space can be continuously interpolated between.
-->

---
<!-- _class: image-with-title -->
# Result 3: Materials that Span the Extremal Gamut

![](./figures/slm/fig3-1.png)

<!-- notes:
- These materials not only span a wide range of material behaviors, but also a wide range of extremal modes.
- Recall, that the whole justification for designing extremal materials is that they can form the basis for all other metamaterial design.
- In this normalized eigenvalue space, which we call the extremal gamut, all extremal materials must lie near this far left vertical line. 
- All our simulated properties do lie on or near that line. 
- The purple and pink arrow trajectories show the modeled data for the square materials.
- We can see that these lines track the left boundary well, indicating that these material are good approximations of an extremal material throughout the entire theta sweep.
- -->
---
<!-- _class: image-with-title -->

# Result 4: Spatially Programmable Composites

![](./figures/slm/fig4-1.png)

<!-- notes:
- We finally conclude by taking a step away from symmetry and demonstrating the intuitive approach that programmable zero modes gives us.
- ...
-->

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
        <span>**Intro**</span>
        <span>**Part I: SLMs**</span>
        <span class="current">**Part II: FDE**</span>
        <span>**Part III: Lithophanes**</span>
        <span>**Conclusion**</span>
        -->
# Part II: Fabrication-Directed Entanglement (FDE) for Designing Anisotropic Metamaterial Foams

---
<!-- _class: two-cols -->
# Motivation: Applying Abstract Design Principles to Physical Form

<div class="left">
While the SLM framework elegantly reprograms zero modes through pivotable lattice elements, it lacks the capacity for more general control.

**Core question:** Can we apply the zero mode concepts from before using computational design and advanced manufacturing?

</div>

![](./figures/misc/thesis_framing/thesis_framing_8.png)

---

> # _The Key Elements_
> 1. Viscous Thread Printing (VTP)
> 1. Quasi-Two-Phase Foam System
> 1. Inverse Homogenization

---

<!-- _class: definition -->
# Element 1: Viscous Thread Printing (VTP)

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

# E1: Controlling VTP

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

<!-- notes:
- Despite its complexity, VTP is deceptively simple to control.
- We rely predominently rely on 3 parameters
- ...
- -->


---
<!-- _class: image-with-title -->
# Element 2: A Quasi-Two-Phase Foam System

![](./figures/fde/rotating_squares_with_insets.png)

<!-- notes:
- Because we can program VTP density spatially we can create a quasi-two-phase foam system
- This means we can create a foam that has stiff phases and soft phases
- IN THIS CASE with a 30:1 stiff-to-soft ratio.
- PUNCHLINE!: We can create a foam that has a soft phase and a stiff phase from a single filament, which is the basis of FDE.
-->
---
<!-- _class: definition -->

# Element 3: Inverse Homogenization

<div class="left">

> #### Inverse Homogenization
> Using topology optimization (TO) to computationally design a metamaterial that achieves a desired homogenized stiffness or compliance matrix.

</div>

<div class="right">

![](./figures/misc/Bulk_modulus_maximization_using_inverse_homogenization.gif)

</div>

<!-- note:
- The final element we'll use is the idea of inverse homogenization.
- This is what allows the compute to work backwards and "decide" what the correct shape is for our given goals.
- -->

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
- $\Lambda$ sets which of those directions are the "zero modes"

</div>

<!-- notes:
- With the SLMs, stiffness directions were dictated by lattices and symmetry.
- Now, we prescribe target directions and _discover_ the topology that achieves them as $T^*$.
- We're giving the computer a blue print. 
- Like saying "Hey computer, if I want my zero modes to point in these V directions, what is the right shape to make that happen?"
- 
- An important distinction between this work and previous work is that we do not need to constrain for material symmetries such as isotropy or orthotropy.
- This is because the eigenstructure carries that material symmetry information inherently.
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
> We want to find a metamaterial shape whose homogenized matrix fits some eigenstructure implicit to $T^*$ that is set directly by the user.

</div>

<!-- notes:
- We can formally specify this as an optimization problem.
- Here we want to minimize the difference between our target T*, and the homogenized material matrix M subject to the regular constraints of topology optimization.
- However, with some clever normalizations and T* structuring we can actually us the elasticity matrix C for materials with one zero mode and its inverse, the compliance matrix S, for materials with two zero modes.
- IN PLAIN TERMS...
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

<!-- note:
- The other key element of this process is simply to embrace the chaos.
- By using VTP as the fabrication process, the topology optimization no longer becomes and explicit programming for the material. 
- Instead it becomes a map for the stochastic nature of VTP.
- THAT IS TO SAY: we are using VTP to create heirarchical structure: chaotic and random at the low level, ordered and strucutred at the high-level.
- This is what is meant by fabrication-directed entanglement. 
- The entanglement is encoded by the fabrication directly.
-->

---

> # _The Key Results_
> 1. Emergent Topologies from Fundamental Modes
> 1. Efficient Exploration of the Material Space
> 1. Programmable Normal-Shear Coupling 

---
<!-- _class: image-with-title -->
# Result 1: Emergent Topologies from Fundamental Modes

![](./figures/fde/fig2-1.png)

<!-- notes:
- The first key result is that the process works! We can arrive at unique topologies given different eigenstructures.
- To illustrate this we'll look at these few examples.
- 
- The first row was given an eigenstructure that had vertical zero mode and horizontal and shear stiffnesses.
- You can see this in the leading and supporting directions where blue indicates compliance and red indicates stiffness.
- This results in the topology with the accordian-like cross-hatching structure.
- 
- Moving down, the eigen structure is seeking an expanding compliance (auxetic) and total sher stiffness.
- This results in a well-known auxetic strucutre, the rotating squares.
- 
- For the third row we flip the problem on its head and ask for the opposite, something that doesn't have an expanding compliance.
- This results in a hexagonal honeycomb like structure that will be stiff to bulk strain.
- 
- Finally, we apply an eigenstructure that has simultaneous shear and normal compliance, a property not commonly found in nature.
- The optimizer is able to find a topology that is remniscent of a 4-bar linkage and similar to other handed-shearing materials we have seen before.
- -->

---
<!-- class: image-with-title -->

# Result 2: Efficient Exploration of the Material Space

![](./figures/fde/fig4-1.png)

<!-- notes:
- Here we will look at the spread of metamaterials we can created with FDE.
- To populate the space we ran approximately 270 iterations, randomly sampling the starting density and eigenstructure.
-
- The black dashed line capped by hexagons represents the simulated material properties.
- The colored dots represent the measured material properties and the colors represent the different target eigenstructures.
- Representative topologies for each color are shown on the LHS.
- The takeaway for each graph will be that we can create a wide variety of metamaterials with different target eigenstructures that are outside the line that connects the quasi-two-phase homogeneous simulated properties (black hexagons).
-->

---
# R2: Programmable Anisotropic Young's Moduli

![](./figures/fde/Sx_scatter_B.png)

<!-- notes:
- Here we look at the difference in the horizontal and vertical Young's moduli
- While most materials lie near or on the diagonal, the key eigenstructures that specifically targeted different vertical and horizontal compliance stand out: the pink and yellow circles and squares.
- The rest of the spread can be accounted for the optimizer finding slightly askew topologies because material symmetry was not constrained.
- -->

---
# R2: Programmable Poisson's Ratio

![](./figures/fde/Sx_scatter_C.png)

<!-- notes:
- Here we look at the Poisson's ratio.
- We see a large spread, substantially outside the range of the base line black hexagon materials.-->

---
# R2: Programmable Normal-Shear Coupling

![](./figures/fde/Sx_scatter_D.png)

<!-- notes:
- Here we look at the normal-shear coupling of the materials.
- This is the unique property I highlighted earlier.
- In this case, the two eigenstructures that encoded for this property stand out substaintally. (yellow circles and squares)
- The rest of the materials lie on the zero-value line or slightly off of it due to the topology not havng mirror symmetry.
- -->

---
# R2: Extremal Comparisons

![](./figures/fde/Sx_scatter_E.png)

<!-- note:
- Finally we look at the extremal gamut again
- Because of material limitations our results are not as extremal as the SLM materials; however, by targeting extremal eigenstructures we have mapped out the space achievable by this underlying material set. 
-->

---

# Result 3: Programmed Normal-Shear Coupling in Foams

![](./figures/fde/1310_NSC_m1_compression_animation.gif)

<!-- notes:
Finally we look at the normal-shear coupled foam in action.
Here we see digital image correlation mapping of the shear strain as the material is compressed.
As expected we see the mirrored structure shear out to the right side under compression.
-->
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
        <span>**Intro**</span>
        <span>**Part I: SLMs**</span>
        <span>**Part II: FDE**</span>
        <span class="current">**Part III: Lithophanes**</span>
        <span>**Conclusion**</span>
        -->

# Part III: Computational Design of 3D Printed Foam Lithophane Structures


> ###### **A Quick Note on Authorship**: This work was done in collaboration with Dr. Yuxuan Mei
---
<!-- _class: two-cols -->
# Motivation: Generalizing the Approach to a Visual Medium

<div class="left">

From Parts I & II, I demonstrated the ability to abstract and realize extremal mechanical metamaterial design; however, that is a highly technical subject matter expertise.

**Core question**: Can we generalize the approach of abstracting "control knobs" and integrating fabrication to other domains?

</div>

<div class="right">

![](./figures/misc/thesis_framing/thesis_framing_9.png)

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
- You can see ridges and valleys on the LHS that map to darker and lighter areas on the RHS.
- PUNCHLINE: This is done to create the illusion of the grayscale image by having thicker material to block more light and thinner to let more light through.
-->
---
<!-- _class: two-cols -->
# E1: VTP Entanglement Encodes Brightness

![](./figures/litho/einstein.png)

![](./figures/litho/einstein_inset.png)

<!-- notes:
- The key feature of VTP (its entangled structure) is what allows us to create lithophanes from it.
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
- CUT FOR TIME: This allows us to us a very simple explicit time integrator at the cost of having to tune damping coefficients that are not tied explicitly to the rheology of the material.
-->

---
<!-- _class: image-with-title -->
# Element 3: An Automated Bitmap $\rightarrow$ G-Code Pipeline

![](./figures/litho/workflow_v1-1.png)

<!-- notes:
- The final key element to this work is the development of our automated bitmap to G-Code pipeline.
- Informed by the computational work we will discuss, this simple tool allows a user to load in a gray scale image and will generate the VTP GCode needed to resolve that image without any significant lift on the user's side.
- PUNCHLINE: Here we are turning the simple control of grayscale value into a fabrication-aware process map to encode the brightness.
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
- We take advantage of unique a property of VTP over other viscous threads.
- Because the material solidifies after extrusion it will not interpenetrate like say honey
- This means that ones the thread comes to rest we can "freeze" it and avoid any other visco-elastic physics calculations.
- On the left we can see the extruding nozzle in yellow and the simulated thread.
- We only need to model the physics for the colored sections and can effectively ignore the entire black length of the thread!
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
- That's OK! We really care about grayscale value so if we match grayscale histograms then we've hit our target.
- We quantify this in our thresholding metric of DPP where we average out the dark and light pixels in an area.
- This is a homogenization metric! 
- Now we're literally treating the repeating stochastic structure of VTP as an light transmission metamaterial!
-->

---

# I2: Photo vs. Render Comparison
<div class="right">

![](./figures/litho/dL1.5_54_compare.png)

</div>

<!-- notes:
- On the LHS we see a photograph of a lithophane swatch and the digital twin.
- Our goal is to tune the simulation process to match the histograms seen on the right.
- -->

---
<!-- _class: image-with-title -->
# Insight 3: Compositing Simulated VTP Layers

![](./figures/litho/compare_composite.png)

<!-- notes:
- One of the most significant insights was the ability to do composited images.
- Instead of simulating every V*/H*/\Delta s combination for two layers, instead we can simulate a series of single layer prints and composite their structures on top of each other. 
- This is born out in the matching histograms on the right.
- PUNCHLINE: This takes the number of simulations from potentially thousands down to tens! -->

---

> # _The Key Results_
> 1. Efficient Parameter Discovery
> 1. Bitmap Fidelity and Structural Similarity

---
<!-- _class: image-with-title -->
# Result 1: Efficient Parameter Discovery

![](./figures/litho/most_different_combinations_ratio_5.png)

<!-- notes:
- Through all the computational speed ups we have we are able to efficiently compute and search the vast design space of VTP parameters.
- Particularly searching for a set of values that will give us the highest variance in DPP.
- Here we see the 5 parameter sets that we selected to map to grayscale values.
- PUNCHLINE: The VTP values are not necessarily close in value and thus it is a non-intuitive design space to work in.
- -->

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
<!-- _class: two-cols -->
# R2: Structural Similarity Index Measure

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
        <span>**Intro**</span>
        <span>**Part I: SLMs**</span>
        <span>**Part II: FDE**</span>
        <span>**Part III: Lithophanes**</span>
        <span class="current">**Conclusion**</span>
        -->

# Synthesis & Conclusion

---

# Thesis (Re-revisited)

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
<!-- _class: two-cols -->
# Thank You

<div>

**Committee:**
- Jeffrey I. Lipton (Chair)
- Gilbert L. Bernstein
- Lucas R. Meza
- Adriana Schulz
  
</div>

<div>

**Funding:** 

![left](image-23.png)

</div>

---
<!-- _class: two-cols -->
# Thank You

![](./figures/misc/carly_and_ridley%20(Large).jpg)

![](./figures/misc/my_family.jpg)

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

<!-- _class: title -->

# SLMs

---
<!-- _class: image-with-title -->
# Extremal Material Timeline
![alt text](image-11.png)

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

# Analytical Model for SLM Compliance

We can derive an analytical model for the effective compliance matrix $S(\theta)$ of the SLM lattices. 

The model starts with the strain-DOF operator matrix $B(\theta)$ and assumes each SLM is a spring. 

$$S(\theta) = B(\theta)K^{-1}B(\theta)^T$$ 

The model fits both FEA data and experimental data well, capturing the characteristic behaviors of the materials. 

![w:1000px](figures/3.6.png)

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

# Array Construction and Testing

* A $4\times18$ square lattice array was fabricated from UMA-90 on a Carbon 3D M1. 
* Modular design uses snap-fits and a rotational dovetail for reconfigurability. 
* Tested on an Instron UTM in tension and shear. 
* Optical trackers and DIC used to measure local strain and coupling ratios. 

![w:1000px](figures/3.4_and_3.5.png)

---
<!-- _class: title -->

# FDE

---
<!-- _class: three-cols -->
# Entangled Materials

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

<!-- _class: two-cols -->
# VTP as Entangled Foams

<div class="left">

## [Homogeneous VTP](https://repositories.lib.utexas.edu/items/7046f6e8-5bbb-4ebb-93ef-2a67df679fb3)
![alt text](image-14.png)

</div>

<div class="right">

## [Heterogeneous VTP](https://advanced.onlinelibrary.wiley.com/doi/10.1002/advs.202408062)
![alt text](image-17.png)

</div>
---
<!-- _class: two-cols -->
# Previous IH Work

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

# Target Eigenstructures $(V)$

![](./figures/fde/bases.png)

---

<!-- _class: definition -->
# Targeted Anisotropy and Bulk/Shear Response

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
# Post-Fabrication Calibration

Initial simulations didn't perfectly match experiments due to VTP resolution limits causing feature thickening. 

A calibration was performed by optimizing the TO **projection dilation factor ($\chi$)** to minimize error between simulated and measured properties ($E_1, E_2, \nu_{12}, \nu_{21}$). 

The optimal value was $\chi=0.15$ (down from 0.5), which significantly improved agreement. All reported sims use this calibrated value. 

![w:900px](figures/4.6.png)

---
<!-- _class: definition -->

# Post-Fabrication Calibration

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

# Fabrication Calibration Material Properties

<div class="left">

  ![](./figures/fde/pre-post-fab-cal.png)

</div>

<div class="right">

![](./figures/fde/S3-1.png)


</div>

---

<!-- _class: two-cols -->
# Result 3: Programmed Normal-Shear Coupling in Foams

![](./figures/fde/1310_NSC_m1_compression_animation.gif)

![](./figures/fde/fig3-1.png)

---

<!-- _class: title -->
# Lithophanes

---
# VTP Simulation Details

* Based on Discrete Elastic Rods (DER) with time-parallel transport. 
* **Freezing Mechanism:** To improve performance, rod segments are "frozen" (removed from physics updates) upon self-contact. This makes simulation 2x-5x faster than real-world printing. 
* **G-Code Input:** The simulator ingests raw G-Code to create a "digital twin" of the print process. 
* **Calibration:** Simulation and rendering parameters were tuned to match photos of physical calibration prints, using "Dark Pixel Percentage" (DPP) as the metric. 

---

# Print Parameter Discovery

A bilevel optimization finds the best parameters:
1.  **Outer Loop:** Sweep raster spacing values ($\Delta s$) for each of the two layers. Found that $(\Delta s_1, \Delta s_2) = (1.5mm, 4.5mm)$ gave the best range of transmission. 
2.  **Inner Loop:** For the fixed $\Delta s$ pair, sweep VTP parameters ($V^*, H^*$) and render all 1,296 combinations to find the set that produces the most distinct grayscale values. 

This process populates the final Look-Up Table (LUT). 

---
<!-- _class: image-with-title -->
# Photo vs. Render DPP Error

![](./figures/litho/compare_grayscale_black_white_ratio_percentage.png)

<!-- notes:
- Each large square represents a different line-line spacing (\Delta s)
- Each small square represents a different V*/H* pair
- Red means the simulated image is darker than what we measured
- Blue means the simulated image is lighter than what we measured
-->
---

<!-- _class: image-with-title -->
# Compositing Strategy

![](./figures/litho/layout.png)

<!-- notes:
- This figure may look obtuse but it is substantial.
- One the left we see one V*/H* grid for a set \Delta s that has 9 unique V*/H* combinations.
- Because we use compositing, we only need to simulate these 9 single layer V*/H* combinations and then combine them in a smart way to get all 81, 2 layer V*/H* combinations.
- Furthermore, because the transmission tends to be reciprocal we can actually capture all 81 points with only 9 simulations and 45 renderings instead of 45 simulations and 45 renderings.
-->
---
<!-- _class: two-cols -->
# Empirical Validation of the Parameters

![](./figures/litho/recalibration_v3-1.png)

![alt text](image-22.png)


---
# Sim-Reality Fidelity

![](./figures/litho/render_calibration.png)

<!-- notes:
- What we see here is a physically printed sample on the LHS and the simulated and rendered sample on the RHS.
- The actual printer and the simulated printer were both fed the exact same G-Code.
- PUNCHLINE!: While there are some visual differences, for lithophanes, we actually care about perceived brightness and not the exact coiling pattern. 
- So, as long as occlusion is similar we are satisfied.
-->
---

<!-- _class: two-cols -->

# Not a One-to-One Mapping

![](./figures/litho/sampling_test.jpg)

![](./figures/litho/regional_sampling_ratio.png)
---
<!-- _class: two-cols -->
# VTP Lithophanes are Brighter

![](./figures/litho/terrier_comp-1.png)

![alt text](image-21.png)