within PWM3Phase.ParameterRecords;
record InverterData "Parameters of an inverter drive"
  extends Modelica.Icons.Record;
  import Modelica.Constants.pi;
  parameter Modelica.Units.SI.Frequency fGrid=50 "Grid frequency";
  parameter Modelica.Units.SI.Voltage V_LL=400 "RMS line-to-line voltage";
  parameter Boolean idealSmoothing=true "Ideal smoothing or six-pulse DC voltage?";
  parameter Modelica.Units.SI.Voltage V_DC=sqrt(2)*V_LL*
    (if idealSmoothing then 1 else 3/pi) "DC voltage";
  parameter Modelica.Units.SI.Voltage V_max=2/3*V_DC*cos(pi/6)
    "Maximum space vector Y (incircle of hexagon)";
  parameter Modelica.Units.SI.Frequency f_sw=2500 "Switching frequency";
  parameter Modelica.Units.SI.Voltage V_nom=V_max/sqrt(2) "Nominal RMS voltage";
  parameter Modelica.Units.SI.Frequency f_nom=50 "Nominal frequency";
  annotation(defaultComponentPrefixes="parameter", Documentation(info="<html>
<p>
This parameter record calculates all necessary voltages of an inverter drive, as described in this 
<a href=\"modelica://PWM3Phase/Resources/Documents/PWM.pdf\">document</a>.
</p>
</html>"));
end InverterData;
