---
layout: project
title: CapyCoach
summary: An AI app that watches you work out through your camera and gives the coaching that a personal trainer would, but in real time and with its own voice.
type: [Software]   # any of: Hardware, Software
status: past      # current or past
date: 2026-05-01  # only month + year are shown
difficulty: 8       # 1-10 (1-3 green, 4-7 orange, 8-10 red)
skills: [Python, Firebase, Flutter, MediaPipe, Pytorch, ElevenLabs, Figma]
relevance: 7
---

CapyCoach was my app submission for the HackDavis 2026 hackathon at UC Davis. It helps lifters train with more awareness by using a camera feed to analyze exercise form, count reps, provide coaching feedback, save workout history, and turn progress into a small capybara reward loop. 

The core pipeline runs on a Flask backend that receives video frames from the Flutter mobile app. We use MediaPipe Pose Landmarker to extract 33 body keypoints per frame. Then our analyzer:

(1) Process a state machine (for example, standing vs squatting, up vs down) to detect rep boundaries

(2) Buffers the landmark trajectory for each rep

(3) Determines geometric features at the deepest frame: knee angle for depth, hip-shoulder-knee for torso lean, descent and ascent timing for tempo

(4) Send structured rep data to Claude, which generates short voice feedback

(5) Speaks the feedback through ElevenLabs TTS on the phone

The Flutter frontend handles auth (Firebase), workout selection, the capybara progression system, session summaries, and stats history.

Our app won the best interdisciplinary project track award out of dozens of college-student-developed projects.

**DevPost Link:** [CapyCoach DevPost](https://devpost.com/software/liftcoach)

**Code:** [GitHub repo](https://github.com/MaxwellTTan20/CapyCoach)