# Exercise 8: Continuum Models
**TAU02E**: Tomi Maijala, Vinh Van

# Problem 1: Estimate the Age of the Earth Using Buffon's Cannonball Experiment

A simple mathematical model for Earth's cooling, inspired by Comte de Buffon's cannonball experiments, applies heat transfer principles—specifically [Newton's Law of Cooling](https://en.wikipedia.org/wiki/Newton%27s_law_of_cooling) or the **heat conduction equation**—to relate the cooling time to the sphere's radius. This model shows the Earth must be much older than 6000 years if it began as a red-hot ball, but relies on major simplifications and assumptions that influence its accuracy.

## Model Setup: Cooling of a Sphere

### Physical System

- **Essential subsystem**: Spherical object (Earth or cannonball), initially at high temperature, cooling to ambient.
- **Relevant conservation principle**: Conservation of energy (heat lost equals decrease in internal energy).
- **Constitutive relationships**: Thermal conductivity, heat capacity, Newton's Law of Cooling.


### Assumptions and Simplifications

1. **Earth/Cannonball is a perfect sphere.**
2. **Uniform initial temperature throughout the sphere.**
3. **Surrounded by an infinite medium at constant temperature (the environment).**
4. **Constant material properties (thermal conductivity, heat capacity, density).**
5. **Heat transfer occurs only by conduction (no convection or radiation considered).**
6. **No internal heat sources (like radioactive decay).**
7. **Neglects phase changes and chemical reactions.**
8. **Surface temperature adjusts instantly to the environment ("lumped capacitance" approximation).**

## Mathematical Formulation

### 1. Lumped Capacitance Model (if Biot number $ Bi < 0.1 $)

This assumes the temperature inside the sphere is uniform at all times (which is valid for small spheres or high conductivity materials, like a cannonball).:

$$
\frac{dT}{dt} = -\frac{hA}{\rho V c_p}(T - T_{\text{env}})
$$

where:

- $ T $: temperature of sphere at time $ t $,
- $ T_{env} $: ambient temperature,
- $ h $: heat transfer coefficient,
- $ A = 4\pi R^2 $: surface area,
- $ V = \frac{4}{3}\pi R^3 $: volume,
- $ \rho $: density,
- $ c_p $: specific heat capacity,
- $ R $: radius.

**Solution:**

$$
T(t) = T_{\text{env}} + (T_0 - T_{\text{env}}) \exp\left(-\frac{hA}{\rho V c_p}t\right)
$$

**Cooling Time:**
The time to cool from $ T_0 $ to $ T_1 $:

$$
t = -\frac{\rho V c_p}{hA} \ln\left( \frac{T_1 - T_{\text{env}}}{T_0 - T_{\text{env}}} \right)
$$

Substituting:

- $ V / A = R/3 $, so

$$
t = -\frac{\rho c_p R}{3h} \ln\left( \frac{T_1 - T_{\text{env}}}{T_0 - T_{\text{env}}} \right)
$$

**Key Relationship:**
**Cooling time is proportional to the radius $ R $ of the sphere.**

This is a good approximation for small spheres or high conductivity materials. In his experiments, [Buffon used this](https://www.sciencedirect.com/science/article/pii/S1631071317300731) to estimate cooling times of cannonballs and extrapolated to Earth. Which is probrlematic since Earth is much larger and rocks have lower conductivity than metals.

### 2. Heat Conduction Model (for large bodies like Earth)

For **large spheres**, where temperature inside may not be uniform, use the radial heat conduction equation:

$$
\frac{\partial T}{\partial t} = \alpha \left( \frac{1}{r^2} \frac{\partial}{\partial r} \left( r^2 \frac{\partial T}{\partial r} \right) \right)
$$

where $ \alpha = \frac{k}{\rho c_p} $ is thermal diffusivity, $ k $ is conductivity.

**Characteristic Cooling Time:** (using Fourier number)

$$
t_c \sim \frac{R^2}{\alpha}
$$

**Key Relationship:**
**Cooling time increases with the square of the radius $ R^2 $.**

## Applying Buffon's Experiment

Buffon measured cooling times of cannonballs of different radiuses, then extrapolated to Earth's much larger radius. Using equations above:

- For small balls/lumped model: $ t \propto R $
- For large spheres/conduction: $ t \propto R^2 $

Thus, if a cannonball (e.g., $ R = 0.1 $ m) cools in hours, Earth ($ R \approx 6.4 \times 10^6 $ m) would cool in **many thousands or millions of years**, depending on which scaling regime is appropriate.

## Key Model Assumptions, Limitations, and Sources of Error

- **Uniform temperature assumption** fails for large bodies (Earth has temperature gradients).
- **Ignoring internal heat generation** (Earth’s radioactive decay adds heat).
- **Constant properties**—structure and composition vary inside Earth.
- **Heat transfer coefficient ($ h $) uncertainty**—depends on planetary surroundings, e.g., vacuum of space vs. air.
- **Boundary effects**—Earth doesn’t cool only by surface transfer, but via complex atmosphere.
- **Empirical Fitting**—properties like $ h $, $ k $, and real initial conditions often require experiments/cloud assumptions.


## Conclusion

A self-consistent, solvable mathematical model for Earth's cooling can be built by starting with heat transfer equations and scaling relationships learned from Buffon's cannonball experiments. The core modeling challenge is realizing that **cooling time relates strongly (and nonlinearly) to sphere radius and material properties**. While simple models indicate Earth must be far older than 6000 years, complexity and approximation mean every result is conditional on the assumptions and experimental calibration.

