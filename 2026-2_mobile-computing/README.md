# Mobile Computing and Its Applications

Seoul National University, Fall 2026.

Mobile and ubiquitous computing: sensing on phones, on-device machine learning, and model compression for mobile hardware.

## Contents

- [`assignment1_sensing`](assignment1_sensing/): activity recognition from phone accelerometer and gyroscope data (walking, stairs, sitting, standing, heel raises) and room recognition from orientation-normalised magnetometer data, evaluated leave-one-session-out. Includes the notebook, the data card and the report; the raw sensor recordings (about 110 MB) are not included, so the notebook shows saved outputs but will not rerun without them.
- [`assignment2_model_optimization`](assignment2_model_optimization/): pruning and quantizing a neural network, exporting it to LiteRT (`.tflite`), and benchmarking latency and accuracy on a Galaxy S22. Includes the notebook, both models and the report.

The course mini-project, AIRENDIL Mobile (contact-free heart-rate sensing over WiFi), is in its own repository: [justaoj/airendil-mobile](https://github.com/justaoj/airendil-mobile).
