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
				energy_perf_bias = "balance_power";# "default";
				platform_profile = "low-power";
				scaling_max_freq = 1800000;
			};
			charger = {
				energy_performance_preference = "balance_performance";
				energy_perf_bias = "balance_performance";# "performance";
				platform_profile = "performance";
			};
		};
	};
	#services.tlp = {
	#	enable = true;
	#	settings = {
	#		# TODO: Replace all _BAL with _SAV and set TLP_PROFILE_BAT=SAV,
	#		# then set more balanced options for the _BAL profile.
	#		CPU_SCALING_ON_PRF = "performance";
	#		CPU_SCALING_ON_BAL = "powersave";

	#		CPU_ENERGY_PERF_POLICY_ON_PRF = "balance_performance";
	#		CPU_ENERGY_PERF_POLICY_ON_BAL = "power";

	#		CPU_DRIVER_OPMODE_ON_PRF = "active";
	#		CPU_DRIVER_OPMODE_ON_BAL = "active";

	#		PLATFORM_PROFILE_ON_PRF = "performance";
	#		PLATFORM_PROFILE_ON_BAL = "low-power";

	#		#CPU_SCALING_MIN_FREQ_ON_PRF = 400000;
	#		#CPU_SCALING_MAX_FREQ_ON_PRF = 3000000;
	#		#CPU_SCALING_MIN_FREQ_ON_BAL = 400000;
	#		#CPU_SCALING_MAX_FREQ_ON_BAL = 1800000;

	#		CPU_MIN_PERF_ON_PRF = 0;
	#		CPU_MAX_PERF_ON_PRF = 100;
	#		CPU_MIN_PERF_ON_BAL = 0;
	#		CPU_MAX_PERF_ON_BAL = 20;

	#		#RUNTIME_PM_ON_PRF = "on";
	#		#RUNTIME_PM_ON_BAL = "auto";

	#		CPU_BOOST_ON_PRF = 1;
	#		CPU_BOOST_ON_BAL = 0;

	#		START_CHARGE_THRESH_BAT0 = 75;
	#		STOP_CHARGE_THRESH_BAT0  = 80;
	#		START_CHARGE_THRESH_BAT1 = 75;
	#		STOP_CHARGE_THRESH_BAT1  = 80;
	#	};
	#};
}
