using LinearAlgebra, Random, Images, Plots

function singular_value_thresholding(M, mask; tau=50, max_iter=200, tol=1e-4)
    """
    Perform Singular Value Thresholding (SVT) to restore missing pixels in an image.
    
    Arguments:
    - M::Matrix: Incomplete matrix (image with missing pixels).
    - mask::Matrix{Bool}: Binary mask (true for known pixels, false for missing pixels).
    - tau::Float64: Threshold for singular value shrinkage.
    - max_iter::Int: Maximum number of iterations.
    - tol::Float64: Convergence tolerance.
    
    Returns:
    - Matrix: Reconstructed image.
    """
    X = copy(M)  # Initialize X with observed values
    
    for _ in 1:max_iter
        U, S, V = svd(X)  # Compute SVD
        S_thresh = max.(S .- tau, 0)  # Apply soft-thresholding
        X_new = U * Diagonal(S_thresh) * V'  # Reconstruct matrix

        # Keep only known values
        X_new[mask] .= M[mask]  

        # Check for convergence
        if norm(X_new - X, Frobenius) / norm(X, Frobenius) < tol
            break
        end

        X = X_new
    end

    return X
end

# Load grayscale image
image = load("grayscale_image.png")  # Load image
image = Gray.(image)  # Ensure grayscale
image_matrix = Float64.(channelview(image))  # Convert to matrix

# Create a mask with missing pixels (random 30% missing)
Random.seed!(42)
mask = rand(size(image_matrix)...) .> 0.3
corrupted_image = image_matrix .* mask  # Apply missing pixel mask

# Apply SVT for matrix completion
restored_image = singular_value_thresholding(corrupted_image, mask, tau=50)

# Plot results
plot1 = heatmap(image_matrix, title="Original Image", c=:grays, axis=false)
plot2 = heatmap(corrupted_image, title="Corrupted Image", c=:grays, axis=false)
plot3 = heatmap(restored_image, title="Restored Image", c=:grays, axis=false)

plot(plot1, plot2, plot3, layout=(1,3), size=(900,300))  # Display images
