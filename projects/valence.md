---
layout: project
title: Valence
summary: FRC robot with intake, indexer, and hooded shooter tasked with ball through-put efficiency and accuracy.

type: [Hardware, Software]   # any of: Hardware, Software
status: past      # current or past
date: 2026-01-01  # only month + year are shown
difficulty: 8       # 1-10 (1-3 green, 4-7 orange, 8-10 red)
skills: [Java, Motor Control, Simulation, PhotonVision, OnShape]
relevance: 10
---

Vantage is a 26.5" x 26.5" robot designed to efficiently intake and shoot rubber balls into a high target. The core idea of our design was to make the shooting process fully autonomous while the driver takes charge only of intake movement. 

As the software lead, I designed code to consistently aim a turrent and hooded shooter to the correct target no matter the location, using vision-assisted odometry relying on physical April Tags. Motors were controlled using Motion Magic with voltage control and tuned in simulation. I used the AdvantageScope program to conduct analysis on data collected through matches and troubleshoot mechanical/software issues. 

The competition furthermore involved an autonomous phase, where I programmed automatic scoring using PathPlanner and previously-implemented robot commands.

I was also involved in designing and CADing physical enclosures for vision-related hardware.

**Tech Binder:** [Vantage Tech Binder](https://drive.google.com/file/d/11FenNFCX193eDXMNH797GWjGFyo1umY2/view)

**Code:** [GitHub repo](https://github.com/iron-claw-972/FRC2026)