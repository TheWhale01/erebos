{ pkgs, ... }:

let
	modelsPresetIni = (pkgs.formats.ini { }).generate "llama-cpp-models-preset.ini" {
		"LFM3-1.7B" = {
			hf-repo = "LiquidAI/LFM3-1.7B-GGUF";
			hf-file = "LFM3-1.7B-Q4_K_M.gguf";
		};
		"MiniCPM-V-2.6B" = {
		  hf-repo = "openbmb/MiniCPM-V-2_6-GGUF";
			hf-file = "minicpm-v-2_6-Q4_K_M.gguf";
		};
	};
in
{
	services.llama-cpp = {
		enable = true;
		package = pkgs.llama-cpp-vulkan;
		settings = {
			host = "0.0.0.0";
			port = 3008;
			models-preset = "${modelsPresetIni}";
			n-gpu-layers = 99;
			flash-attn = "on";
			batch-size = 2048;
			ubatch-size = 512;
			cache-reuse = 256;
		};
	};
	systemd.services.llama-cpp = {
		environment = {
			GGML_VK_VISIBLE_DEVICES = "0";
		};
		serviceConfig = {
			SupplementaryGroups = [ "render" "video" ];
		};
	};
}
