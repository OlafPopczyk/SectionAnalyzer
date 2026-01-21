function assembly(A, Ix, Iy, Ixy, x_centers, y_centers, pn)
    # 1. Total area calculation (using dot product for performance)
    # pn is a vector of multipliers (e.g., 1 for additions, -1 for subtractions/holes)
    A0 = dot(A, pn)
    A0 <= 1e-9 && error("Section area must be positive (check hole definitions).")

    # 2. Global Centroid coordinates (x0, y0)
    # Calculated as the weighted average of individual component centroids
    x0 = dot(A .* pn, x_centers) / A0
    y0 = dot(A .* pn, y_centers) / A0

    # 3. Parallel Axis Theorem (Steiner's Theorem)
    # Transforming local moments of inertia to the global centroidal axes:
    # I_global = Σ(I_local + A * d^2)
    
    # Global Moment of Inertia about the X-axis
    Ix0  = dot(pn, Ix  .+ A .* (y_centers .- y0).^2)
    
    # Global Moment of Inertia about the Y-axis
    Iy0  = dot(pn, Iy  .+ A .* (x_centers .- x0).^2)
    
    # Global Product of Inertia
    Ixy0 = dot(pn, Ixy .+ A .* (x_centers .- x0) .* (y_centers .- y0))

    return A0, x0, y0, Ix0, Iy0, Ixy0
end