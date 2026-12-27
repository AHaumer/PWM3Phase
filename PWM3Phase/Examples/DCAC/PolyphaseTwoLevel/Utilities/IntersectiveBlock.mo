within PWM3Phase.Examples.DCAC.PolyphaseTwoLevel.Utilities;
model IntersectiveBlock "Inverter with intersective PWM"
  extends Modelica.Blocks.Icons.Block;
  import PWM3Phase.Types.Modification;
  import PWM3Phase.DCAC.Control.reduction;
  parameter Modelica.Units.SI.Frequency fRef=50 "Reference frequency";
  parameter Real km(min=0, max=1)=1.0 "Modulation factor";
  parameter Modification modification=Modification.None
    "Modification of reference signal";
  parameter ParameterRecords.InverterData inverterData
    annotation (Placement(transformation(extent={{-10,70},{10,90}})));
  parameter Real epsilon=0.005 "Comparison threshold";
  parameter Real reductionFactor=
    if modification==Modification.None then sqrt(3)/2 elseif
    modification==Modification.Over then reduction(km) else 1;
  output Real vRef[3]=intersectivePWM.vRef "Modified reference voltages";
  Modelica.Electrical.Analog.Basic.Ground groundSource annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,50})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcPos(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,70})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage dcNeg(V=inverterData.V_DC/2)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,30})));
  Modelica.Electrical.PowerConverters.DCAC.Polyphase2Level multiPhase2Level
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Modelica.Electrical.Polyphase.Sensors.VoltageSensor voltageSensor annotation
    (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={30,40})));
  Modelica.Blocks.Math.Harmonic h01V(f=fRef, k=1)
    annotation (Placement(transformation(extent={{60,-10},{80,10}})));
  Modelica.Blocks.Math.TotalHarmonicDistortion thd(f=fRef)
    annotation (Placement(transformation(extent={{60,-70},{80,-50}})));
  Modelica.Electrical.Polyphase.Basic.Star star annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,10})));
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=1e6) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,-20})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={30,-50})));
  PWM3Phase.DCAC.Control.IntersectivePWM intersectivePWM(
    uMax=inverterData.V_DC/2,
    f=inverterData.f_sw,
    modification=modification)
    annotation (Placement(transformation(
        extent={{-40,-10},{-20,10}},
        rotation=0)));
  Modelica.Blocks.Interfaces.RealInput u[2] "Reference space phasor"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealOutput h01Vrms
    "Root mean square of polar representation"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Interfaces.RealOutput thdV "thd"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  Modelica.Blocks.Math.Gain gain(k=1/inverterData.V_nom) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={90,30},
        rotation=90)));
equation
  when terminal() then
    assert(abs(h01Vrms - km*reductionFactor)<epsilon,
      "rms of intersectivePWM " + String(modification) + " wrong");
  end when;
  connect(multiPhase2Level.ac, voltageSensor.plug_p)
    annotation (Line(points={{10,50},{30,50}}, color={0,0,255}));
  connect(voltageSensor.plug_n, star.plug_p)
    annotation (Line(points={{30,30},{30,20}}, color={0,0,255}));
  connect(star.pin_n, resistor.p)
    annotation (Line(points={{30,0},{30,-10}}, color={0,0,255}));
  connect(resistor.n, ground.p)
    annotation (Line(points={{30,-30},{30,-40}}, color={0,0,255}));
  connect(voltageSensor.v[1], h01V.u)
    annotation (Line(points={{41,40},{50,40},{50,0},{58,0}},
                                               color={0,0,127}));
  connect(voltageSensor.v[1], thd.u) annotation (Line(points={{41,40},{50,40},{50,
          -60},{58,-60}},
                        color={0,0,127}));
  connect(groundSource.p, dcPos.n)
    annotation (Line(points={{-70,50},{-60,50},{-60,60}}, color={0,0,255}));
  connect(dcPos.p, multiPhase2Level.dc_p) annotation (Line(points={{-60,80},{-40,
          80},{-40,56},{-10,56}}, color={0,0,255}));
  connect(dcPos.n, dcNeg.p)
    annotation (Line(points={{-60,60},{-60,40}}, color={0,0,255}));
  connect(dcNeg.n, multiPhase2Level.dc_n) annotation (Line(points={{-60,20},{-40,
          20},{-40,44},{-10,44}}, color={0,0,255}));
  connect(intersectivePWM.fire_p, multiPhase2Level.fire_p)
    annotation (Line(points={{-19,6},{-6,6},{-6,38}}, color={255,0,255}));
  connect(intersectivePWM.fire_n, multiPhase2Level.fire_n)
    annotation (Line(points={{-19,-6},{6,-6},{6,38}}, color={255,0,255}));
  connect(intersectivePWM.u, u)
    annotation (Line(points={{-42,0},{-120,0}}, color={0,0,127}));
  connect(thd.y, thdV) annotation (Line(points={{81,-60},{110,-60}},
        color={0,0,127}));
  connect(h01V.y_rms, gain.u)
    annotation (Line(points={{81,6},{90,6},{90,18}}, color={0,0,127}));
  connect(gain.y, h01Vrms)
    annotation (Line(points={{90,41},{90,60},{110,60}}, color={0,0,127}));
  annotation (Icon(graphics={Text(
          extent={{-90,20},{90,-20}},
          textColor={28,108,200},
          textString="%modification")}));
end IntersectiveBlock;
