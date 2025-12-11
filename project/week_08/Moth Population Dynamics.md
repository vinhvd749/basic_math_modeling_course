# Mathematical Modeling of Moth Population Dynamics with Resource Constraints

## Overview

A population model for moths with long cocoon periods must account for **stage structure** (eggs, caterpillars, cocoons, adults) and **limited cocoon habitat**. The model's fundamental conservation principle is the **total number of individuals in each life stage**, constrained by bottleneck resources and reproduction. **Discrete-time dynamics** are more natural here because of the distinct life stages and seasonal reproduction patterns.

## System Definition and Conservation Principles

### Essential Subsystems

The moth population is stratified into four compartments:

- **$ E(t) $**: Eggs (very short duration)
- **$ C(t) $**: Caterpillars (feeding stage, measurable duration)
- **$ P(t) $**: Pupae/Cocoons (long, fixed duration of $ \tau $ years)
- **$ A(t) $**: Adult flying moths (reproductive stage, short duration before death)


### Conservation Principle

**Number of individuals is conserved** through transitions between stages; individuals move from one stage to the next (or die) but are never created or destroyed except through birth and death processes.

At the population level:

$$
\frac{d}{dt}(\text{Total}) = \text{Births} - \text{Deaths}
$$

For a **closed system** with no immigration:

$$
E(t) + C(t) + P(t) + A(t) = \text{constant (if no net deaths)}
$$

In reality, **deaths occur at each stage**, so the total declines unless reproduction compensates.

***

## Discrete vs. Continuous Time Dynamics

### Why Discrete Time Is More Reasonable

1. **Distinct, non-overlapping generations**: Cocoon phase is $ \tau = several years (fixed) $, not a continuous gradient.
2. **Seasonal synchronization**: Moths often breed in specific seasons; reproduction is episodic.
3. **Stage-structured population**: Transitions between stages naturally occur at discrete times (end of caterpillar phase, emergence from cocoons).
4. **Data collection**: Moth populations are typically surveyed annually or seasonally, not continuously.

**Discrete-time model (difference equations) is more appropriate** than continuous differential equations.

***

## Mathematical Model Formulation

### Stage-Structured Discrete Model

Let $ n $ denote the generation number (years or breeding seasons). Track populations at the end of each time step:

**State variables:**

- $ E_n $: Eggs at generation $ n $
- $ C_n $: Caterpillars at generation $ n $
- $ P_{n,k} $: Cocoons that have been pupating for $ k $ years (where $ k = 1, 2, ···, \tau $)
- $ A_n $: Adult moths at generation $ n $


### Transition Equations

**1. Eggs produced by adults:**

$$
E_n = \lambda A_n
$$

where $ \lambda $ is the **fecundity** (eggs per adult moth).

**2. Caterpillar survival:**

$$
C_n = s_E \cdot E_n
$$

where $ s_E \in (0,1) $ is survival rate from egg to caterpillar.

**3. Pupation and cocoon constraint:**
This is the **critical bottleneck**. The number entering cocoons is limited by available slots:

$$
P_{n,1} = \min(s_C \cdot C_n, \, N_{\text{cocoon}})
$$

where:

- $ s_C $ is survival rate from caterpillar to pupation,
- $ N_{cocoon} $ is the **carrying capacity** (limited safe slots for cocoons).

Excess caterpillars that cannot pupate **die**:

$$
\text{Deaths}_n = s_C \cdot C_n - P_{n,1}
$$

**4. Cocoon aging and emergence:**
Cocoons age through $ \tau $ years. Those that complete development emerge as adults:

$$
P_{n,k+1} = P_{n,k} \quad \text{for } k = 1, \ldots, \tau-1
$$

After $ \tau $ years, cocoons emerge (with survival $ s_P $):

$$
A_n = s_P \cdot P_{n-\tau,1}
$$

**5. Adult death/reproduction cycle:**
Adults reproduce once, then die, so:

$$
A_n = \text{cohort emerging from cocoons of age } \tau
$$

### Consolidated Discrete Model

Combining the above, the **central recurrence relation** is:

$$
A_n = s_P \cdot \min\left(s_C \cdot s_E \cdot \lambda A_{n-\tau}, \, N_{\text{cocoon}} \right)
$$

This can be rewritten as:

$$
A_n = \begin{cases}
s_P s_C s_E \lambda A_{n-\tau} & \text{if } s_C s_E \lambda A_{n-\tau} \leq N_{\text{cocoon}} \\
s_P N_{\text{cocoon}} & \text{if } s_C s_E \lambda A_{n-\tau} > N_{\text{cocoon}}
\end{cases}
$$

### Model Parameters (to be specified from data)

| Parameter | Meaning | Units/Range |
| :-- | :-- | :-- |
| $ \lambda $ | Eggs per adult moth | [10–1000] |
| $ s_E $ | Egg-to-caterpillar survival | (0,1) |
| $ s_C $ | Caterpillar-to-pupation survival | (0,1) |
| $ s_P $ | Pupal survival through $ \tau $ years | (0,1) |
| $ \tau $ | Cocoon duration | Years (e.g., 2–5) |
| $ N_{cocoon} $ | Cocoon carrying capacity | Absolute number (e.g., 10^4 – 10^6) |


***

## Modeling Limited Cocoon Resources

### Rationale

Safe cocoon locations (e.g., tree bark crevices, protected soil sites) are spatially limited. This creates a **hard carrying capacity** for the pupal stage.

### Implementation

The **nonlinear bottleneck** is the `min()` function:

$$
P_{n,1} = \min(s_C \cdot C_n, \, N_{\text{cocoon}})
$$

This ensures:

- If caterpillars are few, they all pupate successfully (up to resource availability).
- If caterpillars exceed capacity, only $ N_{cocoon} $ can pupate; the rest die (density-dependent mortality).
- The cocoon stage acts as a **population bottleneck**, preventing runaway growth.

***

## Expected Behavioral Dynamics

### Three Regimes

#### **Regime 1: Resource-Limited (Steady State or Oscillation)**

If $ s_C s_E \lambda A_{n-\tau} \approx N_{cocoon} $ consistently:

$$
A_n \approx s_P N_{\text{cocoon}} = \text{constant}
$$

**Behavior**: Population stabilizes near an equilibrium where reproduction exactly balances resource constraints.

#### **Regime 2: Undershoot and Recovery**

If initially $ A_n $ is low:

- Few adults → few eggs/caterpillars → excess cocoon capacity.
- Population can grow (recruitment not limited).
- Growth continues until cocoon capacity is reached.


#### **Regime 3: Overshooting and Collapse**

If $ A_{n-\tau} $ is large:

- Many eggs/caterpillars are produced.
- Cocoon bottleneck prevents all from pupating → mass die-off.
- Delayed feedback (time lag $ \tau $) causes population oscillations.


### Qualitative Predictions

1. **Time-delayed feedback (lag $ \tau $) can produce oscillations** around equilibrium, even without intrinsic nonlinearity in survival rates.
2. **Oscillation period** is related to $ \tau $; if $ \tau = 2 $ years, oscillations typically have period $ \approx 2\tau = 4 $ years.
3. **Amplitude of oscillation** depends on reproduction rate $ s_C s_E \lambda $ and capacity $ N_{cocoon} $.
4. **Chaotic or period-doubling behavior** can emerge if parameters are in certain regimes (e.g., high fecundity and large time lag).

***

## Model Limitations and Scope

### What This Model Can Answer

- How does cocoon capacity affect population size and stability?
- What reproduction rate can be sustained given resource constraints?
- Will the population oscillate, stabilize, or crash?
- How does the time delay $ \tau $ influence dynamics?


### What This Model Cannot Address

- **Spatial heterogeneity**: Assumes cocoon slots are equally accessible; ignores patchy distribution.
- **Environmental stochasticity**: Assumes deterministic parameters; real survival rates vary yearly.
- **Food limitation**: Assumes caterpillar food is unlimited; ignores plant-herbivore dynamics.
- **Predation and disease**: Assumes all mortality is accounted for; ignores specific predators or parasites.
- **Density-dependent survival at other stages**: Currently assumes $ s_E, s_C, s_P $ are constant; could refine with density dependence.
- **Phenological mismatch**: Assumes moths synchronize perfectly; ignores asynchrony or diapause variability.


### Assumptions and Simplifications

| Assumption | Justification | Potential Error |
| :-- | :-- | :-- |
| Four discrete stages | Matches moth life cycle. | Merges continuous processes into boxes. |
| Long, fixed cocoon period $ \tau $ | Simplifies model; often true empirically. | Real $ \tau $ varies with temperature/individual. |
| Constant survival rates | Tractable; baseline model. | Survival often density-dependent or environmental. |
| All cocoon slots equivalent | Simplification for homogeneity. | Real slots vary in safety, location. |
| No migration or immigration | Closed system. | Ignores colonization or local extinction. |
| No genetic variation | Population is homogeneous. | Ignores evolution or phenotypic plasticity. |


***

## Well-Defined Mathematical Problem

### Inputs (Given or Empirically Determined)

$ \lambda, s_E, s_C, s_P, \tau, N_{cocoon}, A_0 $

### Questions (Model Can Answer)

1. **Equilibrium population**: Find $ A^* $ such that $ A_n = A^* $ for all $ n $.
2. **Stability**: Is the equilibrium stable? Does small perturbation decay or grow?
3. **Bifurcation**: For what parameter values does oscillatory behavior emerge?
4. **Long-term behavior**: Given initial $ A_0 $, what is $ \lim_{n \to \infty} A_n $?

### Analytical Insights

For the simple case where cocoon capacity is **never limiting** ($ N_{cocoon} \gg s_C s_E \lambda A $ always):

$$
A_n = R A_{n-\tau}
$$

where $ R = s_P s_C s_E \lambda $ is the **net reproduction over $ \tau $ years**.

- If $ R < 1 $: Exponential decay to extinction.
- If $ R = 1 $: Neutrally stable (any positive initial condition persists).
- If $ R > 1 $: Exponential growth (until resources become limiting).

When resources **are limiting**, the nonlinearity truncates unbounded growth and can produce stable cycles or chaos.

***

## Summary

A mathematically well-posed moth population model combines **stage structure** (reflecting biology), **discrete time** (reflecting seasonality and life cycles), and **resource constraint** (reflecting cocoon bottleneck). The model is solvable in principle given empirical parameters. Key predictions include delayed oscillations and population stability, bounded by cocoon carrying capacity. The model is intentionally simple—enough to capture essential dynamics without overwhelming realism—and acknowledges its scope and limitations clearly.

