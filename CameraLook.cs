using Godot;
using System;

public partial class CameraLook : Camera3D
{
[Export]
	private float mouseLookVertical = 4000;
	[Export]
	private float mouseBorderBounceStrength = 20;
	private Vector2 previousMouse;
	private bool mouseMove = false;

	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		Input.MouseMode = Input.MouseModeEnum.Captured;
		previousMouse = new Vector2();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
		if(mouseMove){
			RotateObjectLocal(Vector3.Right, previousMouse.Y/mouseLookVertical);
			mouseMove = false;
		}
	}

	public override void _Input(InputEvent @event){
		if (@event is InputEventMouseMotion eventMouseMotion){
			if (Input.MouseMode == Input.MouseModeEnum.Captured){
				previousMouse = -eventMouseMotion.Relative;
				mouseMove = true;
			}
		}
	}
}
