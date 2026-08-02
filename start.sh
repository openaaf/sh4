#!/bin/sh
#

FORMAT="[${0##*/}]"

DIR=`pwd`
GITPULL="git pull"
GITPUSH="git push origin master"
GITSTATUS="git status"
REPLIST="apps cdk driver flash"
GITCHECKOUT="git checkout -f"
GITRESET="git reset --hard"
GITCLEANALL="git clean -dfx -f"
GITCLEAN="git clean -f -f"
GITCLONE="git clone"

SH4GIT=$2

[make-flash] | ROOTIMG 9961472 b available on Partition
[make-flash] | ROOTIMG 9936644	 b used now
[make-flash] | ROOTIMG 24828 b FREE
[make-flash] | ROOTIMG 24 kb FREE
[make-flash] | ROOTIMG 9,5M	/home/obi/flashimg/BUILD/ufs922_git_2214_titan_p217_mfw-1_lcd-1_gitdest-1_plugins-1_gfw-5_ffm-2-EXT_sh4git-2_nodebug_ROOT.img
[make-flash] |
[make-flash] | VARIMG 2621440 b available on Partition
[make-flash] | VARIMG 2228224	 b used now
[make-flash] | VARIMG 393216 b FREE
[make-flash] | VARIMG 384 kb FREE


[make-flash] | ROOTIMG 9830400 b available on Partition
[make-flash] | ROOTIMG 9714991	 b used now
[make-flash] | ROOTIMG 115409 b FREE
[make-flash] | ROOTIMG 112 kb FREE
[make-flash] | ROOTIMG 9,3M	/home/obi/flashimg/BUILD/ufs910_git_2214_titan_p217_mfw-1_lcd-1_gitdest-1_plugins-1_gfw-5_ffm-2-EXT_sh4git-2_nodebug_ROOT.img
[make-flash] |
[make-flash] | VARIMG 2621440 b available on Partition
[make-flash] | VARIMG 2162688	 b used now
[make-flash] | VARIMG 458752 b FREE
[make-flash] | VARIMG 448 kb FREE



case "$1" in
	clone)
#		if [ "$(whoami)" == "obiaus" ];then
		if [ ! -z "$SH4GIT" ] && [ "$SH4GIT" == "2" ];then
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT git clone https://github.com/openaaf/buildsystem"
			git clone https://github.com/openaaf/buildsystem buildsystem-ddt
		else
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT git clone https://github.com/openaaf/buildsystem-ddt"
			git clone https://github.com/openaaf/buildsystem-ddt buildsystem-ddt
		fi

	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT link cdk > buildsystem-ddt"
		ln -s buildsystem-ddt cdk

		cd $DIR/buildsystem-ddt

	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT git clone https://github.com/Duckbox-Developers/apps"
		git clone https://github.com/Duckbox-Developers/apps apps
	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT link apps > buildsystem-ddt/apps"
		ln -s buildsystem-ddt/apps ../apps

		if [ ! -z "$SH4GIT" ] && [ "$SH4GIT" == "2" ];then
			if [ "$(whoami)" == "obi" ];then
			    echo "$FORMAT -------------------------------------------"
				echo "$FORMAT git clone https://github.com/openaaf/driver"
				git clone https://github.com/openaaf/driver driver
			else
			    echo "$FORMAT -------------------------------------------"
				echo "$FORMAT git clone https://github.com/openaaf/driver_ddt"
				git clone https://github.com/openaaf/driver_ddt driver
			fi
		else
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT git clone https://github.com/Duckbox-Developers/driver"
			git clone https://github.com/Duckbox-Developers/driver driver
		fi

	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT link driver > buildsystem-ddt/driver"
		ln -s buildsystem-ddt/driver ../driver

#		if [ ! -z "$SH4GIT" ] && [ "$SH4GIT" == "2" ];then
#		    echo "$FORMAT -------------------------------------------"
#			echo "$FORMAT git clone https://github.com/openaaf/flash"
#			git clone https://github.com/openaaf/flash flash
#		else
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT git clone https://github.com/Duckbox-Developers/flash"
			git clone https://github.com/Duckbox-Developers/flash flash
#		fi

	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT link flash > buildsystem-ddt/flash"
		ln -s buildsystem-ddt/flash ../flash

	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT link tufsbox > buildsystem-ddt/tufsbox"
		ln -s buildsystem-ddt/tufsbox ../tufsbox

#		if [ "$(whoami)" == "obi" ];then
		if [ ! -z "$SH4GIT" ] && [ "$SH4GIT" == "2" ];then
			mv root/boot root/boot_org
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT svn co --username buildbin --password buildbin http://svn.dyndns.tv/svn/tools/boot"
			svn co --username buildbin --password buildbin http://svn.dyndns.tv/svn/tools/boot root/boot
		    echo "$FORMAT -------------------------------------------"
			echo "$FORMAT add dummy root/boot/audio_7109.elf"
			touch root/boot/audio_7109.elf
		fi
		;;
	pull)
		cd $DIR/buildsystem-ddt

  	    echo "$FORMAT ==========================================="
		echo "$FORMAT $GITCHECKOUT buildsystem-ddt"
	    $GITCHECKOUT
  	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITRESET buildsystem-ddt"
		$GITRESET
#  	    echo "$FORMAT -------------------------------------------"
#		echo "$FORMAT $GITCLEAN buildsystem-ddt"
#		$GITCLEAN
	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITPULL buildsystem-ddt"
		$GITPULL
	    echo "$FORMAT -------------------------------------------"
		cd $DIR/buildsystem-ddt/apps
  	    echo "$FORMAT ==========================================="
		echo "$FORMAT $GITCHECKOUT buildsystem-ddt/apps"
	    $GITCHECKOUT
  	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITRESET buildsystem-ddt/apps"
		$GITRESET
#  	    echo "$FORMAT -------------------------------------------"
#		echo "$FORMAT $GITCLEAN buildsystem-ddt/apps"
#		$GITCLEAN
	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITPULL buildsystem-ddt/apps"
		$GITPULL
		cd $DIR/buildsystem-ddt/driver
  	    echo "$FORMAT ==========================================="
		echo "$FORMAT $GITCHECKOUT buildsystem-ddt/driver"
	    $GITCHECKOUT
  	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITRESET buildsystem-ddt/driver"
		$GITRESET
#  	    echo "$FORMAT -------------------------------------------"
#		echo "$FORMAT $GITCLEAN buildsystem-ddt/driver"
#		$GITCLEAN
	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITPULL buildsystem-ddt/driver"
		$GITPULL
		cd $DIR/buildsystem-ddt/flash
  	    echo "$FORMAT ==========================================="
		echo "$FORMAT $GITCHECKOUT buildsystem-ddt/flash"
	    $GITCHECKOUT
  	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITRESET buildsystem-ddt/flash"
		$GITRESET
#  	    echo "$FORMAT -------------------------------------------"
#		echo "$FORMAT $GITCLEAN buildsystem-ddt/flash"
#		$GITCLEAN
	    echo "$FORMAT -------------------------------------------"
		echo "$FORMAT $GITPULL buildsystem-ddt/flash"
		$GITPULL
		;;
esac

exit

case "$1" in
	clone)
		for f in  $REPLIST ; do
			if [ "$f" = "cdk" ]; then
				gitpath=TitanNit
			else
				gitpath=Duckbox-Developers
			fi
			if [ -d "$f" ]; then
				echo "$f already cloned"
			else
				if [ "$2" = "dev" ]; then
					# dev
					git clone git@github.com:$gitpath/$f $f
				else
					# usr
					git clone git://github.com/$gitpath/$f $f
				fi
				echo "git clone" $f from $gitpath
			fi
		done
		#sudo $DIR/prepare4cdk.sh
		;;
	pull)
		for f in  $REPLIST ; do
			cd $DIR/$f
			echo "$GITPULL" $f
			$GITPULL
			cd ..
			done
			;;
	push)
		for f in  $REPLIST ; do
			cd $DIR/$f
			echo "$GITPUSH" $f
			$GITPUSH
			cd ..
			done
			;;
	status)
		for f in  $REPLIST ; do
			cd $DIR/$f
			echo "$GITSTATUS" $f
			$GITSTATUS
			cd ..
			done
			;;
	*)
		if [ -d cdk ]; then
			echo "Usage: {clone | pull | push | status}"
			exit 1
		else
			$0 clone
		fi
		;;
esac
