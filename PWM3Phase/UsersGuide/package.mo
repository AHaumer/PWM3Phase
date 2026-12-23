within PWM3Phase;
package UsersGuide "User's Guide"
   extends Modelica.Icons.Information;

   annotation (DocumentationClass=true, Documentation(info="<html>
<p>
These models extends the Modelica Standard Library 
<a href=\"https://github.com/modelica/ModelicaStandardLibrary/pull/4812\">PR 4812</a> 
to investigate different pulse width modulation methods, 
including investigation the effect of adding a zero component 
on the results of intersective pwm, with the goal to increase the base harmonic 
but to decrease the peak value to avoid over-modulation.<br>
The structure of <a href=\"modelica://Modelica.Electrical.PowerConverters\">Modelica.Electrical.PowerConverters</a> is kept.
</p>
<p>
The relationships between voltages of a threephase inverter are documented  
<a href=\"modelica://PWM3Phase.UsersGuide.DCACConcept\">in this part of the User's Guide</a> and in this
<a href=\"modelica://PWM3Phase/Resources/Documents/PWM.pdf\">document</a>.
</p>
</html>"));
end UsersGuide;
