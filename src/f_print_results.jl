using Printf

function print_results(A_total, x0, y0, Ix0, Iy0, Ixy0, I1, I2, I12, alpha)
    # Standard engineering format: 4 decimal places with fixed width
    fmt(val) = @sprintf("%15.4f", val)

    println("\n" * "═"^63)
    println("              GEOMETRIC PROPERTIES OF THE SECTION")
    println("═"^63)
    
    # Section 1: Basic Properties
    println(" Total Area              (A)    : ", fmt(A_total))
    println(" Centroid Coordinates    (xc,yc): (", @sprintf("%.3f", x0), ", ", @sprintf("%.3f", y0), ")")
    println("-"^63)
    
    # Section 2: Moments of Inertia in Global/Centroidal System
    println(" Moment of Inertia       (Ix)   : ", fmt(Ix0))
    println(" Moment of Inertia       (Iy)   : ", fmt(Iy0))
    println(" Product of Inertia      (Ixy)  : ", fmt(Ixy0))
    println("-"^63)
    
    # Section 3: Principal Properties
    println(" PRINCIPAL PROPERTIES (Centroidal System):")
    println(" Major Principal MoI     (I1)   : ", fmt(I1))
    println(" Minor Principal MoI     (I2)   : ", fmt(I2))
    println(" Product of Inertia      (I12)  : ", fmt(I12), " (Expected ~0)")
    println(" Principal Rotation      (α)    : ", @sprintf("%14.3f", alpha), "°")
    println("═"^63)
end