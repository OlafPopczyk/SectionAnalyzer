function prepare_geometry(data)
    n = length(data)
    
    # Unpack input columns
    # Format: [shape_type, material_sign, x_center, y_center, x_dim, y_dim]
    types      = [Int(d[1]) for d in data]
    pn         = [Float64(d[2]) for d in data]
    x_centers  = [d[3] for d in data]
    y_centers  = [d[4] for d in data]
    x_dim      = [d[5] for d in data]
    y_dim      = [d[6] for d in data]

    # Pre-allocate result vectors
    A, Ix, Iy, Ixy = zeros(n), zeros(n), zeros(n), zeros(n)
    x_vertices = Vector{Vector{Float64}}(undef, n)
    y_vertices = Vector{Vector{Float64}}(undef, n)

    # Calculate local properties for each individual shape
    for i in 1:n
        A[i], Ix[i], Iy[i], Ixy[i], x_vertices[i], y_vertices[i] = select_shape(types[i], x_dim[i], y_dim[i])
    end

    return pn, x_centers, y_centers, A, Ix, Iy, Ixy, x_vertices, y_vertices
end