# Principles and Practices of Software Development (SWPP)

Seoul National University, Fall 2026.

Software engineering practice: a Django backend with a Kotlin Android client, LLM agents, spec-driven development, testing, and telemetry. This folder has my individual exercises; the team project is not included. Only the files I wrote are here: course-provided scaffolding (Django project settings, Android Gradle projects and manifests, `syllabus_data.py`, and the escape-room server's `game.py` and `tools.py`) is omitted, so the Android and agent folders do not build on their own.

## Contents

- [`ex1_django_kotlin`](ex1_django_kotlin/): Django views, URLs and models, then an Android client calling the API with Retrofit (includes a short demo video)
- [`ex2_agents`](ex2_agents/): LangGraph exercises: a simple graph, a ReAct agent, tool design, and an evaluation of agent configurations with reports
- [`ex3_escape_room`](ex3_escape_room/): an escape-room Android app (camera, view model, Retrofit) with a Python LLM game-master agent
- [`ex4_camera_location`](ex4_camera_location/): Android camera and location API demos
- [`ex5_sdd`](ex5_sdd/): spec-driven development with OpenSpec: proposal, design, specs and tasks for a to-do app, including archived changes
- [`ex6_testing`](ex6_testing/): unit and UI test specs for a to-do app, comparing hand-written and AI-written tests, with a report
- [`ex7_deep_agents`](ex7_deep_agents/): Deep Agents practice notebook and its generated write-up
- [`ex8_telemetry`](ex8_telemetry/): a beta-readiness metrics plan for the team app
