# Low-Rank Matrix Completion for Image Reconstruction

Group project for the *Mathematical Modelling* course at FRI, University of Ljubljana, by **Oskar Žerak Urbanc** and **Martin Hovnik**.

We treat an image as a matrix, remove a random fraction of its pixels (20–80%) and recover them by assuming the image is approximately low-rank. The missing entries are filled in with the Singular Value Thresholding (SVT) algorithm ([Cai, Candès & Shen](https://arxiv.org/abs/0810.3286)), which approximates nuclear-norm minimization with partial SVDs, implemented in Julia. After SVT we copy the known pixels back in and smooth only the reconstructed pixels with a 3×3 mean filter. We evaluated the method on grayscale and RGB images (nature, text, handwriting, food, mountains, Mona Lisa) using relative error, RSE and PSNR.

📄 **Full report:** [docs/report.pdf](docs/report.pdf)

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

<img src="metrics_graphs/mona_lisa_errors.png" width="700" alt="Mona Lisa error metrics">

<img src="metrics_graphs/mona_lisa_psnr.png" width="700" alt="Mona Lisa PSNR">

**Takeaway:** with the mean filter, the relative error grows from 3% to 25% and PSNR falls from 44 dB to 25 dB as corruption increases from 20% to 80%, so the Mona Lisa stays good quality up to about 60% missing pixels. The mean filter helps most when few pixels are missing: at 20% it cuts the error from 8% to 3% (+9.7 dB), at 80% only from 30% to 25% (+1.8 dB). On the missing pixels alone (dashed lines), SVT's error is the same at 40% corruption as at 20% (18%, 27.5 dB).

## Repository structure

- [`mcp.ipynb`](mcp.ipynb): the method: pixel corruption, the SVT algorithm (`SVT`), the mean filter (`mean_filter`) and the experiment loop that produces the reconstructions.
- [`metrics.ipynb`](metrics.ipynb): RE, RSE and PSNR (whole image and missing pixels only) for every experiment, plus the graphs.
- One folder per image (e.g. [`mona_lisa/`](mona_lisa/), [`nature_200x300/`](nature_200x300/)): the original, corrupted images, reconstructions (SVT and SVT + mean filter) and `metrics.txt`.
- [`metrics_graphs/`](metrics_graphs/): error and PSNR graphs for each image.
- [`docs/report.pdf`](docs/report.pdf): the full project report.
