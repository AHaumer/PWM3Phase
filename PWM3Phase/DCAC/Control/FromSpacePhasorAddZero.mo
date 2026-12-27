within PWM3Phase.DCAC.Control;
block FromSpacePhasorAddZero
  "Convert space phasor to threephase with added zero system"
  extends Modelica.Blocks.Interfaces.MIMO(final nin=2, final nout=m);
  final parameter Integer m=3 "Number of phases";
  import Modelica.Constants.small;
  import Modelica.Constants.pi;
  import Modelica.Electrical.Polyphase.Functions.symmetricOrientation;
  import PWM3Phase.Types.Modification;
  parameter Modification modification=Modification.None
    "Modification of reference signal";
  parameter Real uMax "Maximum amplitude of signal = half of DC voltage";
protected
  parameter Modelica.Units.SI.Angle ot[m]=symmetricOrientation(m)
    "Orientation to construct inverse transformation matrix";
  parameter Real IT[m, 2]={{+cos(-ot[k]),-sin(-ot[k])} for k in 1:m}
    "Inverse transformation matrix";
  parameter SI.Angle gamma=if modification==Modification.DPWM0 then +pi/6
        elseif
            modification==Modification.DPWM2 then -pi/6 else 0
    "Aux. rotation angle";
  parameter Real rot[2, 2]={{+cos(gamma),-sin(gamma)},{+sin(gamma),+cos(gamma)}}
    "Auxiliary rotation matrix";
  Real upk "Length of input space phasor";
  Modelica.Units.SI.Angle phi "Angle of input space phasor";
  Real y1[3] "Transformed input without modification";
  Real yAux[3], yMax, yMin "Auxiliary, Max. and Min. of 3-phase signals";
  Real k1 "Modification factor";
  Real y0 "Zero system";
equation
  upk= (sqrt(u[1]^2 + u[2]^2))/uMax;
  phi= if upk <= small then 0 else atan2(u[2], u[1]);
  y1 =IT*u/uMax;
  yMax=max(y1);
  yMin=min(y1);
  yAux=IT*(rot*u)/uMax;
  k1=if modification == Modification.None then sqrt(3)/2 else 1;
  if modification == Modification.None then
    y0=0;
  elseif modification == Modification.Over then
    y0=0;
  elseif modification == Modification.Add3 then
    y0=-upk*k1/6*cos(3*phi);
  elseif modification == Modification.Flat then
    y0=-upk*sqrt(3)/2*(1/(2*pi)*cos(3*phi) - 1/(60*pi)*cos(9*phi) + 1/(280*pi)*cos(15*phi));
  elseif modification==Modification.MinMax then
    y0=-k1*(yMin + yMax)/2;
  elseif modification==Modification.DPWMmin then
    y0=-1 - yMin;
  elseif modification==Modification.DPWMmax then
    y0= 1 - yMax;
    /*
  elseif mode == DPWM_Mode.DPWM3 then
    u0 = if (u_max + u_min) >= 0.0 then (-1.0 - u_min) else (1.0 - u_max);
  else
    u0 = if (max(u_aux) + min(u_aux)) >= 0.0 then (1.0 - u_max) else (-1.0 - u_min);
    */
  elseif modification==Modification.DPWM3 then
    y0=if (max(yAux) + min(yAux))>=0. then (-1. - yMin) else (+1. - yMax);
  else//if modification==Modification.{DPWM0, DPWM1, DPWM2} then
    y0=if (max(yAux) + min(yAux))>=0. then (+1. - yMax) else (-1. - yMin);
  end if;
  y=k1*y1 + fill(y0, m);
  annotation (Documentation(info="<html>
<p>
Converts the space phasor at the input to threephase signals and adds a zero system:
</p>
<table>
<tr><td>None   </td><td>...</td><td>nothing added, pure sine</td></tr>
<tr><td>Over   </td><td>...</td><td>pure sine with oncreased amplitude, causes over-modulation</td></tr>
<tr><td>Add3   </td><td>...</td><td>add a third harmonic</td></tr>
<tr><td>Flat   </td><td>...</td><td>add harmonics 3,9,15 to achieve a 60&deg; flat top</td></tr>
<tr><td>MinMax </td><td>...</td><td>add <code>(min(u1,u2,u3)+max(u1,u2,u3))/2</code></td></tr>
<tr><td>DPWM0  </td><td>...</td><td>discontinuous pwm clamps 60&deg; -30&deg; shifted</td></tr>
<tr><td>DPWM1  </td><td>...</td><td>discontinuous pwm clamps 60&deg; at peak</td></tr>
<tr><td>DPWM2  </td><td>...</td><td>discontinuous pwm clamps 60&deg; +30&deg; shifted</td></tr>
<tr><td>DPWM3  </td><td>...</td><td>discontinuous pwm clamps 30&deg; x4</td></tr>
<tr><td>DPWMmin</td><td>...</td><td>discontinuous pwm clamps 120&deg; to lower rail</td></tr>
<tr><td>DPWMmax</td><td>...</td><td>discontinuous pwm clamps 120&deg; to upper rail</td></tr>
</table>
<p>
The goal of all methods is to increase the base harmonic without increasing the maximum.
</p>
</html>"), Icon(graphics={Text(
          extent={{-100,-110},{100,-130}},
          textColor={0,0,255},
          textString="%modification")}));
end FromSpacePhasorAddZero;
