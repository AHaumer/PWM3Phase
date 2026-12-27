within PWM3Phase.Examples.DCAC.PolyphaseTwoLevel;
model ThreePhaseTwoLevel_PWM "Test of pulse width modulation methods"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter ParameterRecords.InverterData inverterData
    annotation (Placement(transformation(extent={{-90,40},{-70,60}})));
  parameter Modelica.Units.SI.Frequency fRef=50 "Reference frequency";
  Modelica.Blocks.Sources.Constant refFrequ(k=fRef)
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));
  Modelica.Electrical.Machines.Utilities.VfController vfController(
    VNominal=inverterData.V_nom,
    fNominal=inverterData.f_nom,  BasePhase=pi/2)
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  Modelica.Electrical.Machines.SpacePhasors.Blocks.ToSpacePhasor toSpacePhasorRef
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
  PWM3Phase.DCAC.Control.PWM pwm(
    pwmType=Modelica.Electrical.PowerConverters.Types.PWMType.SVPWM,
    uMax=inverterData.V_DC/2,
    f=inverterData.f_sw)
            annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,20})));
  Modelica.Electrical.PowerConverters.DCAC.Polyphase2Level multiPhase2Level
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcPos(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-40,70})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcNeg(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-40,30})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,50})));
  Modelica.Electrical.Polyphase.Sensors.PotentialSensor potentialSensor
    annotation (Placement(transformation(extent={{22,40},{42,60}})));
  Modelica.Blocks.Math.Harmonic harmonic(f=fRef, k=1)
    annotation (Placement(transformation(extent={{60,40},{80,60}})));
  Modelica.Electrical.Machines.SpacePhasors.Blocks.ToSpacePhasor toSpacePhasor
    annotation (Placement(transformation(extent={{-40,-50},{-20,-30}})));
  Modelica.Blocks.Sources.RealExpression rotationAngle(y=vfController.x)
    annotation (Placement(transformation(extent={{-70,-70},{-50,-50}})));
  Modelica.Electrical.Machines.SpacePhasors.Blocks.Rotator rotator
    annotation (Placement(transformation(extent={{-12,-50},{8,-30}})));
  Modelica.Blocks.Continuous.Filter filterdq[2](
    each init=Modelica.Blocks.Types.Init.InitialOutput,
    each analogFilter=Modelica.Blocks.Types.AnalogFilter.CriticalDamping,
    y_start={inverterData.V_nom*sqrt(2),0},
    each order=2,
    each f_cut=0.5*fRef)
    annotation (Placement(transformation(extent={{20,-50},{40,-30}})));
  Modelica.Electrical.Machines.SpacePhasors.Blocks.ToPolar toPolar
    annotation (Placement(transformation(extent={{60,-50},{80,-30}})));
  Modelica.Blocks.Continuous.Filter filter3phase[3](
    each init=Modelica.Blocks.Types.Init.InitialOutput,
    each analogFilter=Modelica.Blocks.Types.AnalogFilter.CriticalDamping,
    each order=2,
    each f_cut=0.1*inverterData.f_sw)
    annotation (Placement(transformation(extent={{60,10},{80,30}})));
equation
  connect(pwm.fire_p, multiPhase2Level.fire_p)
    annotation (Line(points={{-6,31},{-6,38}},        color={255,0,255}));
  connect(pwm.fire_n, multiPhase2Level.fire_n)
    annotation (Line(points={{6,31},{6,38}},          color={255,0,255}));
  connect(dcNeg.n, multiPhase2Level.dc_n) annotation (Line(points={{-40,20},{
          -20,20},{-20,44},{-10,44}},
                           color={0,0,255}));
  connect(dcPos.p, multiPhase2Level.dc_p) annotation (Line(points={{-40,80},{
          -20,80},{-20,56},{-10,56}},
                           color={0,0,255}));
  connect(dcPos.n, ground.p)
    annotation (Line(points={{-40,60},{-40,50}}, color={0,0,255}));
  connect(ground.p, dcNeg.p)
    annotation (Line(points={{-40,50},{-40,40}}, color={0,0,255}));
  connect(multiPhase2Level.ac, potentialSensor.plug_p)
    annotation (Line(points={{10,50},{22,50}}, color={0,0,255}));
  connect(toSpacePhasor.y, rotator.u)
    annotation (Line(points={{-19,-40},{-14,-40}}, color={0,0,127}));
  connect(potentialSensor.phi, toSpacePhasor.u) annotation (Line(points={{43,50},
          {50,50},{50,-20},{-50,-20},{-50,-40},{-42,-40}}, color={0,0,127}));
  connect(potentialSensor.phi[1], harmonic.u)
    annotation (Line(points={{43,50},{58,50}}, color={0,0,127}));
  connect(rotator.y, filterdq.u)
    annotation (Line(points={{9,-40},{18,-40}},  color={0,0,127}));
  connect(filterdq.y, toPolar.u)
    annotation (Line(points={{41,-40},{58,-40}}, color={0,0,127}));
  connect(pwm.u, toSpacePhasorRef.y)
    annotation (Line(points={{0,8},{0,0},{-19,0}},
                                               color={0,0,127}));
  connect(vfController.y, toSpacePhasorRef.u)
    annotation (Line(points={{-49,0},{-42,0}}, color={0,0,127}));
  connect(refFrequ.y, vfController.u)
    annotation (Line(points={{-79,0},{-72,0}}, color={0,0,127}));
  connect(rotationAngle.y, rotator.angle)
    annotation (Line(points={{-49,-60},{-2,-60},{-2,-52}}, color={0,0,127}));
  connect(filter3phase.u, potentialSensor.phi) annotation (Line(points={{58,20},
          {50,20},{50,50},{43,50}}, color={0,0,127}));
  annotation (experiment(
      StopTime=0.1,
      Interval=0.001,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
A reference space vector (formed by a vfController and a transformation to space phasor) is applied.
The resulting switching patterns are applied to a three-phase twolevel bridge, fed by an ideal constant DC voltage.
The resulting voltages with reference to midpoint of the DC voltage are measured.
</p>
<p>
The user has the choice between pwm algorithms:
</p>
<ul>
<li>space vector pwm</li>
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
<li><code>harmonic.y_rms</code> shows the root mean square of the base harmonic of phase 1. 
    Please note that the value of the first harmonic is valid after the first period.</li>
<li><code>filter3ühase[1,2,3].y</code> shows the low pass filtered voltages without switching harmonics
    Please note that filtering also causes a phase delay.</li>
<li><code>toPolar.y[1]</code> shows the amplitude of the base harmonic, filter after d-q-transformation</li>
</ul>
<h4>Note</h4>
<p>
Intersective PWM without additional measures achieves lower voltages by factor &radic;3 / 2 compared to space vector PWM, 
in this example 200 V RMS compared to 230.94 V RMS.
</p>
</html>"));
end ThreePhaseTwoLevel_PWM;
