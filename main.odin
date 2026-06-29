package main

import "core:strings"
import "core:fmt"
import rl "vendor:raylib"

main :: proc() {
	fmt.printf("Hello, 3D!\n")

	rl.InitWindow(1280, 720, "Hello, 3D")
	defer rl.CloseWindow()
	rl.DisableCursor()
	rl.SetExitKey(.Q)

	cam := rl.Camera3D{}

	cam.position = {0, 2, 4}
	cam.target = {0, 2, 0}
	cam.up = {0, 1, 0}
	cam.fovy = 90
	cam.projection = .PERSPECTIVE

	camMode := rl.CameraMode.FIRST_PERSON

	for (!rl.WindowShouldClose()) {
		movement := rl.Vector3{ 0, 0, 0 } 
		if (rl.IsKeyDown(.W)) {
			movement.x += 20 * rl.GetFrameTime()
		}
		if (rl.IsKeyDown(.S)) {
			movement.x -= 20 * rl.GetFrameTime()
		}
		if (rl.IsKeyDown(.A)) {
			movement.y -= 20 * rl.GetFrameTime()
		}
		if (rl.IsKeyDown(.D)) {
			movement.y += 20 * rl.GetFrameTime()
		}

		mouseMovement := rl.GetMouseDelta()
		yawChange := mouseMovement.x * 2000 * rl.GetFrameTime()
		pitchChange := mouseMovement.y * 2000 * rl.GetFrameTime()
		rotation := rl.Vector3{yawChange, pitchChange, 0}


		rl.UpdateCameraPro(&cam, movement, rotation, 0)

		rl.BeginDrawing()

		rl.ClearBackground(rl.SKYBLUE)

		rl.BeginMode3D(cam)

		rl.DrawPlane({ 0.0, 0.0, 0.0 }, {32.0, 32.0 }, rl.LIGHTGRAY); // Draw ground
		rl.DrawCube({ -16.0, 2.5, 0.0 }, 1.0, 5.0, 32.0, rl.BLUE);     // Draw a blue wall
		rl.DrawCube({ 16.0, 2.5, 0.0 }, 1.0, 5.0, 32.0, rl.LIME);      // Draw a green wall
		rl.DrawCube({ 0.0, 2.5, 16.0 }, 32.0, 5.0, 1.0, rl.GOLD);      // Draw a yellow wall

		rl.EndMode3D()

		rl.DrawFPS(0, 0)

		posString : cstring = fmt.ctprintf(
			"Position: x: {}, y: {}, z: {}",
			cam.position.x, cam.position.y, cam.position.z
		)
		
		rl.DrawTextPro(
			rl.GetFontDefault(), posString, {0, 16}, {}, 0, 16, 2, rl.RAYWHITE 
		)

		rl.EndDrawing()
	}
}
