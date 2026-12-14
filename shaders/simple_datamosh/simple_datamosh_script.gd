@tool
extends CompositorEffect
class_name CompositorEffectDatamosh

# Unfinished
#------------------------------------------#

var rd : RenderingDevice
var shader_file: Resource
var shader: RID
var pipline: RID

var input_data
var storage_buffer

func _initialize_compute():
	rd = RenderingServer.get_rendering_device()
	if !rd:
		return
	
	# [important] Change based on absolute path of the root project folder! [/important] 
	shader_file = load("res://shader/simple_datamosh/simple_datamosh.glsl")
	shader = rd.shader_create_from_spirv(shader_file.get_spirv())
	pipline = rd.compute_pipeline_create(shader)

	input_data = PackedFloat32Array([0.9, 1.2, 0.5]).to_byte_array()
	storage_buffer = rd.storage_buffer_create(input_data.size(), input_data)
	


