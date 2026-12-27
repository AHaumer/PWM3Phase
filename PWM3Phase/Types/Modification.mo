within PWM3Phase.Types;
type Modification = enumeration(
  None "Pure sine signal",
  Over "Over-modulation",
  Add3 "Add 3rd harmonic",
  Flat "Flat top 60 deg",
  MinMax "SV (Min+Max)",
  DPWM0 "-30° cap.",
  DPWM1 "  0° ohm.",
  DPWM2 "+30° ind.",
  DPWM3 "mid. phase",
  DPWMmin "120° lower",
  DPWMmax "120° upper")
  "Enumeration defining the modification of the reference signal";
