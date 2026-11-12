using Godot;
using System;

public partial class CameraMovement : Camera3D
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
		Position += Movement(2);
		if(mouseMove){
			RotateObjectLocal(Vector3.Right, previousMouse.Y/mouseLookVertical);
			RotateObjectLocal(Vector3.Up, previousMouse.X/mouseLookVertical);
			Vector3 clampedVerticalLook = new Vector3(Mathf.Clamp(Rotation.X, -0.40f, 0.0f), Rotation.Y, Rotation.Z);
			float distance = clampedVerticalLook.DistanceTo(Rotation)*mouseBorderBounceStrength;
			Rotation = Rotation.Lerp(clampedVerticalLook, (float)delta*distance);
			mouseMove = false;
		}
	}

	private Vector3 Movement(float speed){
		Vector3 vel = new Vector3();
		if (Input.IsActionPressed("forward")){
			// -Transform.Basis.Z is the local forward vector
			vel -= Transform.Basis.Z * speed;
		}
		else if (Input.IsActionPressed("back")){
			vel += Transform.Basis.Z * speed;
		}
		if (Input.IsActionPressed("right")){
			// -Transform.Basis.Z is the local right vector
			vel += Transform.Basis.X * speed;
		}
		else if (Input.IsActionPressed("left")){
			vel -= Transform.Basis.X * speed;
		}
		if (Input.IsActionPressed("up")){
			vel += Vector3.Up * speed;
		} else if (Input.IsActionPressed("down")){
			vel -= Vector3.Up * speed;
		}
		return vel;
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
