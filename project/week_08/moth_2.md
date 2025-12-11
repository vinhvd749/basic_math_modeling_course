
# Modeling Stage-Structured Moth Population Dynamics with Delayed Density Dependence


## I. Foundational Framework: Justification of Stage-Structured Dynamics


### 1.1. Rationale for Stage Classification and the Conservation Principle

The analysis of the moth population necessitates a structured approach due to the significant biological differences between the four primary life stages: Eggs ($E$), Caterpillars ($C$), Cocoons ($K$), and Flying Moths ($M$). These stages represent ecologically distinct compartments, characterized by unique anatomical features, resource requirements, and physiological parameters.1 For instance, caterpillar consumption rates differ vastly from the fecundity output of flying moths, requiring stage-specific definitions for demographic rates such as survival, maturation, and reproduction.
This framework is formalized using a stage-structured population model, often implemented via the Lefkovitch matrix approach.2 The underlying mathematical structure of this approach is founded directly on the conservation principle, which, in an ecological context, dictates mass balance.3 Specifically, the number of individuals transitioning into any given stage at time $t+1$ must be precisely accounted for by the inflow (maturation and reproduction) and outflow (mortality and progression) from related stages at time $t$. This conservation of flow is translated into a system of coupled difference equations, where the population vector $\mathbf{N}_{t+1}$ is a function of the population vector $\mathbf{N}_t$.

### 1.2. Selection of Temporal Dynamics: The Necessity of a Discrete-Time Model

The choice between discrete and continuous time dynamics is critical for accurately reflecting the life history of the target population. The moth life cycle involves distinct, sequential stages and typically features a single, synchronous reproductive pulse per year, making it characteristic of many arthropod species with non-overlapping generations.2 For modeling such species, discrete difference equations are the appropriate mathematical tool for providing simple solutions involving these discrete age or stage classes.3
A primary structural constraint compelling the use of a discrete-time formulation is the presence of a constant, multi-year delay ($T_C$) inherent in the Cocoon stage. Incorporating a fixed time delay into continuous-time models (systems of Ordinary Differential Equations or Partial Differential Equations) transforms them into high-dimensional or infinite-dimensional functional differential equations (FDEs). While theoretically feasible, FDEs dramatically escalate the analytical complexity of the resulting model.6
Conversely, discrete difference equations handle fixed delays naturally through the introduction of lagged variables (e.g., $\mathbf{N}_{t-T_C}$). This yields a system of delay difference equations, which is a mathematically tractable and standard tool for analyzing stage-structured populations with specific maturation lags.7 The choice of discrete time simplifies the formulation and prioritization of capturing the time lag as a fundamental feature of the population dynamics.
Moreover, the incorporation of strong, non-linear density dependence (required to model the resource bottleneck) introduces important qualitative differences in the resulting dynamics. Discrete-time models incorporating density dependence, such as those exhibiting short-lived adult stages, are historically significant for unveiling complex phenomena such as period doubling and chaotic dynamics, which are often fundamentally different from the stabilizing dynamics observed in their continuous-time counterparts.5 By adopting a discrete framework, the potential for these ecologically relevant, complex fluctuations is prioritized.

## II. Stage Variables and Baseline Density-Independent Dynamics


### 2.1. Defining the State Vector and Dimensionality
The specification of the state vector must account for the multi-year duration of the cocoon stage, $T_C$. Since individuals entering the cocoon phase at time $t$ do not emerge until time $t+T_C$, treating the cocoon as a single compartment ($K_t$) fails to adhere to the conservation principle, as it loses track of cohort age within the delay. This fixed delay necessitates the segmentation of the cocoon stage into $T_C$ distinct sequential sub-stages or cohorts: $K_t^{(1)}, K_t^{(2)}, \dots, K_t^{(T_C)}$.10
The complete population state vector, $\mathbf{N}_t$, at time $t$ is therefore defined by the population density in each stage and sub-stage:

$$\mathbf{N}_t =^T$$

The total dimensionality of the system is $D = 3 + T_C$.
A minimal set of biological parameters must be specified for the model to be solvable: $f$ (Net Fecundity rate), $\sigma_E$ (Egg survival), $\sigma_C$ (Caterpillar survival), $\sigma_M$ (Moth survival), $\sigma_K$ (Cocoon internal survival), $T_C$ (Cocoon Delay Length in years), and $K_{slot}$ (Cocoon resource capacity).

### 2.2. The Structure of the Delay-Difference System (Density-Independent Baseline)

The baseline model describes the linear flow between stages in the absence of density dependence, using fixed survival rates. This serves as the foundation upon which the resource limitation constraint will be imposed.
The system of difference equations describing the conservation of individuals between time $t$ and $t+1$ is defined as follows:
Eggs (Recruitment): The number of eggs at $t+1$ is determined solely by the reproductive output of the flying moths at time $t$.

$$E_{t+1} = f M_t$$
Caterpillars (Maturation from Eggs): The number of caterpillars at $t+1$ is determined by the survival of eggs from time $t$.

$$C_{t+1} = \sigma_E E_t$$
Cocoon Entry (Year 1, Maturation from Caterpillars):

$$K_{t+1}^{(1)} = \sigma_C C_t$$
Cocoon Progression (Years 1 to $T_C-1$): Individuals progress through the sub-stages with a constant internal survival rate $\sigma_K$.

$$K_{t+1}^{(i+1)} = \sigma_K K_t^{(i)} \quad \text{for } i=1, \dots, T_C-1$$
Moth Emergence and Survival (The Non-linear Coupling Point): Moths at $t+1$ are derived from the survival of existing moths, $\sigma_M M_t$, and the successful emergence of the oldest cocoon cohort, $K_t^{(T_C)}$.

$$M_{t+1} = \sigma_M M_t + \sigma_{K, \text{emerge}} K_t^{(T_C)}$$
In this baseline formulation, $\sigma_{K, \text{emerge}}$ represents the maximum potential emergence survival rate ($\sigma_{K}^*$). The significance of this baseline model is that it defines the maximum possible geometric growth rate, $\lambda$, which corresponds to the dominant eigenvalue of the associated $(T_C+3) \times (T_C+3)$ projection matrix.2 Population persistence requires $\lambda > 1$ in the density-independent scenario.

## III. The Conservation Principle and Conserved Quantities

The conservation principle applies at two distinct levels in this dynamical system: the strict conservation of fixed invariants, and the proportional conservation of system structure during dynamic change.

### 3.1. Strict Invariants: Environmental and Structural Conservation
A strictly conserved quantity is one whose value remains constant over time, regardless of population fluctuations. In this context, the primary strict invariant is the environmental constraint:
Conserved Environmental Quantity ($K_{slot}$): The number of feasible slots that are safe enough throughout the years for cocoons is specified as a fixed capacity, $K_{slot}$. This parameter represents an external, fixed resource limit and is structurally invariant to the internal population dynamics. Its definition as a "limited number of feasible slots" confirms that its value is conserved unless external environmental factors (e.g., habitat loss or gain) are introduced, which is outside the scope of this initial formulation. This invariant serves as the critical parameter driving the density-dependent feedback mechanism.
Population Invariants (Equilibrium): The total population vector $\mathbf{N}_t$ is generally not conserved during periods of growth or decline ($\lambda \neq 1$). The conservation principle only mandates a constant total population size if the system achieves a steady-state equilibrium, $\mathbf{N}^*$, where $\mathbf{N}_{t+1} = \mathbf{N}_t$. At this point, the inflow from reproduction exactly balances the outflow from mortality across all stages, resulting in a conserved magnitude of population abundance.

### 3.2. Dynamic Proportional Conservation: Stable Stage Distribution (SSD) and Reproductive Value (RV)

In a system that has not reached equilibrium, the total population size is changing, but the internal structure of the population tends toward a constant proportion. These are known as pseudo-conserved or dynamically conserved quantities:
Stable Stage Distribution (SSD): If the population grows or declines geometrically (as predicted by the linear baseline model), the proportion of individuals within each stage or sub-stage asymptotically achieves a fixed ratio, defined by the right eigenvector corresponding to the dominant eigenvalue, $\lambda$.2 This proportion, the SSD, is a conserved feature of the internal population structure even as the total population magnitude changes. The long delay $T_C$ will significantly influence the SSD, guaranteeing that a large fraction of the total population vector $\mathbf{N}_t$ resides within the $T_C$ cocoon cohorts, especially if the internal cocoon survival rate $\sigma_K$ is high. Understanding this structure is crucial for management, as a large proportion of individuals are temporally removed from the active reproductive cycle.
Reproductive Value (RV): The left eigenvector associated with $\lambda$ defines the Reproductive Value (RV), quantifying the proportional contribution of an individual in each stage to the future growth of the population.11 The RV is higher for stages that are closer to reproduction. Because the sub-stage $K^{(T_C)}$ is the final stage before emergence into the reproductive adult $M$ stage, its reproductive value relative to the early cocoon stage $K^{(1)}$ will be disproportionately high. This conservation of relative value is highly instructive, indicating that the proportional sensitivity of the population growth rate ($\lambda$) to changes in the survival of the final cocoon stage is expected to be maximal (high elasticity).11

## IV. Modeling Density Dependence and Resource Limitation

The integration of the limited resource $K_{slot}$ requires introducing a non-linearity into the system, specifically targeting the transition where competition for safe slots occurs.

### 4.1. Pinpointing the Bottleneck and Mechanism of Density Dependence

The resource constraint—the limited number of feasible slots—is intrinsically linked to the successful survival and emergence of the cohort $K_t^{(T_C)}$. If the cohort size $K_t^{(T_C)}$ substantially exceeds $K_{slot}$, survival success must decline. The density dependence is thus localized to the final transition probability:

$$\sigma_{K, \text{emerge}} \rightarrow S_{DD}(K_t^{(T_C)})$$

The number of successful emergent adults is $M_{\text{emergent}, t+1} = K_t^{(T_C)} \cdot S_{DD}(K_t^{(T_C)} | K_{slot})$. The input density $N_{K, \text{input}}$ competing for the resource $K_{slot}$ is precisely the size of the final cocoon cohort, $K_t^{(T_C)}$.

### 4.2. Justification and Selection of the Ricker Density-Dependent Function

For discrete-time population models, the standard choices for density-dependent regulation are the Ricker and Beverton-Holt (BH) functions.4 The BH model is generally stabilizing, driving the population asymptotically towards a carrying capacity. The Ricker model, by contrast, is known for its potential to generate overcompensatory dynamics, where high population density leads to recruitment levels far below the carrying capacity.9
Given that the resource is defined as a limited number of safe slots, it is ecologically plausible that severe over-crowding in the cocoon phase could lead to catastrophic failure (e.g., infrastructure collapse, mass disease, or intense predator aggregation), resulting in high non-linear mortality. This high-density-induced crash suggests an overcompensatory mechanism is necessary to capture the ecological risk associated with the bottleneck.
The Ricker function is structurally capable of modeling this overcompensation and is known to produce complex dynamics, including period doubling and chaos, especially in systems with strong fecundity and discrete generations.5 By choosing the Ricker kernel, the model captures the potential for strong destabilization arising from the interaction between the fixed, critical bottleneck $K_{slot}$ and the inherent time delay $T_C$.
The density-dependent survival function $S_{DD}$ for emergence is formulated based on the Ricker structure. Let $\sigma_{K}^*$ be the maximum survival rate for emergence. The non-linear survival factor is:

$$S_{DD}(K_t^{(T_C)}) = \sigma_{K}^* \cdot \exp \left( - \alpha \frac{K_t^{(T_C)}}{K_{slot}} \right)$$

where $\alpha > 0$ is a fitted parameter that controls the intensity of density dependence relative to the capacity $K_{slot}$.

4.3. The Final Coupled System of Non-Linear Delay Difference Equations

Integrating the density dependence into Equation (5) yields the complete, non-linear stage-structured delay difference model:
$E_{t+1} = f M_t$
$C_{t+1} = \sigma_E E_t$
$K_{t+1}^{(1)} = \sigma_C C_t$
$K_{t+1}^{(i+1)} = \sigma_K K_t^{(i)} \quad \text{for } i=1, \dots, T_C-1$
$$M_{t+1} = \sigma_M M_t + K_t^{(T_C)} \cdot \sigma_{K}^* \exp \left( - \alpha \frac{K_t^{(T_C)}}{K_{slot}} \right)$$
This system is inherently complex due to the structural time delay. If one recursively substitutes the upstream linear equations into Equation (5), it becomes apparent that the population size of flying moths, $M_{t+1}$, is non-linearly dependent on the population of moths $M_{t-T_C}$. This confirms a high-dimensional, non-linear system coupled by a fixed structural time delay $T_C$.

## V. Model Properties and Expected Temporal Behavior

Analyzing the derived system requires examining conditions for persistence and predicting how the combined effects of density dependence and delay will shape the long-term temporal dynamics.

### 5.1. Conditions for Persistence and Equilibrium Analysis

The fundamental condition for the population's long-term persistence is defined by the density-independent Net Reproductive Rate, $R_0$. This rate represents the average number of offspring an individual produces over its lifetime, assuming maximal survival rates (i.e., assuming $K_{slot}$ is large enough that $S_{DD} \approx \sigma_{K}^*$).
$$R_0 = f \cdot \sigma_E \cdot \sigma_C \cdot (\sigma_K)^{T_C - 1} \cdot \sigma_{K}^*$$
If $R_0 < 1$, the population cannot replace itself in the long run, and the only globally stable state is the Trivial Equilibrium ($\mathbf{N}^* = 0$), leading to extinction. If $R_0 > 1$, the population possesses the intrinsic capacity for growth, and density dependence must come into effect to regulate the population size. In this case, a positive, non-trivial equilibrium $\mathbf{N}^*$ exists. At $\mathbf{N}^*$, the population stabilizes, and the effective long-term growth rate $\lambda$ is precisely unity, enforced by the density-dependent survival term $S_{DD}$ diminishing to balance reproduction and mortality.

### 5.2. Predicted Dynamical Outcomes: The Role of Delay in Destabilization

The presence of both strong non-linearity (Ricker kernel, controlled by $\alpha$) and a fixed time delay ($T_C$) means the stability of the non-trivial equilibrium $\mathbf{N}^*$ cannot be assumed. Time delays, even when distributed (as opposed to fixed), are known powerful destabilizing factors in discrete population models.7
The long delay $T_C$ creates a destabilizing feedback loop. If the population overshoots $K_{slot}$ at time $t$, the resulting high mortality is applied to the cohort $T_C$ years later. This delay prevents the population from adjusting instantaneously to the density pressures, causing the system to overcorrect.
The system's behavior depends critically on the magnitude of the intrinsic growth rate, which is correlated with $R_0$ and the intensity of density dependence, $\alpha$.
Low $R_0$ (Stable Convergence): If the net reproductive rate $R_0$ is low (close to 1), the resulting population equilibrium $\mathbf{N}^*$ is generally locally asymptotically stable, leading to a steady convergence to the carrying capacity determined by $K_{slot}$.
High $R_0$ and Strong $\alpha$ (Oscillatory Dynamics): As $R_0$ or $\alpha$ increase beyond a critical threshold, the positive equilibrium $\mathbf{N}^*$ becomes unstable. This transition often occurs through a period-doubling bifurcation or, in the high-dimensional context, potentially a Neimark–Sacker bifurcation, leading to sustained periodic oscillations.4 The population will exhibit cycles (e.g., period 2, 4, or 8), where population peaks in one stage cause crashes in subsequent generations, only to rebound later.
Intensification by $T_C$: The presence of a long structural delay $T_C$ fundamentally intensifies this destabilization. A system with a large $T_C$ will exhibit complex, oscillatory, or even chaotic dynamics at a lower intrinsic growth rate $R_0$ compared to an equivalent system with a short delay. This phenomenon is a direct consequence of the long lag time between the cause of density dependence (high $C_{t-T_C}$) and its effect (low $M_{t+1}$). The structural delay thus makes this moth population inherently vulnerable to cyclical fluctuations.

### 5.3. Theoretical Contrast: Limitations of Fixed Delay Assumption

The model formulated utilizes a fixed delay, equivalent to assuming a Dirac kernel (zero variance in maturation time). While this provides mathematical tractability, it represents a potentially worst-case scenario regarding population stability. Empirical studies examining discrete population models show that introducing variance in the maturation time (a distributed delay, rather than a fixed one) tends to stabilize population dynamics, leading to higher population levels and a decreased risk of extinction.8
By assuming a perfectly constant $T_C$, the model maximizes the synchronicity of the cohort structure. If the birth pulse is strong, the entire cohort hits the bottleneck $K_{slot}$ simultaneously $T_C$ years later. Any major overshoot of $K_{slot}$ results in maximal density-dependent mortality, generating a synchronous crash that propagates through the system. Consequently, while the model is deterministic, its fixed delay structure makes the resulting dynamics highly sensitive to parameter fluctuations and environmental shocks.

## VI. Model Formulation Summary and Specification


### 6.1. Comprehensive Summary of Model Components

The final mathematical structure is a Non-Linear Stage-Structured Delay Difference System characterized by:
Component
Description
Model Type
Stage-Structured Delay Difference System
Stage Vector Dimension
$D = T_C + 3$
Conservation Principle
Implemented via difference equations describing mass balance (inflow/outflow) across $D$ stages
Environmental Constraint
Fixed capacity $K_{slot}$ (Strict Environmental Invariant)
Time Delay Mechanism
Cohort segmentation $K_t^{(1)}$ through $K_t^{(T_C)}$ enforcing the $T_C$ year lag
Non-Linear Kernel
Ricker survival function $S_{DD}$ applied to $K_t^{(T_C)} \rightarrow M_{t+1}$ transition
Dynamical Behavior
Expected potential for periodic or chaotic dynamics due to $T_C$ and Ricker overcompensation


### 6.2. Specified Input Data Required for Model Solvability

To transform this theoretical formulation into a predictive, solvable tool, specific empirical data must be acquired for each parameter.
Model State Variables, Dimensions, and Input Data
Category
Symbol / Variable
Definition
Required Input Data/Source
State Vector Dimension
$D$
$3 + T_C$ (Stages: E, C, $K^{(1)} \dots K^{(T_C)}$, M)
Field measurement of the constant cocoon duration $T_C$ (years).
Fixed Delay
$T_C$
Fixed duration of the cocoon stage in years.
Empirical field measurement of mean development time; assumes variance approaches zero.
Cocoon Capacity
$K_{slot}$
Maximum number of safe slots available; the capacity limit for emergence.
Habitat analysis, estimation of predator density, or inverse parameter fitting from observed population ceiling.
Net Fecundity Rate
$f$
Average eggs laid per flying moth per year.
Laboratory or field enclosure study data.
Density-Independent Survival
$\sigma_E, \sigma_C, \sigma_M, \sigma_K^*$
Maximum survival fractions for respective stages.
Stage-specific survival studies conducted under optimal, low-density conditions.
Density Dependence Parameter
$\alpha$
Intensity of density-dependent mortality (Ricker coefficient).
Parameter fitted to empirical data relating $K_t^{(T_C)}$ density to emergence success rate.


### 6.3. Constraints and Limitations of the Deterministic Formulation

In adherence to the modeling guidelines, this formulation prioritizes a simple, mathematically well-posed system. However, its deterministic nature imposes specific limitations [Guideline].
The model does not incorporate stochasticity. It provides only the mean dynamics, ignoring the inherent demographic stochasticity (randomness in individual births and deaths) and environmental stochasticity (random fluctuations in parameters like $f, \sigma_j$, or $K_{slot}$).6 This limitation is particularly critical because the density-dependent bottleneck at $K_{slot}$ creates a demographic vulnerability. If $K_{slot}$ is small, the population may face a severe bottleneck where demographic stochasticity can lead to accidental extinction, even if the deterministic equilibrium $\mathbf{N}^*$ is positive.6
Furthermore, the model assumes that all hyper-parameters, including the survival rates and capacity $K_{slot}$, are time-invariant.14 This prevents the model from accurately tracking or predicting responses to gradual environmental changes (e.g., habitat quality degradation reducing $K_{slot}$) or evolutionary adaptations affecting life history traits.
This model is primarily suited for answering fundamental questions regarding population persistence, the stability of the density-dependent equilibrium under a fixed constraint, and, most importantly, the specific role of the long cocoon delay $T_C$ in inducing non-linear, potentially complex, temporal cycles.

### VI. Conclusions

The population dynamics of the stage-structured moth population are best described by a non-linear system of delay difference equations. The strict adherence to the conservation principle necessitates a $D = T_C + 3$ dimensional stage vector to track the multi-year cocoon period as sequential cohorts, thereby correctly enforcing the time delay $T_C$ within the system flow. The crucial resource limitation ($K_{slot}$), a conserved environmental quantity, is modeled through a Ricker density-dependent survival function applied to the final cocoon sub-stage ($K_t^{(T_C)}$).
The key analytical outcome predicted by this structure is that the structural time delay $T_C$, coupled with the overcompensatory nature of the Ricker kernel, will act as a strong destabilizing force. Population growth rates exceeding a critical threshold ($R_0$) are likely to lead to the loss of stability of the positive equilibrium, resulting in sustained periodic oscillations or complex, potentially chaotic, dynamics.
This framework provides a robust foundation for stability analysis, elasticity analysis to identify critical life stages for management 12, and understanding the relationship between the intrinsic growth capacity of the moth and the environmental limitations imposed by the cocoon bottleneck.
Works cited
Resource Competition in Stage-structured Populations, accessed November 14, 2025, http://tomrevilla.sdf.org/files/revilla-jtb00.pdf
An Introduction to Discrete-time Structured Population Models - UCF College of Sciences, accessed November 14, 2025, https://sciences.ucf.edu/math/cbms/wp-content/uploads/sites/36/2022/05/Lecture-3-Discrete-time-Structured-Population-Models.pdf
Modeling Population Dynamics - Colorado State University, accessed November 14, 2025, https://sites.warnercnr.colostate.edu/wp-content/uploads/sites/73/2017/06/chapter.pdf
Full article: Technique to derive discrete population models with delayed growth, accessed November 14, 2025, https://www.tandfonline.com/doi/full/10.1080/17513758.2023.2244987
Density Dependence and Single-Species Population Dynamics - Ecology - Oxford Bibliographies, accessed November 14, 2025, https://www.oxfordbibliographies.com/abstract/document/obo-9780199830060/obo-9780199830060-0155.xml
Comparative study between discrete and continuum models for the evolution of competing phenotype-structured cell populations in dynamical environments | Phys. Rev. E - Physical Review Link Manager, accessed November 14, 2025, https://link.aps.org/doi/10.1103/PhysRevE.102.042404
Stability analysis of a general discrete-time population model involving delay and Allee effects - ResearchGate, accessed November 14, 2025, https://www.researchgate.net/publication/233985361_Stability_analysis_of_a_general_discrete-time_population_model_involving_delay_and_Allee_effects
Derivation and dynamics of discrete population models with distributed delay in reproduction - PubMed, accessed November 14, 2025, https://pubmed.ncbi.nlm.nih.gov/39147015/
Population Viability Analyses for Populations - Department of Mathematical Sciences, accessed November 14, 2025, https://math.montana.edu/grad_students/writing-projects/2007/07taylor.pdf
Stage-structured matrix models for organisms with non-geometric development times - Southern Research Station, accessed November 14, 2025, https://www.srs.fs.usda.gov/pubs/ja/ja_birt001.pdf
Matrix-based approaches to the analysis of single populations., accessed November 14, 2025, https://www.uwyo.edu/dbmcd/popecol/feblects/lect11.html
11 Matrix population modelling | BB512 - Population Biology and Evolution, accessed November 14, 2025, https://jonesor.github.io/BB512_Book/matrix-population-modelling.html
A Review of Multi‐Compartment Infectious Disease Models - PMC - PubMed Central, accessed November 14, 2025, https://pmc.ncbi.nlm.nih.gov/articles/PMC7436714/
Limits of Compartmental Models and New Opportunities for Machine Learning: A Case Study to Forecast the Second Wave of COVID-19 Hospitalizations in Lombardy, Italy - MDPI, accessed November 14, 2025, https://www.mdpi.com/2227-9709/8/3/57
