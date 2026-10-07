import json

def model(cpl, A):
    return A[0]*cpl[0]**2*cpl[5]**2*cpl[6] + A[1]*cpl[1]*cpl[5]*cpl[7] + A[2]*cpl[4]*cpl[5]**3 + A[3]*cpl[0]*cpl[1]*cpl[2]*cpl[6] + A[4]*cpl[7]**2 + A[5]*cpl[5]*cpl[6]*cpl[7] + A[6]*cpl[0]**2*cpl[1]*cpl[2]**2 + A[7]*cpl[0]*cpl[6]*cpl[7] + A[8]*cpl[1]*cpl[5]**2*cpl[6] + A[9]*cpl[4]**2 + A[10]*cpl[0]**3*cpl[2]*cpl[3] + A[11]*cpl[0]**4*cpl[2]*cpl[5] + A[12]*cpl[0]**3*cpl[3]*cpl[5] + A[13]*cpl[0]*cpl[1]*cpl[2]*cpl[3] + A[14]*cpl[5]**2*cpl[6]**2 + A[15]*cpl[0]**2*cpl[3]**2 + A[16]*cpl[0]**2*cpl[2]*cpl[7] + A[17]*cpl[0]*cpl[4]*cpl[6] + A[18]*cpl[0]*cpl[3]*cpl[7] + A[19]*cpl[0]**4*cpl[5]**2 + A[20]*cpl[0]**2*cpl[6]**2 + A[21]*cpl[0]*cpl[1]*cpl[3]*cpl[5] + A[22]*cpl[0]*cpl[5]**3*cpl[6] + A[23]*cpl[1]**2*cpl[2]*cpl[5] + A[24]*cpl[0]*cpl[5]**5 + A[25]*cpl[1]*cpl[2]*cpl[7] + A[26]*cpl[0]*cpl[5]**2*cpl[7] + A[27]*cpl[1]**2*cpl[5]**2 + A[28]*cpl[0]**3*cpl[5]*cpl[6] + A[29]*cpl[0]**2*cpl[2]*cpl[5]**3 + A[30]*cpl[0]**2*cpl[2]*cpl[4] + A[31]*cpl[0]*cpl[3]*cpl[5]**3 + A[32]*cpl[0]*cpl[3]*cpl[4] + A[33]*cpl[0]*cpl[1]*cpl[5]*cpl[6] + A[34]*cpl[0]**2*cpl[3]*cpl[5]**2 + A[35]*cpl[0]**3*cpl[2]*cpl[5]**2 + A[36]*cpl[0]*cpl[1]*cpl[5]**3 + A[37]*cpl[1]*cpl[2]*cpl[5]**3 + A[38]*cpl[1]*cpl[2]*cpl[4] + A[39]*cpl[5]**4*cpl[6] + A[40]*cpl[0]**2*cpl[1]*cpl[5]**2 + A[41]*cpl[0]*cpl[1]*cpl[2]*cpl[5]**2 + A[42]*cpl[1]*cpl[4]*cpl[5] + A[43]*cpl[0]**2*cpl[4]*cpl[5] + A[44]*cpl[0]**2*cpl[2]*cpl[5]*cpl[6] + A[45]*cpl[0]**4*cpl[2]**2 + A[46]*cpl[0]*cpl[5]*cpl[6]**2 + A[47]*cpl[1]*cpl[5]**4 + A[48]*cpl[5]**6 + A[49]*cpl[0]*cpl[3]*cpl[5]*cpl[6] + A[50]*cpl[0]**2*cpl[5]**4 + A[51]*cpl[0]**2*cpl[5]*cpl[7] + A[52]*cpl[0]**2*cpl[1]*cpl[2]*cpl[5] + A[53]*cpl[1]*cpl[2]*cpl[5]*cpl[6] + A[54]*cpl[4]*cpl[7] + A[55]*cpl[1]**2*cpl[2]**2 + A[56]*cpl[4]*cpl[5]*cpl[6] + A[57]*cpl[0]**2*cpl[3]*cpl[6] + A[58]*cpl[0]**3*cpl[2]*cpl[6] + A[59]*cpl[5]**3*cpl[7] + A[60]*cpl[0]**3*cpl[5]**3 + A[61]*cpl[0]*cpl[4]*cpl[5]**2

with open("coeffs.json", "r") as f:
    coeffs = json.loads(f.read())["coeffs"]

print(
    model([1.0, 1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0], coeffs)
)
