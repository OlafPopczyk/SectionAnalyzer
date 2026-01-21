# ==============================================================================
# SHAPE CATALOG:
# [1] RECTANGLE           1▭
# [2] CIRCLE              2○
# [3-6] RIGHT TRIANGLES   3◣  4◤  5◥  6◢
# [7-10] SEMI-CIRCLES     7◠  8◡  9◖  10◗
# [11-14] QUARTER-CIRCLES 11◝ 12◞ 13◟ 14◜ 
# [15-18] ISOSCELES TRI.  15△ 16▽ 17▷ 18◁
# ==============================================================================

const arc_res = 15 # Number of points per quarter of circular arcs, can be changed

function select_shape(shape_type, x, y)
    # Default initialization
    X, Y = Float64[], Float64[]
    A = Ix = Iy = Ixy = 0.0
    
    # Distance to centroid for circular shapes (4r / 3π)
    e = 4*x/(3*pi)
    
    if shape_type == 1      # RECTANGLE ▭
        A   = x   * y
        Ix  = x   * y^3 / 12
        Iy  = x^3 * y   / 12
        Ixy = 0.0
        X = [-x/2,  x/2, x/2, -x/2]
        Y = [-y/2, -y/2, y/2,  y/2]
        
    elseif shape_type == 2  # CIRCLE ○
        A   = pi * x^2
        Ix  = pi * x^4 / 4
        Iy  = pi * x^4 / 4
        Ixy = 0.0
        X = [x*cos(a) for a in range(0, 2pi, length=arc_res*4)]
        Y = [x*sin(a) for a in range(0, 2pi, length=arc_res*4)]
        
    elseif shape_type == 3  # RIGHT TRIANGLE ◣
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 36
        Ixy = -x^2 * y^2 / 72
        X = [-x/3,  x*2/3, -x/3]
        Y = [-y/3, -y/3,    y*2/3]
        
    elseif shape_type == 4  # RIGHT TRIANGLE ◤
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 36
        Ixy =  x^2 * y^2 / 72
        X = [-x/3,   x*2/3, -x/3]
        Y = [-y*2/3, y/3,    y/3]
        
    elseif shape_type == 5  # RIGHT TRIANGLE ◢
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 36
        Ixy = -x^2 * y^2 / 72
        X = [-x*2/3, x/3, x/3]
        Y = [-y/3,  -y/3, y*2/3]
        
    elseif shape_type == 6  # RIGHT TRIANGLE ◥
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 36
        Ixy =  x^2 * y^2 / 72
        X = [ x/3,   x/3, -x*2/3]
        Y = [-y*2/3, y/3,  y/3]
        
    elseif shape_type == 7  # SEMI-CIRCLE ◠
        A   = pi * x^2 / 2
        Ix  = x^4 * (pi/8 - 8/(9*pi))
        Iy  = x^4 * pi/8
        Ixy = 0.0
        X = [x*cos(a) for a in range(0, pi, length=arc_res*2)]
        Y = [x*sin(a) - e for a in range(0, pi, length=arc_res*2)]
        
    elseif shape_type == 8  # SEMI-CIRCLE ◡
        A   = pi * x^2 / 2
        Ix  = x^4 * (pi/8 - 8/(9*pi))
        Iy  = x^4 * pi/8
        Ixy = 0.0
        X = [x*cos(a) for a in range(pi, 2pi, length=arc_res*2)]
        Y = [x*sin(a) + e for a in range(pi, 2pi, length=arc_res*2)]  
        
    elseif shape_type == 9  # SEMI-CIRCLE ◖
        A   = pi * x^2 / 2
        Ix  = x^4 * pi/8
        Iy  = x^4 * (pi/8 - 8/(9*pi))
        Ixy = 0.0
        X = [x*cos(a) + e for a in range(0.5*pi, 1.5*pi, length=arc_res*2)]
        Y = [x*sin(a) for a in range(0.5*pi, 1.5*pi, length=arc_res*2)]  
        
    elseif shape_type == 10 # SEMI-CIRCLE ◗
        A   = pi * x^2 / 2
        Ix  = x^4 * pi/8
        Iy  = x^4 * (pi/8 - 8/(9*pi))
        Ixy = 0.0
        X = [x*cos(a) - e for a in range(-0.5*pi, 0.5*pi, length=arc_res*2)]
        Y = [x*sin(a) for a in range(-0.5*pi, 0.5*pi, length=arc_res*2)]
        
    elseif shape_type == 11 # QUARTER-CIRCLE ◝
        A   = pi * x^2 / 4
        Ix  = Iy = x^4 * (pi/16 - 4/(9*pi))
        Ixy =      x^4 * (1/8   - 4/(9*pi))
        X = [x*cos(a) - e for a in range(0, 0.5*pi, length=arc_res)]
        Y = [x*sin(a) - e for a in range(0, 0.5*pi, length=arc_res)]
        push!(X, -e); push!(Y, -e)
        
    elseif shape_type == 12 # QUARTER-CIRCLE ◞
        A   = pi * x^2 / 4
        Ix  = Iy = x^4 * (pi/16 - 4/(9*pi))
        Ixy =    - x^4 * (1/8   - 4/(9*pi))
        X = [x*cos(a) - e for a in range(1.5*pi, 2*pi, length=arc_res)]
        Y = [x*sin(a) + e for a in range(1.5*pi, 2*pi, length=arc_res)]
        push!(X, -e); push!(Y, e) 
        
    elseif shape_type == 13 # QUARTER-CIRCLE ◟
        A   = pi * x^2 / 4
        Ix  = Iy = x^4 * (pi/16 - 4/(9*pi))
        Ixy =      x^4 * (1/8   - 4/(9*pi))
        X = [x*cos(a) + e for a in range(pi, 1.5*pi, length=arc_res)]
        Y = [x*sin(a) + e for a in range(pi, 1.5*pi, length=arc_res)]
        push!(X, e); push!(Y, e) 
        
    elseif shape_type == 14 # QUARTER-CIRCLE ◜
        A   = pi * x^2 / 4
        Ix  = Iy = x^4 * (pi/16 - 4/(9*pi))
        Ixy =    - x^4 * (1/8   - 4/(9*pi))
        X = [x*cos(a) + e for a in range(0.5*pi, pi, length=arc_res)]
        Y = [x*sin(a) - e for a in range(0.5*pi, pi, length=arc_res)]
        push!(X, e); push!(Y, -e) 
        
    elseif shape_type == 15 # ISOSCELES TRIANGLE △
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 48
        Ixy = 0.0
        X = [0.0,  x/2, -x/2]
        Y = [y*2/3, -y/3, -y/3]
        
   elseif shape_type == 16 # ISOSCELES TRIANGLE ▽
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 36
        Iy  =  x^3 * y   / 48
        Ixy = 0.0
        X = [0.0,  x/2, -x/2]
        Y = [-y*2/3, y/3,  y/3]
        
    elseif shape_type == 17 # ISOSCELES TRIANGLE ▷
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 48
        Iy  =  x^3 * y   / 36
        Ixy = 0.0
        X = [x*2/3, -x/3, -x/3]
        Y = [0.0,  y/2, -y/2]
        
    elseif shape_type == 18 # ISOSCELES TRIANGLE ◁
        A   =  x   * y   / 2
        Ix  =  x   * y^3 / 48
        Iy  =  x^3 * y   / 36
        Ixy = 0.0
        X = [-x*2/3, x/3, x/3]
        Y = [0.0,  y/2, -y/2]
    end

    return A, Ix, Iy, Ixy, X, Y
end