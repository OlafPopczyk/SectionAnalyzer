function find_angle(Ix, Iy, Ixy)
    # 1. Determine the principal rotation angle (alpha) in degrees
    # atand(y, x) is the degree-based equivalent of atan2, 
    # handling division by zero automatically (e.g., when Ix == Iy)
    alpha = atand(-2 * Ixy, Ix - Iy) / 2
    
    # 2. Determine the tangent of the double angle (tan(2*alpha))
    # This approach is numerically stable even if Ix ≈ Iy
    tan2a = tand(2 * alpha)
    
    return tan2a, alpha
end