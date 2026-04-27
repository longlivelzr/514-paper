# Extracted text: page359_364_Suli_Mayers_Runge_Kutta.pdf

Source path: /Users/taku9rii/Downloads/page359_364_Suli_Mayers_Runge_Kutta.pdf

Pages: 6



## Page 1

348 12 Initial value problems for ODEs
Deﬁnition 12.6A linear multistep method is said to beabsolutely
stablefor a given value ofλhif each rootzr= zr(λh)of the associated
stability polynomialπ(·;λh)satisﬁes|zr(λh)|< 1.
Our aim is, therefore, to single out those values ofλhfor which the
linearmultistepmethodisabsolutelystable.
Deﬁnition12.7Theregionofabsolutestabilityof a linear multi-
step method is the set of all pointsλhin the complex plane for which
the method is absolutely stable.
Ideally,theregionofabsolutestabilityofthemethodshouldadmitall
valuesofλ,Re(λ)< 0,soastoensurethatthereisnolimitationonthe
sizeofh,howeverlarge|λ|maybe. Thisleadsustothenextdeﬁnition.
Deﬁnition 12.8A linear multistep method is said to beA-stableif
its region of absolute stability contains the negative (left) complex half-
plane.
Unfortunately, the condition of A-stability is extremely demanding.
Dahlquist1 hasshownthefollowingresultswhicharecollectivelyknown
ashisSecondBarrierTheorem:
(i) NoexplicitlinearmultistepmethodisA-stable;
(ii) NoA-stablelinearmultistepmethodcanhaveordergreaterthan
2.
(iii) Thesecond-orderA-stablelinearmultistepmethodwiththesmall-
esterrorconstantisthetrapeziumrulemethod.
The trapezium rule method is a one-step method, so the associated
stabilitypolynomialhasonlyoneroot,givenby
z= 1+ 1
2λh
1− 1
2λh.
Evidently|z|< 1ifRe(hλ)= hRe(λ)< 0,sothetrapeziumrulemethod
isindeedA-stable.
To construct useful methods of higher order we need to relax the
conditionofA-stabilitybyrequiringthattheregionofabsolutestability
shouldincludealargepartofthenegativehalf-plane,andcertainlythat
itcontainsthewholeofthenegativerealaxis.
1 G. Dahlquist, A special stability problem for linear multistep methods,BIT 3,
27–43,1963.



## Page 2

12.12 Implicit Runge–Kutta methods349
ThemosteﬃcientmethodsofthiskindincurrentusearetheBack-
ward Diﬀerentiation Formulae, or BDF methods. These are the
linearmultistepmethods(12.35)inwhichβj=0,0 ≤ j≤ k−1,k≥ 1,
andβk̸=0. Thus,
αkyn+k+ ···+ α0yn= hβkfn+k.
Thecoeﬃcientsareobtainedbyrequiringthattheorderofaccuracyof
themethodisashighaspossible,i.e.,bymakingthecoeﬃcientsCjzero
in (12.47) forj=0 ,1,...,k.F o rk= 1 this yields the implicit Euler
method(BDF1),whoseorderofaccuracyis,ofcourse,1;themethodis
A-stable. The choice ofk= 6 results in the sixth-order, six-step BDF
method(BDF6):
147yn+6 −360yn+5 +450 yn+4 −400yn+3 +225 yn+2 −72yn+1 +10 yn
=60 hfn+6 . (12.50)
Althoughthemethod(12.50)isnotA-stable,itsregionofabsolutesta-
bilityincludesthewholeofthenegativerealaxis(seeFigure12.5). For
the intermediate values,k=2 ,3,4,5, we have the followingkth-order,
k-stepBDFmethods,respectively:
3yn+2 −4yn+1 + yn=2 hfn+2 ,
11yn+3 −18yn+2 +9 yn+1 −2yn=6 hfn+3 ,
25yn+4 −48yn+3 +36 yn+2 −16yn+1 +3 yn=12hfn+4 ,
137yn+5 −300yn+4 +300 yn+3 −200yn+2 +75yn+1 −12yn=60 hfn+5 ,
referredtoasBDF2,BDF3,BDF4andBDF5. Theirregionsofabsolute
stabilityarealsoshowninFigure12.5. Ineachcasetheregionofabsolute
stability includes the negative real axis. Higher-order methods of this
typecannotbeused,asallBDFmethods,withk>6,arezero-unstable.
12.12 ImplicitRunge–Kuttamethods
ForRunge–Kuttamethodsabsolutestabilityisdeﬁnedinmuchthesame
way as for linear multistep methods;i.e., by applying the method in
questiontothemodelproblemy
′ = λy,y(0)=y0,λ∈ C,Re(λ)< 0,and
demanding that the resulting sequence (yn) converges to 0 asn→∞ ,
withhλheldﬁxed. Thesetofallvaluesofhλinthecomplexplanefor
which the method is absolutely stable is called the region of absolute
stabilityoftheRunge–Kuttamethod.
Classical Runge–Kutta methods are explicit, and are unsuitable for



## Page 3

350 12 Initial value problems for ODEs
−2 −1.5 −1 −0.5 0.5 1 1.5 2
−2
−1.5
−1
−0.5
0
0.5
1
1.5
2
−1 0 1 2 3 4 5
−3
−2
−1
0
1
2
3
(a) BDF1 (b) BDF2
−2 −1 0 1 2 3 4 5 6 7 8
−5
−4
−3
−2
−1
0
1
2
3
4
5
−2 0 2 4 6 8 10 12 14
−8
−6
−4
−2
0
2
4
6
8
(c) BDF3 (d) BDF4
−5 0 5 10 15 20 25
−15
−10
−5
0
5
10
15
−20 −10 0 10 20 30 40
−30
−20
−10
0
10
20
30
(e) BDF5 (f) BDF6
Fig. 12.5. Absolute stability regionsin the complex plane fork-step Backward
Diﬀerentiation Formulae,k=1 ,2,...,6. In each case the region of absolute
stability is the set of points in the complex plane outside the white region. In
each case, the region of absolute stability contains the whole of the negative
real axis.



## Page 4

12.12 Implicit Runge–Kutta methods351
−8 −7 −6 −5 −4 −3 −2 −1 0
−4
−3
−2
−1
0
1
2
3
4
−3 −2.5 −2 −1.5 −1 −0.5 0 0.5
−3
−2
−1
0
1
2
3
BDF4 (zoom) RK4
Fig. 12.6. The dark chequered region in the ﬁgure on the left indicates part
of the absolute stability region in the complex plane for the four-step, fourth-
order Backward Diﬀerentiation Formula, BDF4 (zoom into Figure 12.5(d));
here we only show the section of the region of absolute stability for BDF4
which lies in the rectangle−8<Re(λh) <0 and −4<Im(λh) <4, with
Re(λ) <0, h>0. The dark region in the ﬁgure on the right shows the
region of absolute stability for the classical explicit fourth-order Runge–Kutta
method, RK4. For BDF4, the region of absolute stability includes the whole
of the negative real axis;clearly, this is not the case for RK4.
stiﬀ systems because of their small region of absolute stability. Figure
12.6depictstheregionofabsolutestabilityoftheclassicalfourth-order
Runge–Kuttamethod,togetherwiththatofthefourth-orderBackward
Diﬀerentiation Formula, BDF4. The contrast is striking: while the re-
gion of absolute stability of BDF4 includes most of the negative half-
planeand,inparticular,allofthenegativerealaxis,forRK4theregion
of absolute stability is bounded
1 (for example, along the negative real
axisitdoesnotextendtotheleftof,approximately,−2.8).
MotivatedbythefactthatBDFmethodsareimplicit,wenowgoon
tointroduceimplicitRunge–Kuttamethods,whichcanalsohavealarge
regionofabsolutestability.
Thegenerals-stageRunge–Kuttamethodiswritten
yn+1 = yn+ h
s∑
i=1
biki,
1 ThisisnotapeculiarityofRK4. ItcanbeshownthateveryexplicitRunge–Kutta
method has bounded region of absolute stability; see, for example, Section 5.12,
inJ.D.Lambert’sbook,citedintheprevioussection.



## Page 5

352 12 Initial value problems for ODEs
where
ki= f(xn+ hci,yn+ h
s∑
j=1
aijkj), 1≤ i≤ s. (12.51)
ItisconvenienttodisplaythecoeﬃcientsinaButchertableau
c1 a11 ... a1s
... ... ... ...
cs as1 ... ass
b1 ... bs
ThemethodisthendeﬁnedbythematrixA =(aij) ∈ Rs×s,oforders,
and the two vectorsb=(b1,...,bs)T ∈ Rsandc=(c1,...,cs)T ∈ Rs.
Forexample,theclassicalfour-stageRunge–Kuttamethodisdeﬁnedby
thetableau
0
1
2
1
2
1
2 0 1
2
1 001
1
6
2
3
2
3
1
6
The 4×4 array representing the matrixA for this method, displayed
intheupperrightquadrantofthetableau,followstheusualnotational
conventionthatzeroelementsafterthelastnonzeroelementineachrow
ofthematrixA areomitted.
This is an explicit method, shown by the fact that the matrixA is
strictly lower triangular, witha
ij= 0 when 1≤ i≤ j≤ 4. Each
valuekican therefore be calculated in sequence, all the quantities on
theright-handsideof(12.51)beingknown.
It is not diﬃcult to constructs-stage implicit methods which are A-
stable. Forexample,thiscanbedonebychoosingthecoeﬃcientsciand
bito be the quadrature points and weights respectively in the Gauss
quadratureformulafortheevaluationof
∫ 1
0
g(x)dx≈
s∑
i=1
big(ci).
The numbersaijcan then be chosen so that the method has order 2s,
andisA-stable.
Forexample,thearray



## Page 6

12.13 Notes 353
1
6(3− √3) 1
4
1
12(3−2√3)
1
6(3+ √3) 1
12(3+2 √3) 1
4
1
2
1
2
deﬁnesa2-stageA-stablemethodoforder4.
However, there is a heavy price to pay for using implicit methods of
thiskind,aswenowhavetocalculateallthenumberski,i=1,2,...,s,
simultaneously, not in succession. For a system ofmdiﬀerential equa-
tions an implicit linear multistep method requires the solution ofm
simultaneous equations at each step; ans-stage implicit Runge–Kutta
method requires the solution ofsmsimultaneous equations. This is
a considerable increase in cost, and the general implicit Runge–Kutta
methodscannotcompeteineﬃciencywiththeBackwardDiﬀerentiation
Formulaesuchas(12.50);theiruseisalmostexclusivelylimitedtostiﬀ
systemsofODEs.
The overall computational eﬀort can be somewhat reduced by using
diagonallyimplicitRunge–Kutta(orDIRK)methods,inwhichthe
matrixA islower triangular, so thata
ij=0i fj>i. A further im-
provement in eﬃciency is possible by requiring in addition that all the
diagonalelementsaiiarethesame;unfortunatelyithasproveddiﬃcult
toconstructsuchmethodswithordergreaterthan4.
12.13 Notes
In this chapter we have only been able to introduce some of the basic
ideasinwhathasbecomeavastareaofnumericalanalysis. Inparticular
wehavenotdiscussedthepracticalimplementationofthevariousmeth-
ods. Thequestionsofhowtochoosethestepsizehtoobtaineﬃciently
aprescribedaccuracy,andwhenandhowtoadjusthduringthecourse
ofthecalculation,aredealtwithinthefollowingbooks.
➧E. Hairer, S.P. Nørsett, and G. Wanner,Solving Ordinary
Diﬀerential Equations I: Nonstiﬀ Problems,SecondEdition,Springer
SeriesinComputationalMathematics,8,Springer,Berlin,1993.
➧A.Iserles,A First Course in the Numerical Analysis of Diﬀerential
Equations,CambridgeUniversityPress,Cambridge,1996.
➧J.D. Lambert,Numerical Methods for Ordinary Diﬀerential Sys-
tems,JohnWiley&Sons,Chichester,1991.
