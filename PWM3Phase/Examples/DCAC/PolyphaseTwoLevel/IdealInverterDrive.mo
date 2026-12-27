within PWM3Phase.Examples.DCAC.PolyphaseTwoLevel;
model IdealInverterDrive "Test of pulse width modulation methods at an inverter drive"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter Modelica.Units.SI.Frequency fRef=50 "Reference frequency";
  parameter Modelica.Units.SI.Current I_nom=25*sqrt(3)
    "Nominal RMS phase current";
  parameter Modelica.Units.SI.Impedance ZNom=inverterData.V_nom/I_nom
    "Nominal reference impedance";
  parameter
    Modelica.Electrical.Machines.Utilities.ParameterRecords.IM_SquirrelCageData
    imcData(
    Rs=0.03*ZNom,
    Rr=0.04*ZNom,
    Lssigma=3*(1 - sqrt(1 - 0.0667))/(2*pi*imcData.fsNominal)*ZNom,
    Lm=3*sqrt(1 - 0.0667)/(2*pi*imcData.fsNominal)*ZNom,
    Lrsigma=3*(1 - sqrt(1 - 0.0667))/(2*pi*imcData.fsNominal)*ZNom)
    "Induction machine data"
    annotation (Placement(transformation(extent={{10,-90},{30,-70}})));
  parameter Modelica.Units.SI.Torque TLoad=161.4 "Nominal load torque";
  parameter Modelica.Units.SI.AngularVelocity wLoad=
      Modelica.Units.Conversions.from_rpm(1440.45) "Nominal load speed";
  parameter Modelica.Units.SI.Inertia JLoad=0.29 "Load's moment of inertia";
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
  Modelica.Electrical.PowerConverters.DCAC.Polyphase2Level
                                       multiPhase2Level
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Modelica.Blocks.Sources.Constant refFrequ(k=fRef)
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));
  Modelica.Electrical.Machines.Utilities.VfController vfController(
    VNominal=inverterData.V_nom,
    fNominal=inverterData.f_nom,  BasePhase=pi/2)
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  Modelica.Electrical.Machines.SpacePhasors.Blocks.ToSpacePhasor toSpacePhasorRef
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
  PWM3Phase.DCAC.Control.PWM  pwm(
    pwmType=Modelica.Electrical.PowerConverters.Types.PWMType.SVPWM,
    uMax=inverterData.V_DC/2,
    f=inverterData.f_sw)
            annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,20})));
  Modelica.Electrical.Machines.Utilities.TerminalBox
    terminalBox(terminalConnection="Y")
    annotation (Placement(transformation(extent={{10,-44},{30,-24}})));
  Modelica.Electrical.Machines.BasicMachines.InductionMachines.IM_SquirrelCage
    imc(
    p=imcData.p,
    fsNominal=imcData.fsNominal,
    Rs=imcData.Rs,
    TsRef=imcData.TsRef,
    alpha20s(displayUnit="1/K") = imcData.alpha20s,
    Lszero=imcData.Lszero,
    Lssigma=imcData.Lssigma,
    Jr=imcData.Jr,
    Js=imcData.Js,
    frictionParameters=imcData.frictionParameters,
    phiMechanical(fixed=true),
    wMechanical(fixed=true, start=2*pi*fRef/imcData.p),
    statorCoreParameters=imcData.statorCoreParameters,
    strayLoadParameters=imcData.strayLoadParameters,
    Lm=imcData.Lm,
    Lrsigma=imcData.Lrsigma,
    Rr=imcData.Rr,
    TrRef=imcData.TrRef,
    TsOperational=293.15,
    alpha20r=imcData.alpha20r,
    TrOperational=293.15)
    annotation (Placement(transformation(extent={{10,-60},{30,-40}})));
  Modelica.Mechanics.Rotational.Components.Inertia loadInertia(J=JLoad)
    annotation (Placement(transformation(extent={{50,-60},{70,-40}})));
  Modelica.Mechanics.Rotational.Sources.QuadraticSpeedDependentTorque
    loadTorque(
    useSupport=false,
    tau_nominal=-TLoad,
    TorqueDirection=false,
    w_nominal=wLoad)
    annotation (Placement(transformation(extent={{100,-60},{80,-40}})));
  Modelica.Electrical.Polyphase.Sensors.CurrentSensor currentSensor annotation
    (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={20,40})));
  Modelica.Electrical.Polyphase.Sensors.VoltageSensor voltageSensor annotation
    (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={50,-20})));
  Modelica.Blocks.Math.Harmonic h01V(f=fRef, k=1)
    annotation (Placement(transformation(extent={{80,-30},{100,-10}})));
  Modelica.Blocks.Math.Harmonic h01I(f=fRef, k=1)
    annotation (Placement(transformation(extent={{80,30},{100,50}})));
  Modelica.Blocks.Math.RootMeanSquare rmsI(f=fRef)
    annotation (Placement(transformation(extent={{80,60},{100,80}})));
  Modelica.Blocks.Math.RootMeanSquare rmsV(f=fRef)
    annotation (Placement(transformation(extent={{80,0},{100,20}})));
  parameter ParameterRecords.InverterData inverterData
    annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
  Modelica.Mechanics.Rotational.Sensors.SpeedSensor speedSensor annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={40,-60},
        rotation=270)));
initial equation
  imc.is[1:2] = zeros(2);
  imc.ir = zeros(2);
equation
  connect(pwm.fire_p, multiPhase2Level.fire_p)
    annotation (Line(points={{-6,31},{-6,38}},        color={255,0,255}));
  connect(pwm.fire_n, multiPhase2Level.fire_n)
    annotation (Line(points={{6,31},{6,38}},          color={255,0,255}));
  connect(dcNeg.n, multiPhase2Level.dc_n) annotation (Line(points={{-40,20},{-20,
          20},{-20,44},{-10,44}},
                           color={0,0,255}));
  connect(dcPos.p, multiPhase2Level.dc_p) annotation (Line(points={{-40,80},{-20,
          80},{-20,56},{-10,56}},
                           color={0,0,255}));
  connect(dcPos.n, ground.p)
    annotation (Line(points={{-40,60},{-40,50}}, color={0,0,255}));
  connect(ground.p, dcNeg.p)
    annotation (Line(points={{-40,50},{-40,40}}, color={0,0,255}));
  connect(pwm.u, toSpacePhasorRef.y)
    annotation (Line(points={{0,8},{0,0},{-19,0}},
                                               color={0,0,127}));
  connect(vfController.y, toSpacePhasorRef.u)
    annotation (Line(points={{-49,0},{-42,0}},
                                               color={0,0,127}));
  connect(refFrequ.y, vfController.u)
    annotation (Line(points={{-79,0},{-72,0}},
                                               color={0,0,127}));
  connect(loadTorque.flange,loadInertia. flange_b)
    annotation (Line(points={{80,-50},{70,-50}}));
  connect(terminalBox.plug_sn, imc.plug_sn)
    annotation (Line(points={{14,-40},{14,-40}}, color={0,0,255}));
  connect(terminalBox.plug_sp, imc.plug_sp)
    annotation (Line(points={{26,-40},{26,-40}}, color={0,0,255}));
  connect(imc.flange, loadInertia.flange_a)
    annotation (Line(points={{30,-50},{50,-50}}));
  connect(multiPhase2Level.ac, currentSensor.plug_p)
    annotation (Line(points={{10,50},{20,50}},         color={0,0,255}));
  connect(terminalBox.plugSupply, currentSensor.plug_n)
    annotation (Line(points={{20,-38},{20,30}},          color={0,0,255}));
  connect(terminalBox.plug_sp, voltageSensor.plug_p)
    annotation (Line(points={{26,-40},{26,-30},{50,-30}}, color={0,0,255}));
  connect(terminalBox.plug_sn, voltageSensor.plug_n)
    annotation (Line(points={{14,-40},{14,-10},{50,-10}},
                                                      color={0,0,255}));
  connect(voltageSensor.v[1], h01V.u)
    annotation (Line(points={{61,-20},{78,-20}}, color={0,0,127}));
  connect(currentSensor.i[1], h01I.u)
    annotation (Line(points={{31,40},{78,40}}, color={0,0,127}));
  connect(currentSensor.i[1], rmsI.u) annotation (Line(points={{31,40},{70,40},{
          70,70},{78,70}},  color={0,0,127}));
  connect(voltageSensor.v[1], rmsV.u)
    annotation (Line(points={{61,-20},{70,-20}, {70,10},{78,10}}, color={0,0,127}));
  connect(imc.flange, speedSensor.flange)
    annotation (Line(points={{30,-50},{40,-50}}, color={0,0,0}));
  annotation (experiment(
      StopTime=0.2,
      Interval=0.001,
      Tolerance=1e-07), Documentation(info="<html>
<p>
A reference space vector (formed by a vfController and a transformation to space phasor) is applied.
The resulting switching patterns are applied to a three-phase twolevel bridge, fed by an ideal constant DC voltage.
The resulting voltages feed an induction machine with squirrel cage. 
</p>
<p>
The induction machine is started at synchronous speed and loaded with a quadratic speed dependent load torque at the shaft, 
which reaches nominal torque at nominal speed. After initial transients, it is expected that the drive reaches nominal speed. 
Thus the influence of different pwm methods on the machine's behaviour can be investigated.
</p>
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
<li><code>speedSensor.w</code> shows the mechanical speed of the drive.
    Note that the speed will be lower if applied voltage is lower.</li>
<li><code>h01V.y_rms</code> shows the root mean square of the base harmonic of the line-to-line voltage.</li>
<li><code>rmsV.y</code> shows the total root mean square of the line-to-line voltage.</li>
<li><code>h01I.y_rms</code> shows the root mean square of the base harmonic of the line current.</li>
<li><code>rmsI.y</code> shows the total root mean square of the line current.</li>
</ul>
</html>"));
end IdealInverterDrive;
