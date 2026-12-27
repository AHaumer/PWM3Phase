within ;
package PWM3Phase "Demonstrate PWM methods"
  extends Modelica.Icons.Package;
  import Modelica.Units.SI;

  annotation (version="1.x.x dev",
    versionDate="2026-xx-xx",
    uses(Modelica(version="4.1.0")), Icon(graphics={
        Polygon(points={{36,0},{-34,50},{-34,-50},{36,0}}, lineColor={95,95,95}),
        Line(
          points={{36,50},{36,-52}},
          color={95,95,95}),
        Line(
          points={{-78,0},{80,0}},
          color={95,95,95})}),
    Documentation(info="<html>
<p>
This is a demonstration of pulse width modulation methods for threephase inverters.
</p>
<p>
&copy; <a href=\"mailto:anton.haumer@oth-regensburg.de\">Anton.Haumer@OTH-Regensburg.de</a>
</p>
</html>"));
end PWM3Phase;
