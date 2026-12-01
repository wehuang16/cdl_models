within cdl_models.MILPBlocks;
model ElectricalBatteryWithLineLoss
  Buildings.Controls.OBC.CDL.Reals.IntegratorWithReset intWitRes
    annotation (Placement(transformation(extent={{0,20},{20,40}})));
  Buildings.Controls.OBC.CDL.Interfaces.RealInput PCha "Charging power"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}}),
        iconTransformation(extent={{-266,14},{-226,54}})));
  Buildings.Controls.OBC.CDL.Interfaces.RealInput PDis "Discharging power"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}}),
        iconTransformation(extent={{-266,14},{-226,54}})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai
    annotation (Placement(transformation(extent={{-80,50},{-60,70}})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai1
    annotation (Placement(transformation(extent={{-80,-70},{-60,-50}})));
equation
  connect(PCha, gai.u)
    annotation (Line(points={{-120,60},{-82,60}}, color={0,0,127}));
  connect(PDis, gai1.u)
    annotation (Line(points={{-120,-60},{-82,-60}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end ElectricalBatteryWithLineLoss;
