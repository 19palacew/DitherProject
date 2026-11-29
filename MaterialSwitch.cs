using Godot;
using System;

public partial class MaterialSwitch : Node3D
{
	[Export]
	private ColorRect colorRect;
	ShaderMaterial mat = new ShaderMaterial();
	Shader colorDitherShader = GD.Load<Shader>(PrefabLibrary.colorDitherShader);
	Shader ditherShader = GD.Load<Shader>(PrefabLibrary.ditherShader);
	Shader randomDitherShader = GD.Load<Shader>(PrefabLibrary.randomDitherShader);
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		mat.Shader = colorDitherShader;
		colorRect.Material = mat;
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public override void _Input(InputEvent @event) {
    	if (@event is InputEventKey keyEvent && keyEvent.Pressed)
    	{
        	if (keyEvent.Keycode == Key.Key1)
        	{
				SetShader(colorDitherShader);
            	GD.Print("Color Dither");
        	}
			if (keyEvent.Keycode == Key.Key2)
        	{
				SetShader(ditherShader);
            	GD.Print("Black and White Dither");
        	}
			if (keyEvent.Keycode == Key.Key3)
        	{
				SetShader(randomDitherShader);
            	GD.Print("Random Dither");
        	}
    	}
	}

	private void SetShader(Shader shader){
		mat.Shader = shader;
	}
}
