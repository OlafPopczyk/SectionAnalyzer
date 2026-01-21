function I_rotate(Ix, Iy, Ixy, alpha)
    avg = (Ix + Iy) / 2
    diff = (Ix - Iy) / 2
    
    # Transformation equations (General rotation of inertia tensor)
    # alpha is the rotation angle in degrees
    I1  = avg + diff * cosd(2*alpha) - Ixy * sind(2*alpha)
    I2  = avg - diff * cosd(2*alpha) + Ixy * sind(2*alpha)
    
    # Principal product of inertia (Should be close to 0 if alpha is the principal angle)
    I12 = diff * sind(2*alpha) + Ixy * cosd(2*alpha)
    
    return I1, I2, I12
end