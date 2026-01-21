# engine.jl
using Plots, LinearAlgebra, LazySets

# 1. Loading core modules
include("f_select_shape.jl")
include("f_prepare_geometry.jl")
include("f_assembly.jl")
include("f_calculate_core.jl")
include("f_core_xy.jl")
include("f_draw_section.jl")
include("f_find_angle.jl")
include("f_I_rotate.jl")
include("f_print_results.jl")

function run_analysis(data)
    # --- 1. PREPARATION AND CALCULATIONS ---
    
    # Extract geometry and local parameters for each individual shape
    # types, pn (presence/hole), x_centers, y_centers, Area, Inertia (x, y, xy), Vertices
    pn, x_centers, y_centers, A, Ix, Iy, Ixy, x_vertices, y_vertices = prepare_geometry(data)

    # Aggregate to global centroidal characteristics considering holes (pn = -1)
    A0, x0, y0, Ix0, Iy0, Ixy0 = assembly(A, Ix, Iy, Ixy, x_centers, y_centers, pn)

    # Principal Axis Analysis - find rotation angle and principal moments
    t2f, alpha = find_angle(Ix0, Iy0, Ixy0)
    I1, I2, I12 = I_rotate(Ix0, Iy0, Ixy0, alpha)

    # Determine Kern (Core) points based on the convex hull of all vertices
    x_core, y_core = calculate_core(x_vertices, y_vertices, x_centers, y_centers, x0, y0, A0, Ix0, Iy0, Ixy0)

    # --- 2. RESULTS PRESENTATION ---
    
    # Print formatted results table to the console
    print_results(A0, x0, y0, Ix0, Iy0, Ixy0, I1, I2, I12, alpha)

    # Generate cross-section plot (Geometry + Centroid + Kern)
    n = length(data)
    p = draw_section(n, x_centers, y_centers, x_vertices, y_vertices, x0, y0, pn, x_core, y_core, I1, I2, alpha, A0)
    
    display(p)
    savefig(p, "section.pdf")
end