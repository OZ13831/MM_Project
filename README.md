# Low-Rank Matrix Completion for Image Reconstruction

Group project for the *Mathematical Modelling* course at FRI, University of Ljubljana, by **Oskar Žerak Urbanc** and **Martin Hovnik**.

We treat an image as a matrix, remove a random fraction of its pixels (20–80%) and recover them by assuming the image is approximately low-rank. The missing entries are filled in with the Singular Value Thresholding (SVT) algorithm ([Cai, Candès & Shen](https://arxiv.org/abs/0810.3286)), which approximates nuclear-norm minimization with partial SVDs, implemented in Julia. After SVT we copy the known pixels back in and smooth only the reconstructed pixels with a 3×3 mean filter. We evaluated the method on grayscale and RGB images (nature, text, handwriting, food, mountains, Mona Lisa) using relative error, RSE and PSNR.

## Example: Mona Lisa with 60% of pixels removed

<table>
  <tr>
    <th align="center">Original</th>
    <th align="center">Corrupted (60% missing)</th>
    <th align="center">Reconstructed (SVT + mean filter)</th>
  </tr>
  <tr>
    <td><img src="mona_lisa/mona_lisa.png" width="250" alt="Original"></td>
    <td><img src="mona_lisa/mona_lisa_RGB_corr_0.6.png" width="250" alt="Corrupted"></td>
    <td><img src="mona_lisa/mona_lisa_RGB_MF_0.6.png" width="250" alt="Reconstructed"></td>
  </tr>
</table>

## Metrics: Mona Lisa (RGB)

Reconstruction quality across corruption levels (20–80% missing), with and without the mean filter. Solid lines are computed over the whole image, dashed lines over the missing pixels only.

<table>
  <tr>
    <td><img src="metrics_graphs/mona_lisa_errors.png" width="450" alt="Mona Lisa error metrics"></td>
    <td><img src="metrics_graphs/mona_lisa_psnr.png" width="450" alt="Mona Lisa PSNR"></td>
  </tr>
</table>
