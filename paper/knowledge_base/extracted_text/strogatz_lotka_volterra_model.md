# Extracted text: Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf

Source path: /Users/taku9rii/Desktop/paper/sources/Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf

Pages: 9



## Page 1

156 PHASE PLANE
Hyperbolic Fixed Points, Topological Equivalence, and 
Structural Stability
If Re ( M ) v 0 for both eigenvalues, the fixed point is often called hyperbolic. (This 
is an unfortunate name—it sounds like it should mean “saddle point”—but it has 
become standard. ) H yperbolic fixed points are sturdy; their stability type is unaf -
fected by small nonlinear terms. Nonhyperbolic fixed points are the fragile ones.
We’ve already seen a simple instance of hyperbolicity in the context of vector 
fields on the line. In Section 2.4 we saw that the stability of a fixed point was 
accurately predicted by the linearization, as long as fx′(* ) .v0  Th
 is condition is 
the ex
act analog of Re ( M ) v 0.
These ideas also generalize neatly to higher-order systems. A fixed point of an 
nth-order system is hyperbolic if all the eigenvalues of the linearization lie off the 
imaginary axis, i.e., Re ( Mi ) v 0 for i  1 ,  ..., n. The important Hartman-Grobman 
theorem states that the local phase portrait near a hyperbolic fixed point is “topo-
logically equivalent” to the phase portrait of the linearization; in particular, the 
stability type of the fixed poin t is f aithfully captured by the linearization. Here 
topologically equivalent means that there is a homeomorphism (a continuous defor-
mation with a continuous inverse) that maps one local phase portrait onto the 
other, such that trajectories map onto trajectories and the sense of time (the direc-
tion of the arrows) is preserved.
Intuitively, two phase portraits are topologically equivalent if one is a distorted ver-
sion of the other. Bending and warping are allowed, but not ripping, so closed orbits 
must remain closed, trajectories connecting saddle points must not be broken, etc.
Hyperbolic fixed points also illustrate the important general notion of struc-
tural stability. A phase portrait is structurally  stable i f  i t s  t o p o l o g y  c a n n o t  b e  
changed by an arbitrarily small perturbation to the vector field. For instance, the 
phase portrait of a saddle point is structurally stable, but that of a center is not: 
an arbitrarily small amount of damping converts the center to a spiral.
6.4 Rabbits versus Sheep
In the next few sections we’ll consider some simple examples of phase plane anal-
ysis. We begin with the classic Lotka-Volterra model of competition between two 
species, here imagined to be rabbits and sheep. Suppose that both species are 
competing for the same food supply (grass) and the amount available is limited. 
Furthermore, ignore all other complications, like predators, seasonal effects, and 
other sources of food. Then there are two main effects we should consider:
1. Each species would grow to its carrying capacity in the absence of the 
other. This can be modeled by assuming logistic growth for each spe-
cies (recall Section 2.3). Rabbits have a legendary ability to repro-
duce, so perhaps we should assign them a higher intrinsic growth rate.
Strogatz-CROPPED2.pdf   170 5/23/2014   8:40:09 AM



## Page 2

1576.4 RABBITS VERSUS SHEEP
2. When rabbits and sheep encounter each other, trouble starts. 
Sometimes the rabbit gets to eat, but more usually the sheep nudges the 
rabbit aside and starts nibbling (on the grass, that is). We’ll assume that 
these conflicts occur at a rate proportional to the size of each popula-
tion. (If there were twice as many sheep, the odds of a rabbit encoun-
tering a sheep would be twice as great.) Furthermore, we assume that 
the conflicts reduce the growth rate for each species, but the effect is 
more severe for the rabbits.
A specific model that incorporates these assumptions is


xx x y
yy
x y
=− −
=− −
()
()
3
2
2
where
x ( t )  popu
lation of rabbits,
y ( t )  population of sheep
and x, y p 0. The coefficients ha ve been chosen to reflect this scenario, but are 
otherwise arbitrary. In the exercises, you’ll be asked to study what happens if the 
coefficients are changed.
To find the fixed points for the system, we solve x 0  and y 0  simultane-
ous
ly. Four fixed points are obtained: (0, 0), (0, 2), (3, 0), and (1, 1). To classify them, 
we compute the Jacobian:
A xy x
yx y
x
x
x
y
y
x
y
y
=
⎛
⎝
⎜⎜
⎜
⎜⎜
⎞
⎠
⎟⎟
⎟
⎟⎟
= −− −
−− −
⎛
⎝
⎜
∂
∂
∂
∂
∂
∂
∂
∂


32 2 2
22⎜⎜⎜⎜
⎞
⎠
⎟⎟
⎟⎟.
Now consider the four fixed points in turn:
(,) : .00 30
02Then A=
⎛
⎝
⎜⎜
⎜⎜
⎞
⎠
⎟⎟
⎟⎟
Th
e eigenvalues are M  3, 2 s o (0, 0) is an unstable  node. Trajectories leave 
the origin parallel to the eigenvector for M  2, i.e. tangential 
to v  (0, 1), which spans the y-axis. (Recall the general rule: at 
a node, trajectories are tangential to the slow eigendirection, 
which is the eigendirection with the smallest |M|.) Thus, the phase 
portrait near (0, 0) looks like Figure 6.4.1.
(,) : .0 10
222 Then A= −
−−
⎛
⎝
⎜⎜
⎜⎜
⎞
⎠
⎟⎟
⎟⎟
y
x
Figure 6.4.1
Strogatz-CROPPED2.pdf   171 5/23/2014   8:40:09 AM



## Page 3

158 PHASE PLANE
This matrix has eigenvalues M  1, 2 ,  a s  c a n  b e  s e e n  f r o m  
inspection, since the matrix is triangular. Hence the fixed point 
is a stable node.  Trajectories approach along the eigendirec-
tion associated with M  1; you can check that this direction 
is spanned by v  (l, 2). Figure 6.4.2 shows the phase portrait 
near the fixed point (0, 2).
(3, 0): Then A=−−
−
⎛
⎝
⎜⎜
⎜⎜
⎞
⎠
⎟⎟
⎟⎟
36
01  and M 3, 1.
Th
is is also a stable node. The trajectories approach along 
the slow eigendirection spanned by v   (3, 1), as shown in 
Figure 6.4.3.
(1, 1): Then A=−−
−−
⎛
⎝
⎜⎜
⎜⎜
⎞
⎠
⎟⎟
⎟⎟
12
11 , which has U  2, %  l, an
 d 
M=−±12 .
Hence this is a saddle poi nt. As you can check, the phase por-
trait near (1, 1) is as shown in Figure 6.4.4.
Combining Figures 6.4.1–6.4.4, we get Figure 6.4.5, which 
already conveys a good sense of the entire phase portrait. 
Furthermore, notice that the x and y axes contain straight-line 
trajectories, since x 0  when x  0, and y 0  whe n y  0.
Now we u
se common sense to fill in the rest 
of the phase portrait (Figure 6.4.6). For example, 
s o m e  o f  t h e  t r a j e c t o r i e s  s t a r t i n g  n e a r  t h e  o r i g i n  
m u s t  g o  t o  t h e  s t a b l e  n o d e  o n  t h e  x-axis, while 
o t h e r s  m u s t  g o  t o  t h e  s t a b l e  n o d e  o n  t h e  y-axis. 
In between, there must be a special trajectory that 
can’t decide which way to turn, and so it dives into 
the saddle point. This trajectory is part of the sta-
ble manifold of the saddle, drawn with a heavy line 
in Figure 6.4.6.
The other branch of the stable manifold con-
sists of a trajectory coming in “from infinity.” A 
computer-generated phase portrait (Figure 6.4.7) 
confirms our sketch.
y
x
Figure 6.4.2
y
x
Figure 6.4.3
y
x
Figure 6.4.4
y
x
Figure 6.4.5
y
x
stable
manifold
Figure 6.4.6
Strogatz-CROPPED2.pdf   172 5/23/2014   8:40:09 AM



## Page 4

1596.4 RABBITS VERSUS SHEEP
sheep
rabbits
2
1
12 3
Figure 6.4.7
The phase portrait has an interesting biological interpretation. It shows that 
one species generally drives the other to extinction. Trajectories starting below the 
stable manifold lead to eventual extinction of the sheep, while those starting above 
lead to eventual extinction of the rabbits. This dichotomy occurs in other mod-
els of competition and has led biologists to formulate the principle of competitive 
exclusion, which states that two species competing for the same limited resource 
typically cannot coexist. See Pianka (1981) for a biological discussion, and Pielou 
(1969), Edelstein-Keshet (1988), or Murray (2002) for additional references and 
analysis.
Our example also illustrates some general mathematical concepts. Given an 
attracting fixed point x*, we define its basin of attraction to be the set of initial 
conditions x
0 such that x ( t ) l x* as t l d. For instance, the basin of attraction 
for the node at (3, 0) consists of all the points lying below the stable manifold of the 
saddle. This basin is shown as the shaded region in Figure 6.4.8.
sheep
rabbits
basin boundary =
basin for (3, 0)
stable manifold of saddle
32 1
1
2
Figure 6.4.8
Because the stable manifold separates the basins for the two nodes, it is called 
the basin boundary. For the same reason, the two trajectories that comprise the 
Strogatz-CROPPED2.pdf   173 5/23/2014   8:40:09 AM



## Page 5

160 PHASE PLANE
stable manifold are traditionally called separatrices. Basins and their boundaries 
are important because they partition the phase space into regions of different long-
term behavior.
6.5 Conservative Systems
Newton’s law F  ma is the source of many important second-order systems. For 
example, consider a particle of mass m moving along the x-axis, subject to a non-
linear force F ( x ). Then the equation of motion is
mx F x= () .
Notice that we are assuming that F is in dependent of both x  and t; hence there is 
no da
mping or friction of any kind, and there is no time-dependent driving force.
Under these assumptions, we can show that energy is conserved, as follows. Let 
V ( x ) denote the potential energy, defined by F  ( x )  dV / dx. Then
mx dV
dx
+= 0. (1)
No
w comes a trick worth remembering: multiply both sides by x  and notice that 
the l
eft-hand side becomes an exact time-derivative!
mxx dV
dx x d
dt mx V x   += ⇒ + ⎡⎣⎢ ⎤⎦⎥=00 1
2
2 ()
where we’ve used the chain rule
d
dtVx t dV
dx
dx
dt(( ) ) 
in reverse. Hence, for a given solution x ( t ), t he total energy
Em x V x=+1
2
2 ()
is constant as a function of time. The energy is often called a conserved quantity, 
a con
stant of motion, or a first integral. Systems for which a conserved quantity 
exists are called conservative systems.
Let’s be a bit more general and precise. Given a system xf x () , a cons erved 
qua
ntity is a real-valued continuous function E(x) that is constant on trajectories, 
i.e. dE / dt  0. To avoid trivial examples, we also require that E (x) be nonconstant 
on every open set. Otherwise a constant function like E (x) w 0 would qualify as a 
conserved quantity for every system, and so every system would be conservative! 
Our caveat rules out this silliness.
Strogatz-CROPPED2.pdf   174 5/23/2014   8:40:10 AM



## Page 6

1616.5 CONSERVATIVE SYSTEMS
The first example points out a basic fact about conservative systems.
EXAMPLE 6.5.1:
Show that a conservative system cannot have any attracting fixed points.
Solution: Suppose x* were an attracting fixed point. Then all points in its basin 
of attraction would have to be at the same energy E (x*) (because energy is constant 
on trajectories and all trajectories in the basin flow to x*). Hence E (x) must be a con-
stant function for x in the basin. But this contradicts our definition of a conservative 
system, in which we required that E (x) be nonconstant on all open sets. ■
If attracting fixed points can’t occur, then what kind of fixed points can occur? 
One generally finds saddles and centers, as in the next example.
EXAMPLE 6.5.2:
C o n s i d e r  a  p a r t i c l e  o f  m a s s  m  1 moving in a double-well potential 
Vx x x() =− +1
2
2 1
4
4 . Find and classify all the equilibrium points for the system. 
Then plot the phase portrait and interpret the results physically.
Solution: The force is dV / dx  x  x3, so the equation of motion is
xx x=− 3 .
This can be rewritten as the vector field
xy
yx x=− 3
where y represents the particle’s velocity. Equilibrium points occur where 
xy,()   (0, 0). Hence the equilibria are ( x*, y*)  (0, 0) and (o1, 0). To classify 
these fixed points we compute the Jacobian:
A x= −
⎛
⎝
⎜⎜
⎜⎜
⎞
⎠
⎟⎟
⎟⎟
01
13 0
2 .
At (0, 0), we have %  1, so t he origin is a saddle point. But when ( x*, y*) 
(o1, 0), we find U  0 , %  2; hence these equilibria are predicted to be centers. 
At this point you should be hearing warning bells—in Section 6.3 we saw that 
small nonlinear terms can easily destroy a center predicted by the linear approxi-
mation. But that’s not the case here, because of energy conservation. The trajecto-
ries are closed curves defined by the contours of constant energy, i.e.,
Eyx x=−+=1
2
2 1
2
2 1
4
4 constant.
Strogatz-CROPPED2.pdf   175 5/23/2014   8:40:10 AM



## Page 7

162 PHASE PLANE
Figure 6.5.1 shows the trajectories corresponding to different values of E. To 
decide which way the arrows point along the trajectories, we simply compute the 
vector (,)xy  at a few convenient locations. For example, x  0 and y  0 on the 
pos
itive y-axis, so the motion is to the right. The orientation of neighboring trajec-
tories follows by continuity.
As expected, the system has a saddle point at (0, 0) and centers at (1, 0) and 
(1, 0). Each of the neutrally stable centers is surrounded by a family of small 
closed orbits. There are also large 
closed orbits that encircle all three 
fixed points.
Thus solutions of the system are 
typically periodic, except for the equi-
librium solutions and two very special 
trajectories: these are the trajectories 
that appear to start and end at the 
origin. More precisely, these trajecto-
ries approach the origin as t l od. 
Trajectories that start and end at the 
same fixed point are called homoclinic orbits. They are common in conservative 
systems, but are rare otherwise. Notice that a homoclinic orbit does not corre-
spond to a periodic solution, because the trajectory takes forever trying to reach 
the fixed point.
Finally, let’s connect the phase portrait to the motion of an undamped particle 
in a double-well potential (Figure 6.5.2).
The neutrally stable equilibria correspond to the 
particle at rest at the bottom of one of the wells, and 
the small closed orbits represent small oscillations 
about these equilibria. The large orbits represent 
more energetic oscillations that repeatedly take the 
particle back and forth over the hump. Do you see 
what the saddle point and the homoclinic orbits 
mean physically? 
■
EXAMPLE 6.5.3:
Sketch the graph of the energy function E( x, y ) for Example 6.5.2.
Solution: The graph of E ( x, y ) is shown in Figure 6.5.3. The energy E is plotted 
above each point ( x, y ) of the phase plane. The resulting surface is often called the 
energy surface for the system.
Figure 6.5.2
y
x
Figure 6.5.1
Strogatz-CROPPED2.pdf   176 5/23/2014   8:40:10 AM



## Page 8

1636.5 CONSERVATIVE SYSTEMS
E
y
x
Figure 6.5.3
Figure 6.5.3 shows that the local minima of E project down to centers in the 
p h a se  p l a n e .  C o n t o ur s  o f  s li gh t l y  hi gh e r  e n e r gy  co rr es p o n d  t o  t h e  s m a ll  o r b i t s  
surrounding the centers. The saddle point and its homoclinic orbits lie at even 
higher energy, and the large orbits that encircle all three fixed points are the most 
energetic of all.
It’s sometimes helpful to think of the flow as occurring on the energy surface 
itself, rather than in the phase plane. But notice—the trajectories must maintain a 
constant height E, so they would run around the surface, not down it. 
■
Nonlinear Centers
Centers are ordinarily very delicate but, as the examples above suggest, they 
are much more robust when the system is conservative. We now present a theorem 
about nonlinear centers in second-order conservative systems.
The theorem says that centers occur at the local minima of the energy func-
tion. This is physically plausible—one expects neutrally stable equilibria and small 
oscillations to occur at the bottom of any potential well, no matter what its shape.
Theorem 6.5.1: (Nonlinear centers for conservative systems) Consider the 
system xf x () , wh e
 re x   ( x, y  )  R2, and f  i s  c o n t i n u o u s l y  d i f f e r e n t i a b l e .  
Suppose there exists a conserved quantity E (x) and suppose that x* is an isolated 
fixed point (i.e., there are no other fixed points in a small neighborhood surround-
ing x*). If x* is a local minimum of E, then all trajectories sufficiently close to x* 
are closed.
Ideas behind the proof: Since E  is constant on trajectories, each trajectory 
is contained in some contour of E. Near a local maximum or minimum, the con-
tours are closed. (We won’t prove this, but Figure 6.5.3 should make it seem obvi-
ous.) The only remaining question is whether the trajectory actually goes all the 
way around the contour or whether it stops at a fixed point on the contour. But 
because we’re assuming that x* is an isolated fixed point, there cannot be any fixed 
Strogatz-CROPPED2.pdf   177 5/23/2014   8:40:10 AM



## Page 9

164 PHASE PLANE
points on contours sufficiently close to x*. Hence all trajectories in a sufficiently 
small neighborhood of x* are closed orbits, and therefore x* is a center. ■
Two remarks about this result:
1. The theorem is valid for local maxima  of E  also. Just replace the 
function E  by E, and maxima get converted to minima; then 
Theorem 6.5.1 applies.
2. We need to assume that x* is isolated. Otherwise there are counterex-
amples due to fixed points on the energy contour—see Exercise 6.5.12.
Another theorem about nonlinear centers will be presented in the next section.
6.6 Reversible Systems
Many mechanical systems have time-reversal symmetry . This means that their 
dynamics look the same whether time runs forward or backward. For example, if 
you were watching a movie of an undamped pendulum swinging back and forth, 
you wouldn’t see any physical absurdities if the movie were run backward.
In fact, any mechanical system of the form mx F x ()  is symmetric under 
time re
versal. If we make the change of variables t l t, the second derivative x
stays the same and so the equation is unchanged. Of course, the velocity x would 
be re
versed. Let’s see what this means in the phase plane. The equivalent system is


xy
yF xm

 1 ()
where y is the velocity. If we make the change of variables t l t and  y l y, 
both equations stay the same. Hence if ( x ( t ), y ( t )) is a solution, then so is ( x ( t ), 
y ( t )). Therefore every trajectory has a twin: they differ only by time-reversal 
and a reflection in the x-axis (Figure 6.6.1).
y
x
Figure 6.6.1
The trajectory above the x-axis looks just like the one below the x-axis, except the 
arrows are reversed.
Strogatz-CROPPED2.pdf   178 5/23/2014   8:40:10 AM
