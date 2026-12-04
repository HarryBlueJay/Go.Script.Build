@tool
extends EditorPlugin

var mobile_export_plugin : GoScriptBuildMobileExportPlugin
var dllcpy_export_plugin : GoScriptBuildDllCpyExportPlugin
var execpy_export_plugin : GoScriptBuildExeCpyExportPlugin
var export_config_plugin : GoScriptBuildConfigExportPlugin

func _enter_tree():
	mobile_export_plugin = GoScriptBuildMobileExportPlugin.new()
	dllcpy_export_plugin = GoScriptBuildDllCpyExportPlugin.new()
	execpy_export_plugin = GoScriptBuildExeCpyExportPlugin.new()
	export_config_plugin = GoScriptBuildConfigExportPlugin.new()
	add_export_plugin(mobile_export_plugin)
	add_export_plugin(dllcpy_export_plugin)
	add_export_plugin(execpy_export_plugin)
	add_export_plugin(export_config_plugin)


func _exit_tree():
	remove_export_plugin(mobile_export_plugin)
	remove_export_plugin(export_config_plugin)
	remove_export_plugin(execpy_export_plugin)
	remove_export_plugin(dllcpy_export_plugin)
	mobile_export_plugin = null
	dllcpy_export_plugin = null
	execpy_export_plugin = null
	export_config_plugin = null
