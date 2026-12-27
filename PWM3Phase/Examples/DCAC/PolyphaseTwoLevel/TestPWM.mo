within PWM3Phase.Examples.DCAC.PolyphaseTwoLevel;
model TestPWM "Comparison of pulse width modulation methods"
  extends Modelica.Icons.Example;
  parameter ParameterRecords.InverterData inverterData
    annotation (Placement(transformation(extent={{-90,60},{-70,80}})));
  parameter Modelica.Units.SI.Frequency fRef=50 "Reference frequency";
  parameter Real km(min=0, max=1)=1.0 "Modulation factor";
  parameter Modelica.Units.SI.Voltage VRef=km*inverterData.V_nom "Reference voltage";
  Modelica.Blocks.Sources.Cosine cosine(amplitude=sqrt(2)*VRef, f=fRef)
    annotation (Placement(transformation(extent={{-90,10},{-70,30}})));
  Modelica.Blocks.Sources.Sine sine(amplitude=sqrt(2)*VRef, f=fRef)
    annotation (Placement(transformation(extent={{-90,-30},{-70,-10}})));
  Modelica.Blocks.Routing.Multiplex2 multiplex2
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Utilities.SvpwmBlock svpwmBlock(
    fRef=fRef,
    km=km,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,70},{10,90}})));
  Utilities.IntersectiveBlock intersectiveBlock01(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.None,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Utilities.IntersectiveBlock intersectiveBlock02(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.Over,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));
  Utilities.IntersectiveBlock intersectiveBlock03(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.Add3,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,-20},{10,0}})));
  Utilities.IntersectiveBlock intersectiveBlock04(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.Flat,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));
  Utilities.IntersectiveBlock intersectiveBlock05(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.MinMax,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{-10,-80},{10,-60}})));
  Utilities.IntersectiveBlock intersectiveBlock06(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWM0,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,60},{70,80}})));
  Utilities.IntersectiveBlock intersectiveBlock07(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWM1,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,30},{70,50}})));
  Utilities.IntersectiveBlock intersectiveBlock08(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWM2,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,0},{70,20}})));
  Utilities.IntersectiveBlock intersectiveBlock09(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWM3,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,-30},{70,-10}})));
  Utilities.IntersectiveBlock intersectiveBlock10(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWMmin,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,-60},{70,-40}})));
  Utilities.IntersectiveBlock intersectiveBlock11(
    fRef=fRef,
    km=km,
    modification=PWM3Phase.Types.Modification.DPWMmax,
    inverterData=inverterData)
    annotation (Placement(transformation(extent={{50,-90},{70,-70}})));
equation
  connect(cosine.y, multiplex2.u1[1]) annotation (Line(points={{-69,20},{-60,20},
          {-60,6},{-52,6}}, color={0,0,127}));
  connect(sine.y, multiplex2.u2[1]) annotation (Line(points={{-69,-20},{-60,-20},
          {-60,-6},{-52,-6}}, color={0,0,127}));
  connect(multiplex2.y, svpwmBlock.u) annotation (Line(points={{-29,0},{-20,0},{
          -20,80},{-12,80}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock01.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,50},{-12,50}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock02.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,20},{-12,20}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock03.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-10},{-12,-10}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock04.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-40},{-12,-40}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock05.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-70},{-12,-70}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock06.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,70},{48,70}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock07.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,40},{48,40}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock08.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,10},{48,10}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock09.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,-20},{48,-20}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock10.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,-50},{48,-50}}, color={0,0,127}));
  connect(multiplex2.y, intersectiveBlock11.u) annotation (Line(points={{-29,0},
          {-20,0},{-20,-90},{40,-90},{40,-80},{48,-80}}, color={0,0,127}));
  annotation (experiment(
      StopTime=0.1,
      Interval=0.001,
      Tolerance=1e-07), Documentation(info="<html>
<p>
A reference space vector (formed by the two components of the space phasor) is applied to a space vector pwm and the intersective pwm methods. 
The resulting switching patterns are applied to three-phase twolevel bridges, fed by an ideal constant DC voltage.
The resulting voltages with reference to midpoint of floating star connections are measured.
</p>
</p>
The user has the choice between intersecctive pwm algorithms, compared to space vector pwm
</p>
<ul>
<li>intersective pwm without modification</li>
<li>intersective pwm with over-modulation</li>
<li>intersective pwm with added 3<sup>rd</sup> harmonic</li>
<li>intersective pwm with added harmonics 3,9,15 to achieve a 60&deg; flat top</li>
<li>intersective pwm with added <code>(min(u1,u2,u3)+max(u1,u2,u3))/2</code></li>
<li>DPWM0   discontinuous pwm clamps 60&deg; -30&deg; shifted</li>
<li>DPWM1   discontinuous pwm clamps 60&deg; at peak</li>
<li>DPWM2   discontinuous pwm clamps 60&deg; +30&deg; shifted</li>
<li>DPWM3   discontinuous pwm clamps 30&deg; x4</li>
<li>DPWMmin discontinuous pwm clamps 120&deg; to lower rail</li>
<li>DPWMmax discontinuous pwm clamps 120&deg; to upper rail</li>
</ul>
<p>
<p>
Note that the RMS of the SVPWM as well as the RMS of the intersective PWM (dependent on the choosen modification) are checked at the end of the simulation 
against analytical results. In case of deviations, the simulation is asserted with an appropriate message.
</p>
</html>"));
end TestPWM;
