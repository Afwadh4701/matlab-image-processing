# Image processing in MATLAB

**[Explore the boundary comparison](https://afwadh4701.github.io/#project/image-processing)**

**Afwadh Vezhapilly Basheer** · Heriot-Watt University Dubai · B31SE

How much information can I discard before a shape becomes hard to recognise? I explored this with Fourier descriptors, then compared image compression methods and tested how well three skeleton extraction methods preserve the branches of a shape.

## Reconstructing a boundary

I traced 44 points around a cross and kept the Fourier coefficients with the largest magnitudes. Two coefficients produce a nearly circular outline. Four reveal the arms. With ten, the **RMS displacement falls to 0.017 pixels**.

![Original 44-point cross and four Fourier reconstructions. The root mean square displacement falls from 1.248 pixels with two coefficients to 0.017 pixels with ten.](descriptor-comparison.png)

The plot comes from a separate numerical check of the same 44 points. Each error is the root mean square distance between corresponding points in the original and reconstructed boundaries.

### Try the two self-contained examples

Start MATLAB in the project root and save open work first. The original scripts clear the workspace and close figures. Neither example requires an image download.

```matlab
cd('transforms')
haar_roundtrip
fourier_boundary
```

The [Haar example](transforms/haar_roundtrip.m) prints the reconstruction errors for two eight-sample signals. The [Fourier example](transforms/fourier_boundary.m) plots the original boundary and the four approximations.

## Experiments and findings

| Experiment | What I measured or observed |
| --- | --- |
| [Enhancement and recognition](enhancement) | Compared local and global contrast, enhanced a low-light scene and tested deblurring. A fully connected classifier reached **93.08% validation accuracy** in one four-epoch run on handwritten digits. |
| [Skeleton extraction](skeletons) | Compared a heat-based method, MATLAB’s `bwskel` and Zhang–Suen thinning on nine masks. All three captured five fingers in the hand image. The heat-based method introduced more short branches along animal limbs. |
| [Segmentation](transforms/intensity_segmentation.m) | Six intensity clusters revealed more detail than three but also divided smooth regions. Opening the three-cluster foreground mask removed small regions while retaining larger ones. |
| [Transform compression](transforms/transform_compression.m) | Compared FFT, DCT, Haar and db4 over six coefficient retention settings from 0.5% to 50% using PSNR and SSIM. At 1% on the cameraman image, db4 produced smoother results than Haar. |

## Check a reconstruction

The [boundary script](transforms/fourier_boundary.m) orders the coefficients by magnitude. For each setting I compare the original complex coordinates with the inverse transform of the retained coefficients. The root mean square displacement is the square root of the mean squared distance between corresponding points.

The boundary example runs on its own binary shape. For the separate [compression experiment](transforms/transform_compression.m), add the image folder to the MATLAB path as shown below. This distinction matters when reproducing the examples on a new machine.

## Run the image experiments

Set the current folder to the project root before each row. Run each example separately so you can inspect its figures. The image experiments use the Image Processing Toolbox.

| Folder | Commands and input data |
| --- | --- |
| `enhancement` | Run `nonlinear_filter`, `low_light`, `local_equalisation`, `notch_filter`, `wiener_restoration` or `iterative_restoration`. The five required images are in this folder. |
| `enhancement` | Run `digit_classifier` with Deep Learning Toolbox and MATLAB’s local `DigitDataset`. The script samples 750 examples per digit for training and uses the rest for validation. The split is random. |
| `skeletons` | Run `compare_skeletons` on all nine included masks or `dist4skeleton` for the hand example. Keep the `binary_images` folder beside the scripts. |
| `transforms` | Run `intensity_segmentation` with the MATLAB sample `peppers.png` and Statistics and Machine Learning Toolbox for `kmeans`. |
| `transforms` | Use the commands below for the comparison. Wavelet Toolbox is required. |

```matlab
addpath(fullfile(pwd,'enhancement'))
cd('transforms')
transform_compression
```

## Interpreting the results

- The recognition result comes from the original validation run. A new random split can give a different score.
- The [notch filter](enhancement/notch_filter.m) uses fixed coordinates. A separate spectrum check found two strong off-axis peaks outside those masks, so residual periodic noise is possible.
- The [iterative deblurring script](enhancement/iterative_restoration.m) uses the label ISRA in its figures. The update backprojects an observed-to-predicted ratio, which follows the Richardson–Lucy form. I describe it here as iterative restoration.
- The compression settings measure retained coefficients. File sizes depend on how the coefficients are encoded.

## Credits and scope

These experiments formed part of my Image Processing coursework. The original MATLAB source is preserved under descriptive filenames. The chart and documentation were prepared separately for this portfolio. The recorded results come from the coursework and the numerical checks described above. The published package has not been rerun in MATLAB.

The shape comparison uses supplied distance and demonstration code, a Zhang–Suen reference implementation and [Peter Kovesi’s hysteresis thresholding function](skeletons/hysthresh.m). Its original copyright and permission notice are intact. The embedded credit in `cameraman.tif` identifies MathWorks as its distributor with permission from MIT. Sample images and reference routines remain the work of their respective creators.
