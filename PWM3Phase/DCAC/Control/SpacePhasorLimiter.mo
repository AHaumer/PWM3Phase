within PWM3Phase.DCAC.Control;
block SpacePhasorLimiter "Limits length of space phasor"
  extends Modelica.Blocks.Interfaces.MIMOs(final n=2);
  parameter Real uMax "Maximum length of space phasor";
protected
  Real len=sqrt(u[1]^2 + u[2]^2);
equation
  y = u*(if noEvent(len<uMax) then 1 else uMax/len);
end SpacePhasorLimiter;
