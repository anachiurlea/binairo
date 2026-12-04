B=[
NaN,0,NaN,NaN,NaN,NaN
NaN,NaN,0,NaN,0,NaN
NaN,NaN,NaN,NaN,1,0
1,1,NaN,NaN,NaN,NaN
NaN,0,NaN,0,NaN,NaN
NaN,NaN,NaN,NaN,0,NaN

];
[S, ok] = SolveBinairo(B);
DisplayBinairo(B,S, 'Binairo_6x6.png', ok);