# Section Analyzer - Engineering Composite Section Analysis

A computational tool developed in Julia for geometric and mechanical analysis of complex, multi-component cross-sections.

## Key Features

- Library of 18 Primitive Shapes: Includes Rectangles, Circles, Triangles, and Circular segments.
- Composite Section Support: Analyze sections composed of multiple parts, including full support for holes/voids using negative polarity.
- Mechanical Properties: Automatic calculation of Total Area, Centroid, and Moments of Inertia (Ix, Iy, Ixy).
- Principal Axis Analysis: Computation of Principal Moments of Inertia (I1, I2) and the Principal Rotation Angle (alpha).
- Section Core (Kern): Automatic generation of the Kern boundary based on the convex hull of the geometry.
- Visualization: Generated plots featuring the section geometry, centroid, inertia ellipse, and the Kern.

## Geometry Definition

To define the section in main.jl, use the data array with the following schema:
[Shape_Type, Polarity, x_center, y_center, x_dim, y_dim]

- x_center, y_center: Coordinates of the center of each individual component.
- x_dim, y_dim: Characteristic horizontal and vertical dimensions.
- Circular Shapes (Arcs/Circles): x_dim represents the Radius. y_dim is not used for these shapes.
- Polarity: Use 1 for material and -1 for a hole (void).

## Project Structure

- main.jl: Entry point for defining geometry and running the analysis.
- engine.jl: Orchestrates the calculation workflow and module integration.
- f_select_shape.jl: Geometry library with analytical formulas.
- f_assembly.jl: Steiner's Theorem implementation for composite systems.
- f_calculate_core.jl: Algorithms for section core (Kern) calculation.
- f_draw_section.jl: Visualization module using Plots.jl.

## Installation and Usage

Prerequisites
You need the Julia language and the following packages:
Plots.jl, LinearAlgebra, LazySets.jl, Printf.

Running the Analysis
To perform the calculations and generate the output, simply compile the main.jl file:

The script will compile all necessary modules and execute the analysis.

## Output
The tool outputs a formatted table with all geometric properties and generates a section.pdf file with the visual analysis.

Developed for structural engineers, mechanical engineers, and technical students.