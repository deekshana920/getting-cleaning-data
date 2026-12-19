# Code Book

## Source data

UCI Human Activity Recognition Using Smartphones Dataset. Data collected from the accelerometer and gyroscope of a Samsung Galaxy S smartphone, from 30 volunteers doing 6 activities.

## Identifiers

- `subject`: volunteer ID (1 to 30)
- `activity`: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

## Measurements

The remaining 86 columns are the mean and standard deviation measurements, each averaged per subject and activity.

Naming:

- Prefix `Time` = time domain signal
- Prefix `Frequency` = frequency domain signal (FFT)
- `Accelerometer` = accelerometer signal
- `Gyroscope` = gyroscope signal
- `Magnitude` = magnitude of the signal
- `Mean` = mean value, `STD` = standard deviation
- `X`, `Y`, `Z` = axis direction

## Units

- Accelerometer: standard gravity units (g)
- Gyroscope: radians/second
- All values are normalized, between -1 and 1

## Transformations

1. Training and test sets merged (10299 rows).
2. Only columns containing mean and std kept.
3. Activity codes replaced with activity names.
4. Column names made descriptive.
5. Data grouped by subject and activity and averaged (180 rows).