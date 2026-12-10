{ ... }:
{
	services.auto-cpufreq = {
		enable = true;
		settings = {
			battery = {
				enable_thresholds = true;
				start_threshold = 70;
				stop_threshold = 80;
				energy_performance_preference = "balance_power";
				energy_perf_bias = "default";
				#platform_profile = "low-power";
				scaling_max_freq = 2000000;
			};
			charger = {
				energy_perf_bias = "performance";
				platform_profile = "performance";
			};
		};
	};
}
