# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ inputs, config, lib, pkgs, nixpkgs, /*unstable,*/ ... }:
{
	imports =
		[ # Include the results of the hardware scan.
			./hardware-configuration.nix
		];


	swapDevices = [ { device = "/swap/swapfile"; } { device = "/swap/swapfile1"; } ];
	fileSystems = {
		"/".options = [ "compress=lzo" ];
		"/home".options = [ "compress=lzo" ];
		"/nix".options = [ "compress=lzo" "noatime" ];
		"/swap".options = [ "noatime" ];
	};

	documentation = {
			enable = true;
			man.enable = true;
			# Apparently not needed because I use fish
			# man.generateCaches = true;
			nixos.includeAllModules = true;
			dev.enable = true;
	};

	hardware.graphics = {
		enable = true;
		extraPackages = with pkgs; [
			intel-media-driver # For Broadwell (2014) or newer processors. LIBVA_DRIVER_NAME=iHD
			# intel-vaapi-driver # For older processors. LIBVA_DRIVER_NAME=i965
		];
	};
	#hardware.amdgpu.opencl.enable = true;
	environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";# Optionally, set the environment variable


	fonts = {
		enableDefaultPackages = true;
		packages = with pkgs; [
			noto-fonts-cjk-sans
		];
		fontDir.enable = true;
	};
	# Use the systemd-boot EFI boot loader.
	# boot.kernelParams = [
	# 	"intel_pstate=disable"
	# ];


	# Configure network proxy if necessary
	# networking.proxy.default = "http://user:password@proxy:port/";
	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	# Select internationalisation properties.
	# i18n.inputMethod = {
	# 	enable = true;
	# 	type = "ibus";
	# 	ibus.engines = with pkgs.ibus-engines; [
	# 		m17n
	# 	];
	# };
	# console = {
	# 	font = "Lat2-Terminus16";
	# 	keyMap = "us";
	# 	useXkbConfig = true; # use xkb.options in tty.
	# };

	programs.starship.enable = true;
	programs.steam.enable = true;

	# Enable the X11 windowing system.
	# services.xserver.enable = true;
	# Configure keymap in X11
	services.xserver.xkb.layout = "us";
	# services.xserver.xkb.options = "eurosign:e,caps:escape";
	#
	# List packages installed in system profile. To search, run:
	# $ nix search wget
	nixpkgs.config.allowUnfree = true;
	environment.systemPackages = with pkgs; [
		# Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
		alacritty
		waybar
		# starship
		# Hypr*
		hyprlock
		swaybg
		awww
		# End Hypr*
		tofi
		rofi
		nemo
		nemo-fileroller
		file-roller
		polkit_gnome
		imv
		zenity # For running desktop files exported from distrobox --root
		# (mullvad-vpn.overrideAttrs(prev: {buildInputs = prev.buildInputs ++ [libva];})) # for hardware acceleration
		brightnessctl
		pavucontrol
		pamixer
		ffmpegthumbnailer
		# trashy # trash-cli replacement. unmaintained :(
		# another trash-cli replacement
		wl-clipboard
		networkmanagerapplet

		prismlauncher

		gparted
		xhost
		# auto-cpufreq
		# hicolor-icon-theme
		adwaita-icon-theme
		papirus-icon-theme
		grim
		slurp
		rustup
		libnotify
		swaynotificationcenter
		mpv
		wf-recorder
		# clipboard-sync
		# (pkgs.callPackage ./pkgs/clipboard-sync.nix {})
		(pkgs.callPackage ../../pkgs/betterdiscord-installer.nix {})
		(pkgs.callPackage ../../pkgs/thorium.nix {})
		vscode.fhs
		# (import ./nix/default.nix).default
		# syncthing
		wireguard-tools
		xwayland-satellite
		python3
		wineWow64Packages.waylandFull
		file
		# (pkgs.callPackage ../../pkgs/synology-active-backup/default.nix {})
		(pkgs.callPackage ../../pkgs/waterfox.nix {})
		qutebrowser
		emacs
		/*unstable.*/tea # for authenticating with forgejo servers

		bitwarden-cli # both for bitwarden integration in qutebrowser
		keyutils

		wakatime-cli

		# nur.repos.ataraxiasjel.waydroid-script
		imagemagick # I like magick

		wmname # because java is stupid and apps like ghidra render blank windows unless I run `wmname LG3D`

		virt-manager

		# (inputs.tagstudio.packages.${builtins.currentSystem}.tagstudio)

		# jetbrains.idea-oss
		lunatask
		zathura

		librewolf
	];

	# Some programs need SUID wrappers, can be configured further or are
	# started in user sessions.
	# programs.mtr.enable = true;

	programs.gtklock.enable = true;

	programs.gnupg.agent = {
		enable = true;
		enableSSHSupport = true;
	};

	programs.virt-manager.enable = true;

	virtualisation = {
		containers.enable = true;
		# waydroid.enable = true;
		podman = {
			enable = true;
			# Create a `docker` alias for podman, to use it as a drop-in replacement
			dockerCompat = true;
			# Required for containers under podman-compose to be able to talk to each other.
			defaultNetwork.settings.dns_enabled = true;
		};
	};
	# List services that you want to enable:

	# Enable the OpenSSH daemon.
	# services.openssh.enable = true;

	services.flatpak.enable = true;
	services.dbus.enable = true;
	services.gvfs.enable = true;
	# services.clipboard-sync.enable = true;

	# Enable CUPS to print documents.
	services.printing = {
		enable = true;
		drivers = with pkgs; [ gutenprint cnijfilter2 ];
	};

	hardware.sane = {
		enable = true;
		# extraBackends = with pkgs; [];
	};
	services.saned.enable = true;
	services.upower.enable = true;
	services.fwupd.enable = true;

	# services.syncthing = let
	# 	devices = import /home/user/.config/syncthing/config.nix;
	# in {
	# 	enable = false;
	# 	user = "user";
	# 	key = "${/home/user/.config/syncthing/key.pem}";
	# 	cert = "${/home/user/.config/syncthing/cert.pem}";
	# 	settings = {
	# 		devices = {
	# 			"desktop" = { id = devices.desktop; };
	# 		};
	# 		folders = {
	# 			"git" = {
	# 				path = "/home/user/git";
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 			"code" = {
	# 				path = "/home/user/code";
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 			"PrismLauncher" = {
	# 				path = "/home/user/.local/share/PrismLauncher";
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 			"Vintage Story" = {
	# 				path = "/home/user/.var/app/at.vintagestory.VintageStory/config/VintagestoryData";
	# 				# ignore = [ "clientsettings.json" ];
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 			"Lutris" = {
	# 				path = "/home/user/.var/app/net.lutris.Lutris/data";
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 			"Lutris Games" = {
	# 				path = "/home/user/Documents/games";
	# 				devices = [ "desktop" ];
	# 				rescanIntervalS = "21600"; # do a full rescan every 6 hours
	# 				versioning = {
	# 					type = "simple";
	# 					params.keep = "10";
	# 				};
	# 			};
	# 		};
	# 	};
	# };


	# Enable touchpad support (enabled default in most desktopManager).

	# Open ports in the firewall.
	networking.firewall.allowedTCPPorts = [ 25565 53317 ];
	# networking.firewall.allowedUDPPorts = [ ... ];
	# Or disable the firewall altogether.
	# networking.firewall.enable = false;

	# Copy the NixOS configuration file and link it from the resulting system
	# (/run/current-system/configuration.nix). This is useful in case you
	# accidentally delete configuration.nix.
	# system.copySystemConfiguration = true;

	# This option defines the first version of NixOS you have installed on this particular machine,
	# and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
	#
	# Most users should NEVER change this value after the initial install, for any reason,
	# even if you've upgraded your system to a new NixOS release.
	#
	# This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
	# so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
	# to actually do that.
	#
	# This value being lower than the current NixOS release does NOT mean your system is
	# out of date, out of support, or vulnerable.
	#
	# Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
	# and migrated your data accordingly.
	#
	# For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
	system.stateVersion = "24.11"; # Did you read the comment?

}

