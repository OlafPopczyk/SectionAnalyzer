function calculate_core(x_vertices, y_vertices, x_centers, y_centers, x0, y0, A_total, Ix0, Iy0, Ixy0)
    # 1. Flatten and transform all vertices to the global coordinate system relative to (x0, y0)
    pts = [[vx + xc - x0, vy + yc - y0] 
           for (xv, yv, xc, yc) in zip(x_vertices, y_vertices, x_centers, y_centers) 
           for (vx, vy) in zip(xv, yv)]
    
    # 2. Compute the convex hull to find the outermost boundary points
    hull = convex_hull(pts)

    # 3. Calculate kern (core) points for each edge of the convex hull
    # zip(hull, circshift(hull, -1)) pairs each point with the next one, wrapping around at the end
    res = [core_xy(A_total, Ix0, Iy0, Ixy0, p1, p2) 
           for (p1, p2) in zip(hull, circshift(hull, -1))]
 
    # Extract x and y coordinates from the result pairs
    return first.(res), last.(res)
end