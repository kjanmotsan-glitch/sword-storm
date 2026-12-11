# Open-source ideas adapted into Sword Storm

## leonardo-carnevalli/hand-gesture-3d (MIT)
- One Euro filter structure and tuning philosophy
- Time-based gesture debouncer (holdMs)
- Pose features: continuous finger extension ratios, pinch/reach
- Classifier hysteresis (pinch enter/exit)

## DDXPlayz/webcam-hand-gesture-ar (MIT)
- One Euro filter (adaptive cutoff)
- Gesture engine frame hysteresis and start/move/end events
- Two-hand conflict resolution patterns

Patterns were reimplemented inline for a single-file demo rather than vendoring full modules.
