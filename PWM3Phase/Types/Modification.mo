within PWM3Phase.Types;
type Modification = enumeration(
  None "Pure sine signal",
  Over "Over-modulation",
  Add3 "Add 3rd harmonic",
  Flat "Flat top 60 deg",
  MinMax "Min and Max")
  "Enumeration defining the modification of the reference signal";
