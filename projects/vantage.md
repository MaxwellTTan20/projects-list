---
layout: project
title: Vantage
summary: FRC robot tasked with intaking + placing "corals" and "algae" gamepieces.
type: [Hardware, Software]   # any of: Hardware, Software
status: past      # current or past
date: 2025-01-01  # only month + year are shown
difficulty: 7       # 1-10 (1-3 green, 4-7 orange, 8-10 red)
skills: [Java, Motor Control, Simulation, PhotonVision, OnShape]
---

Vantage is a 26.5" x 26.5" robot designed to manipulate PVC-pipe and large rubber ball gamepieces. It is composed of a intake, indexer, and an end-effector attached to a 3-stage elevator.

The most notable ad-vantage to Vantage was its effective vision alignment, which uses PhotonVision running on 2 Orange Pis to see AprilTags
while aligning. This allowed the driver to have an automated scoring system employing Kalman filter combined with the drivetrain’s odometry.

Just like Valence, Vantage had a programmed autonomous phase, where Pathplanner was used to created a fully automated scoring path.

**Tech Binder:** [Vantage Tech Binder](https://drive.google.com/file/d/1eGLlCqQb2JYVSEDOGOtdVhU9X5fsgjOp/view)

**Code:** [GitHub repo](https://github.com/iron-claw-972/FRC2025)