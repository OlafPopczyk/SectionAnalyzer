function core_xy(A, Ix, Iy, Ixy, p1, p2)
    # System matrix for the convex hull edge (line passing through p1 and p2)
    M = [p1[1] p1[2]; 
         p2[1] p2[2]]
    
    # Check for singularity (line passing through the centroid)
    # If det(M) ≈ 0, the core point lies at infinity
    if abs(det(M)) < 1e-12
        return NaN, NaN
    end
    
    # Solve the system: ax + by = 1
    # where c[1] is 'a' and c[2] is 'b' (line coefficients)
    c = M \ [1.0; 1.0]
    
    # Coordinates of the pole (core point) relative to the centroid
    # Based on the relation ax + by = 1
    xCore = -(Iy * c[1] + Ixy * c[2]) / A
    yCore = -(Ix * c[2] + Ixy * c[1]) / A
    
    return xCore, yCore
end