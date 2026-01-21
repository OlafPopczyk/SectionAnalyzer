# ==============================================================================
# AVAILABLE SHAPES CATALOG (TYPE):
# ==============================================================================
#  [1]  RECTANGLE           ▭ 
#  [2]  CIRCLE              ○ 
# ------------------------------------------------------------------------------
#  RIGHT TRIANGLES:         [3] ◣   [4] ◤   [5] ◢   [6] ◥
# ------------------------------------------------------------------------------
#  SEMI-CIRCLES:            [7] ◠   [8] ◡   [9] ◖   [10] ◗
# ------------------------------------------------------------------------------
#  QUARTER-CIRCLES:         [11] ◝  [12] ◞  [13] ◟  [14] ◜ 
# ------------------------------------------------------------------------------
#  ISOSCELES TRIANGLES:     [15] △  [16] ▽  [17] ▷  [18] ◁
# ==============================================================================
# pn: 1 = MATERIAL | -1 = HOLE (VOID)
# ==============================================================================

include("engine.jl")

# Constants & Configuration
const ef = 4 / 3 / pi  # Geometric centroid offset for circular segments
r = 4.0

# --- GEOMETRY DEFINITION ---
# Schema: [Type, Polarity, xCenter, yCenter, xDimension, yDimension]
data = [
    [1,   1,  3.0,      2.0,  6.0,  4.0],  # Main Body (Rectangle)
    [5,   1,  4.0,      6.0,  6.0,  6.0],  # Structural Wing (Right Triangle)
    [3,  -1,  2.0,      2.0,  3.0,  2.0],  # Internal Cutout (Hole)
    [10,  1,  6.0+ef*r, r,    r,    2.0]   # Rounded Edge (Semi-circle)
]

# --- EXECUTE ANALYSIS ---
run_analysis(data)