# Data Card — Assignment 1
A data card documents how a dataset came to exist. Anyone reading it should be
able to judge whether your results would transfer to their setting, and to
repeat your collection. Fill in **both** parts.

---

## Part A — Inertial

| Field | Your answer                                                                                                       |
|---|-------------------------------------------------------------------------------------------------------------------|
| Sensors used (accelerometer / gyroscope / both) | Both                                                                                                              |
| Acceleration CSV selected (`Accelerometer.csv` or `AccelerometerUncalibrated.csv`) | AccelerometerUncalibrated.csv                                                                                     |
| Acceleration interpretation (gravity removed / includes gravity) and how you verified it | Includes gravity; Verified as standing acceleration was 1g                                                        |
| Logging app and version | Sensor Logger 1.67.1                                                                                              |
| Phone model and OS version | iPhone 14 Pro Max, iOS 27.0                                                                                       |
| Nominal sampling rate (Hz) | 100Hz                                                                                                             |
| **Actual** mean sampling rate you measured (Hz) | 100.2 Hz                                                                                                          |
| Classes (list them) | Heel_Raises, Sitting, Stairs, Standing, Walking                                                                   |
| Instances per class | Heel_Raises: 2, Sitting: 2, Stairs: 2, Standing: 2, Walking:3                                                     |
| Number of sessions, and when each was recorded | Session 1 (Oct 10): Heel_Raises 12:48, Sitting 09:55, Stairs 13:49, Standing 12:25, Walking 09:48; Session 2 (Oct 10): Heel_Raises 13:35, Sitting 13:27, Stairs 17:33, Standing 12:32, Walking 10:29 and 10:36               |
| Device placements or positions used | Left Pocket                                                                                                       |
| Continuous recording duration per activity and session (minutes) | Heel_Raises: Session 1 ~5.99, Session 2 ~5.84; Sitting: ~8.02, ~5.79; Stairs: ~5.87, ~5.55; Standing: ~6.47, ~6.32; Walking: Session 1 ~5.84, Session 2 ~6.83 and ~3.59 |
| Total duration per activity across sessions (minutes) | Heel_Raises: ~11.83 minutes, Sitting: ~13.81 minutes, Stairs: ~11.42 minutes, Standing: ~12.78 minutes, Walking: ~16.26 minutes |

**Labelling protocol.** How did you know which samples belong to which class?
(e.g. started/stopped the recorder per activity, kept a timed script, annotated
afterwards from a video.) State how accurate you believe the label boundaries are.

> started/stopped the recorder per activity

**Anything that went wrong.** Dropped samples, a session you discarded, a class
that turned out to be harder to perform consistently than expected.

> I did take the elevator for session1 for walking, rest was controlled. The only class that was harder to perform consistently were heel raises due to my calves hurting mid-way sometimes...

---

## Part B — Orientation-normalised Magnetic Sensing

| Field | Your answer                                                                                                                                                                                      |
|---|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Sensors used: Orientation and Magnetometer | Both                                                                                                                                                                                             |
| Logging app and version | Sensor Logger 1.67.1                                                                                                                                                                             |
| Phone model and OS version | iPhone 14 Pro Max, iOS 27.0                                                                                                                                                                      |
| Nominal sampling rate (Hz) | 100Hz                                                                                                                                                                                            |
| **Actual** mean sampling rate you measured (Hz) | 100.2Hz                                                                                                                                                                                          |
| Labelled spaces (list them) | Living_Room, My_Room, Stairs, Terrace, Toilet                                                                                                                                                    |
| Number of sessions, and when each was recorded | Session 1 (Oct 10): My_Room 12:56, Living_Room 13:13, Stairs 13:49, Terrace 14:08, Toilet 17:59. Session 2 (Oct 10): Living_Room 15:01, My_Room 16:47, Terrace 17:18, Stairs 17:33, Toilet 19:16 |
| Continuous recording duration per space and session (minutes) | Living_Room: Session 1 ~5.90, Session 2 ~5.80; My_Room: ~7.60, ~5.36; Stairs: ~5.87, ~5.55; Terrace: ~5.11, ~5.86; Toilet: ~5.04, ~5.44 |
| Total duration per space across sessions (minutes) | Living_Room: ~11.70 minutes, My_Room: ~12.96 minutes, Stairs: ~11.42 minutes, Terrace: ~10.97 minutes, Toilet: ~10.47 minutes |
| Phone placement used during each recording | Left Pocket                                                                                                                                                                                      |
| Planned path repeated within each labelled space | Pathed in straight line for each environment, except stairs                                                                                                                                      |

**Before you looked at the data (Q4).** What did you expect the projected magnetic
field to respond to in each space, and why?

> Since metal and electric fields bend the natural magnetic field, i expected more metal + more devices = more distortions. Hence, in descending order or hinderous, I project: My_Room, Living Room, Toilet, Stairs and Terrace... 

**What actually happened.** Did the signal behave as you predicted? If not, what
was it responding to instead?

> _your answer_

**Environment description.** For Part B the space *is* part of the experiment.
Describe its size, furniture, nearby metal structure, and whether people or metal
objects moved through the area during recording.

> Living_Room: Large size, Many furnitures (Various Home applicances e.g. TV, sofa, Coffee machine, AC etc.),  2 people moving <br> My_Room: Medium size, Lots of furniture and nearby metal structures (such as TV, monitor, speakers, computers etc.), no people or objects moved when recording. <br> Stairs: Large size, hand railings and bikes, no people moved through the area during recording. <br> Terrace: Small size, Lights and Rails, no people or objects moved. <br> Toilet: Small size, standard toilet furniture(?) + bidet, no people or objects moved in the area.