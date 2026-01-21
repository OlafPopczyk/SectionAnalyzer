using Plots

function draw_section(n, x_centers, y_centers, x_vertices, y_vertices, x0, y0, pn, 
                      x_core, y_core, I1, I2, alpha, A0)
    
    # 1. Geometry Setup
    # Combine relative vertices with component centers to get global coordinates
    shapes = [Shape(x_vertices[i] .+ x_centers[i], y_vertices[i] .+ y_centers[i]) for i in 1:n]
    
    # Determine visual attributes: Solid gray for mass, dashed white for holes
    colors = reshape([p > 0 ? :lightgray : :white for p in pn], 1, :)
    styles = reshape([p > 0 ? :solid : :dash for p in pn], 1, :)

    # Initialize plot with the cross-section components
    p = plot(shapes, c=colors, ls=styles, lc=:black, label="", 
             aspect_ratio=:equal, legend=:outerright)

    # 2. Section Core (Kern)
    # The area where a compressive force results in no tension in the section
    plot!(p, Shape(x_core .+ x0, y_core .+ y0), 
                               label="Kern", c=:orange, alpha=0.3)

    # 3. Inertia Ellipse
    # Calculated using radii of gyration: i = sqrt(I / A)
    i1, i2 = sqrt.(abs.([I1, I2] ./ A0))
    t = range(0, 2π, 100)
    
    # Parametric equations for a rotated ellipse centered at (x0, y0)
    ex = @. i2*cos(t)*cosd(alpha) - i1*sin(t)*sind(alpha) + x0
    ey = @. i2*cos(t)*sind(alpha) + i1*sin(t)*cosd(alpha) + y0
    
    plot!(p, ex, ey, label="Inertia Ellipse", c=:darkcyan, ls=:dot, lw=2)

    # 4. Global Centroid
    # Marking the center of gravity (x0, y0)
    scatter!(p, [x0], [y0], label="Centroid", mc=:red, m=:xcross, ms=7)
    
    return p
end