within PWM3Phase.Examples.DCAC.PolyphaseTwoLevel;
model TestPWM "Comparison of pulse width modulation methods"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  import PWM3Phase.DCAC.Control.reduction;
  import PWM3Phase.Types.Modification;
  parameter Real epsilon=0.005 "Comparison threshold";
  parameter ParameterRecords.InverterData inverterData
    annotation (Placement(transformation(extent={{70,-10},{90,10}})));
  parameter Real km(min=0, max=1)=1.0 "Modulation factor";
  parameter Modelica.Units.SI.Voltage VRef=km*inverterData.V_nom "Reference voltage";
  parameter Modelica.Units.SI.Frequency fRef=50 "Reference frequency";
  SI.Voltage vRef[3]=intersectivePWM.fromSpacePhasorAddZero.y "Modified reference voltages";
  Real reductionFactor=
    if intersectivePWM.modification==Modification.None then sqrt(3)/2 elseif
    intersectivePWM.modification==Modification.Over then reduction(km) else 1;
  output Real ratio1=h01V1.y_rms/inverterData.V_nom
    "Back-calculated modulation factor SVPWM";
  output Real ratio2=h01V2.y_rms/inverterData.V_nom
    "Back-calculated modulation factor IntersectivePWM (no over-modulation)";
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcPos(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,78})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcNeg(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,-70})));
  Modelica.Electrical.Analog.Basic.Ground groundSource annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-90,0})));
  Modelica.Electrical.PowerConverters.DCAC.Polyphase2Level
                                       multiPhase2Level1
    annotation (Placement(transformation(extent={{-10,70},{10,90}})));
  PWM3Phase.DCAC.Control.SVPWM       svPWM(uMax=2/3*inverterData.V_DC, f=
        inverterData.f_sw)                                        annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,50})));
  Modelica.Electrical.Polyphase.Sensors.VoltageSensor voltageSensor1
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={40,80})));
  Modelica.Blocks.Math.Harmonic h01V1(f=fRef, k=1)
    annotation (Placement(transformation(extent={{70,70},{90,90}})));
  Modelica.Blocks.Sources.Cosine cosine(amplitude=sqrt(2)*VRef, f=fRef)
    annotation (Placement(transformation(extent={{-60,10},{-40,30}})));
  Modelica.Blocks.Sources.Sine sine(amplitude=sqrt(2)*VRef, f=fRef)
    annotation (Placement(transformation(extent={{-60,-30},{-40,-10}})));
  Modelica.Electrical.Polyphase.Basic.Star star1 annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={40,50})));
  Modelica.Electrical.Analog.Basic.Resistor resistor1(R=1e6) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={40,20})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={50,0})));
  Modelica.Electrical.PowerConverters.DCAC.Polyphase2Level
                                       multiPhase2Level2
    annotation (Placement(transformation(extent={{-10,-70},{10,-90}})));
  PWM3Phase.DCAC.Control.IntersectivePWM       intersectivePWM(
    uMax=inverterData.V_DC/2,
    f=inverterData.f_sw,
    modification=PWM3Phase.Types.Modification.MinMax)
                         annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={0,-48})));
  Modelica.Electrical.Polyphase.Sensors.VoltageSensor voltageSensor2
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={40,-80})));
  Modelica.Blocks.Math.Harmonic h01V2(f=fRef, k=1)
    annotation (Placement(transformation(extent={{70,-70},{90,-90}})));
  Modelica.Electrical.Polyphase.Basic.Star star2 annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={40,-50})));
  Modelica.Electrical.Analog.Basic.Resistor resistor2(R=1e6) annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={40,-20})));
  Modelica.Blocks.Math.TotalHarmonicDistortion thd1(f=fRef)
    annotation (Placement(transformation(extent={{70,40},{90,60}})));
  Modelica.Blocks.Math.TotalHarmonicDistortion thd2(f=fRef)
    annotation (Placement(transformation(extent={{70,-40},{90,-60}})));
equation
  when terminal() then
    assert(abs(ratio1 - km)<epsilon, "rms of svPWM wrong");
    assert(abs(ratio2 - km*reductionFactor)<epsilon, "rms of intersectivePWM wrong");
  end when;
  connect(svPWM.fire_p, multiPhase2Level1.fire_p)
    annotation (Line(points={{-6,61},{-6,68}}, color={255,0,255}));
  connect(svPWM.fire_n, multiPhase2Level1.fire_n)
    annotation (Line(points={{6,61},{6,68}}, color={255,0,255}));
  connect(dcNeg.n, multiPhase2Level1.dc_n) annotation (Line(points={{-80,-80},{-30,
          -80},{-30,74},{-10,74}}, color={0,0,255}));
  connect(dcPos.p, multiPhase2Level1.dc_p) annotation (Line(points={{-80,88},{-20,
          88},{-20,86},{-10,86}}, color={0,0,255}));
  connect(dcPos.n, groundSource.p)
    annotation (Line(points={{-80,68},{-80,0}}, color={0,0,255}));
  connect(groundSource.p, dcNeg.p)
    annotation (Line(points={{-80,0},{-80,-60}}, color={0,0,255}));
  connect(voltageSensor1.v[1], h01V1.u)
    annotation (Line(points={{51,80},{68,80}}, color={0,0,127}));
  connect(multiPhase2Level1.ac, voltageSensor1.plug_p)
    annotation (Line(points={{10,80},{20,80},{20,90},{40,90}},
                                               color={0,0,255}));
  connect(cosine.y, svPWM.u[1])
    annotation (Line(points={{-39,20},{0.5,20},{0.5,38}}, color={0,0,127}));
  connect(sine.y, svPWM.u[2]) annotation (Line(points={{-39,-20},{-0.5,-20},{-0.5,
          38}}, color={0,0,127}));
  connect(voltageSensor1.plug_n, star1.plug_p)
    annotation (Line(points={{40,70},{40,60}}, color={0,0,255}));
  connect(star1.pin_n, resistor1.p)
    annotation (Line(points={{40,40},{40,30}}, color={0,0,255}));
  connect(resistor1.n, ground.p)
    annotation (Line(points={{40,10},{40,0}}, color={0,0,255}));
  connect(dcNeg.n, multiPhase2Level2.dc_n) annotation (Line(points={{-80,-80},{-30,
          -80},{-30,-74},{-10,-74}}, color={0,0,255}));
  connect(dcPos.p, multiPhase2Level2.dc_p) annotation (Line(points={{-80,88},{-20,
          88},{-20,-86},{-10,-86}}, color={0,0,255}));
  connect(intersectivePWM.fire_p, multiPhase2Level2.fire_p)
    annotation (Line(points={{-6,-59},{-6,-68}}, color={255,0,255}));
  connect(intersectivePWM.fire_n, multiPhase2Level2.fire_n)
    annotation (Line(points={{6,-59},{6,-68}}, color={255,0,255}));
  connect(cosine.y, intersectivePWM.u[1])
    annotation (Line(points={{-39,20},{0.5,20},{0.5,-36}}, color={0,0,127}));
  connect(sine.y, intersectivePWM.u[2]) annotation (Line(points={{-39,-20},{
          -0.5,-20},{-0.5,-36}},
                            color={0,0,127}));
  connect(ground.p, resistor2.n)
    annotation (Line(points={{40,0},{40,-10}}, color={0,0,255}));
  connect(resistor2.p, star2.pin_n)
    annotation (Line(points={{40,-30},{40,-40}}, color={0,0,255}));
  connect(multiPhase2Level2.ac, voltageSensor2.plug_p) annotation (Line(points={
          {10,-80},{20,-80},{20,-90},{40,-90}}, color={0,0,255}));
  connect(voltageSensor2.plug_n, star2.plug_p)
    annotation (Line(points={{40,-70},{40,-60}}, color={0,0,255}));
  connect(h01V2.u, voltageSensor2.v[1])
    annotation (Line(points={{68,-80},{51,-80}}, color={0,0,127}));
  connect(voltageSensor1.v[1], thd1.u) annotation (Line(points={{51,80},{60,80},
          {60,50},{68,50}}, color={0,0,127}));
  connect(voltageSensor2.v[1], thd2.u) annotation (Line(points={{51,-80},{60,
          -80},{60,-50},{68,-50}}, color={0,0,127}));
  annotation (experiment(
      StopTime=0.1,
      Interval=0.001,
      Tolerance=1e-07), Documentation(info="<html>
<p>
A reference space vector (formed by the two components of the space phasor) is applied to a space vector pwm and an intersective pwm. 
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
Measurements:
</p>
<ul>
<li><code>h01V1.y_rms</code> shows the root mean square of the base harmonic achieved by SVPWM.</li>
<li><code>h01V2.y_rms</code> shows the root mean square of the base harmonic achieved by intersective PWM (and the choosen modification).</li>
<li><code>thd1.y</code> shows the total harmonic distortion of the voltage achieved by SVPWM.</li>
<li><code>thd2.y</code> shows the total harmonic distortion of the voltage achieved by intersective PWM (and the choosen modification).</li>
</ul>
<p>
Note that the RMS of the SVPWM as well as the RMS of the intersective PWM (dependent on the choosen modification) are checked at the end of the simulation 
against analytical results. In case of deviations, the simulation is asserted with an appropriate message.
</p>
</html>"));
end TestPWM;
