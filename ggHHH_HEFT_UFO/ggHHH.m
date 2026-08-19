$FeynRulesPath = SetDirectory["/users/tp/jbraun/Documents/Wolfram Mathematica/feynrules-current"];
<<FeynRules`;
SetDirectory["/users/tp/jbraun/Documents/Wolfram Mathematica/"];
LoadModel["ggHHH.fr"]
verts4 = FeynmanRules[L4, SelectParticles -> {{G, G, H}, {G, G, H, H}, {G, G, H, H, H}, {G, G, G, H}, {G, G, G, H, H}, {G, G, G, H, H, H}}];
WriteUFO[L2, Input -> verts4, MaxParticles -> 6];
