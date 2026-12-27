within PWM3Phase.Types;
type Modification = enumeration(
  None "Pure sine signal",
  Over "Over-modulation",
  Add3 "Add 3rd harmonic",
  Flat "Flat top 60 deg",
  MinMax "SV (Min+Max)",
  DPWM0 "60° -30° shift cap.",
  DPWM1 "60°   0° shift ohm.",
  DPWM2 "60° +30° shift ind.",
  DPWM3 "30° x4",
  DPWMmin "120° lower rail",
  DPWMmax "120° upper rail")
  "Enumeration defining the modification of the reference signal";
