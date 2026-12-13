Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197463;
	b=kNwmUNzggGhgOD8WCzdpXhwmGeNjKV4AOtWRyagpGmJ89rt5C2YkLoimWZwSyKLJevO+
	 P0ckzpO4HcEOsfUaihQZBE56gcIs5yakmsOomelf6lysyhwNrlecfFPNdLlDIdLoTbNgV
	 Q8I22nluDTE+weZdFAgFbDAozCLRIg+FA2hLDbEe5jAfrSlhPx6gKBnHYdji+cnB62mrm
	 XpRbAAIcXgcaQ/Cz0EW/wuhbIjofpsne42VVzKVK/yMXC6lmW5IlAV6cALN8CXw6e54z2
	 YSdW61G6wVjePQVSR5mVp+xQ1ay4/lKzZ46HQNa0fxKb5Cnjtgs+poa+64EoW7wUc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nva7mKbcqZ1Fi4j3Hf2FSI2lyRbjsRmXuOXu6ezd4Yg=;
	b=R9Aslf8BIhyeWs6ksxCZWZ23l56LPBNrbqBpbDr2s9eXDRAlOags5bJ1pN9y/reD4TEy
	 B01KhAywpZk6sU2QXZRC5iJTRsZmjR3hv17MBdPDQMm4iTtPNBUgFkSEvtFb+98EbdXXl
	 +IJTMoMchfMZvSxsybxVyetg4MkZjIYOtvskzhGNS+LNWvLLQdDLXgVQBI2OF/k62Odz2
	 LvMDJORKrDc5cI6B2YsKFqbqVKt0NuNwpyNITAwV3yULF/XdCOQKjs2AX6NKZB1DdjU39
	 ZmumCw9BeiWuVH1HgrWThKsBTKGL/rJiXxYOhOk0b8wen+tHlt7CH2DrZn9Gv7Mdc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOVaFVsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99862606A31D;
	Sun, 13 Dec 2026 21:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOVaFVsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAFF1F00936;
	Sun, 13 Dec 2026 21:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197463;
	bh=nva7mKbcqZ1Fi4j3Hf2FSI2lyRbjsRmXuOXu6ezd4Yg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NOVaFVswnS1GG1nokPCDV7y3hzIy2syUl/1atFxceoyc+WnZIzUcaE6pjDHKIh3yS
	 44uN1I66GtZsh9EaTb9ez3FXmhHsadxt5vwRPAjAjb1wBsTqOuWewpcA9OLMsLGu5o
	 eq6iab+XO7XH4qdi1us14p+7Mf0KLlLfLYXCEhhZ3W6DYBGAeS4hECL6zaoJwu+vZh
	 e3Eyajog875nTX0A5qXsHeqGsSELlOfuna4tKySOFVYasEnt+i2pk/cKGeU5Csqz1E
	 +O0pK5INinMsJrddr8u2OvEBqGfQoF9rhs1Qx6J03HQeRluVID+dFAQQfEs9TTYSNL
	 CfIW011FjKxfQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 2/4] common: recognize nfs as an upper fs in the config layer
Date: Mon, 14 Dec 2026 05:30:42 +0800
Message-ID: <20261213213057.3854434-2-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214053044.3854084-3-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214053044.3854084-3-zlang@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Recognize nfs as an upper fs: when the configured source is a block
device, derive and store the base fs in BASE_*, set TEST/SCRATCH_DEV
to $NFS_SERVER:<base mnt>/nfs-export URLs, and set TEST_DIR and
SCRATCH_MNT to nfs-mnt subdirectories inside the base fs mounts.
This allows a config describing the base fs (FSTYP=<base fs>) to be
used with 'check --fs nfs', with the nfs version selected via mount
options. On restore, remove the exports and restore the base fs
variables.

Handle nfs in the _require_* upper fs branch: a legacy user-provided
server:/export source is validated as before, while a managed nfs
mount dir is derived from the base fs mount.

Add EXPORTFS_PROG and SYSTEMCTL_PROG, detect the local nfs server
service name into NFS_SERVICE_NAME, and fail early if the server
tooling is missing or the service is not running.

The nfs mount path itself is wired up in the next patch.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 127 +++++++++++++++++++++++++++++++++++++++++++++++++-
 common/rc     |  68 +++++++++++++++------------
 2 files changed, 162 insertions(+), 33 deletions(-)

diff --git a/common/config b/common/config
index 87d41b1f..7ca980be 100644
--- a/common/config
+++ b/common/config
@@ -76,6 +76,12 @@ export OVL_MNT="ovl-mnt"
 # By default unionmount-testsuite is expected under src
 export UNIONMOUNT_TESTSUITE=${UNIONMOUNT_TESTSUITE:=$here/src/unionmount-testsuite}
 
+# some constants for nfs setup
+export NFS_MNT="nfs-mnt"
+export NFS_EXPORT="nfs-export"
+# The nfs server exporting the base fs dirs, localhost for now
+export NFS_SERVER="localhost"
+
 # From e2fsprogs/e2fsck/e2fsck.h:
 # Exit code used by fsck-type programs
 export FSCK_OK=0
@@ -119,6 +125,9 @@ export MOUNT_PROG="$(type -P mount)"
 export UMOUNT_PROG="$(type -P umount)"
 [ "$UMOUNT_PROG" = "" ] && _fatal "umount not found"
 
+export EXPORTFS_PROG="$(type -P exportfs)"
+export SYSTEMCTL_PROG="$(type -P systemctl)"
+
 export FSSTRESS_PROG="$here/ltp/fsstress"
 [ ! -x $FSSTRESS_PROG ] && _fatal "fsstress not found or executable"
 
@@ -701,7 +710,7 @@ _is_upper_fs()
 	local fstyp=${1:-$FSTYP}
 
 	case "$fstyp" in
-	overlay)
+	overlay|nfs)
 		return 0
 		;;
 	*)
@@ -782,6 +791,9 @@ _upper_mnt_name()
 	overlay)
 		echo $OVL_MNT
 		;;
+	nfs)
+		echo $NFS_MNT
+		;;
 	esac
 }
 
@@ -814,6 +826,13 @@ _upper_config_dispatch()
 				_overlay_config_restore
 			fi
 			;;
+		nfs)
+			if [ "$op" == "override" ]; then
+				_nfs_config_override
+			else
+				_nfs_config_restore
+			fi
+			;;
 		esac
 		;;
 	legacy)
@@ -854,7 +873,7 @@ _base_fs_mode_supported()
 		;;
 	modern)
 		case "$FSTYP" in
-		overlay)
+		overlay|nfs)
 			return 0
 			;;
 		esac
@@ -1012,6 +1031,110 @@ _overlay_config_restore()
 	[ -z "$BASE_MOUNT_OPTIONS" ] || export MOUNT_OPTIONS=$BASE_MOUNT_OPTIONS
 }
 
+# Return success if the current system can control services via
+# systemctl, for now the only supported way to control the local
+# nfs server.
+_has_systemctl()
+{
+	if [ -n "$SYSTEMCTL_PROG" ] && [ -d /run/systemd/system ]; then
+		return 0
+	fi
+
+	# Methods for systems without systemd can be added here
+	return 1
+}
+
+# Echo the unit name of the local nfs server service, probing common
+# service names across distributions.  Echo nothing if none is found.
+_get_nfs_service_name()
+{
+	local service
+
+	_has_systemctl || return 1
+	for service in nfs-server nfs-kernel-server nfsd; do
+		[ "$($SYSTEMCTL_PROG show -p LoadState --value $service 2> /dev/null)" = loaded ] || continue
+		echo $service
+		return 0
+	done
+	return 1
+}
+
+# On check --fs nfs, for the non multi section config case, this
+# function is called on every test, before init_rc().
+# When SCRATCH/TEST_* vars are defined in config file, config file
+# is sourced on every test and this function overrides the vars
+# every time.
+# When SCRATCH/TEST_* vars are defined in environment and not
+# in config file, this function is called after vars have already
+# been overridden in the previous test.
+# In that case, TEST_DEV is a server:/export URL and not a
+# blockdev/chardev and the function will return without overriding
+# the SCRATCH/TEST_* vars.
+_nfs_config_override()
+{
+	# There are 2 options for configuring nfs tests:
+	#
+	# 1. (legacy) SCRATCH/TEST_DEV point to server:/export URLs of a
+	#    user provided nfs server.  In this case, the vars are used
+	#    as-is.
+	#
+	# 2. SCRATCH/TEST_DEV point to the base fs partitions.  In this
+	#    case, the new BASE_SCRATCH/TEST_DEV/MNT vars are set to the
+	#    values of the configured base fs and SCRATCH/TEST_DEV vars
+	#    are set to the nfs export and mount dirs inside base fs
+	#    mounts.
+	[ -b "$TEST_DEV" ] || [ -c "$TEST_DEV" ] || return 0
+
+	# A managed base fs is exported by the local nfs server
+	[ -n "$EXPORTFS_PROG" ] || \
+		_fatal "nfs support requires exportfs (install nfs-utils)"
+	_has_systemctl || _fatal "nfs support requires systemd"
+	local NFS_SERVICE_NAME
+	NFS_SERVICE_NAME=$(_get_nfs_service_name) || \
+		_fatal "no nfs server service found (tried nfs-server, nfs-kernel-server, nfsd)"
+	$SYSTEMCTL_PROG is-active --quiet $NFS_SERVICE_NAME || \
+		_fatal "nfs service $NFS_SERVICE_NAME is not running"
+
+	# Store original base fs vars
+	export BASE_TEST_DEV="$TEST_DEV"
+	export BASE_TEST_DIR="$TEST_DIR"
+	# If config does not set MOUNT_OPTIONS, its value may be
+	# leftover from previous _nfs_config_override, so don't use that
+	# value for base fs mount
+	[ "$MOUNT_OPTIONS" != "$NFS_MOUNT_OPTIONS" ] || unset MOUNT_OPTIONS
+	export BASE_MOUNT_OPTIONS="$MOUNT_OPTIONS"
+
+	# Set TEST vars to nfs export and mount dirs inside base fs
+	export TEST_DEV="$NFS_SERVER:$BASE_TEST_DIR/$NFS_EXPORT"
+	export TEST_DIR="$(_upper_test_dir)"
+	export MOUNT_OPTIONS="$NFS_MOUNT_OPTIONS"
+
+	[ -b "$SCRATCH_DEV" ] || [ -c "$SCRATCH_DEV" ] || return 0
+
+	# Store original base fs vars
+	export BASE_SCRATCH_DEV="$SCRATCH_DEV"
+	export BASE_SCRATCH_MNT="$SCRATCH_MNT"
+
+	# Set SCRATCH vars to nfs export and mount dirs inside base fs
+	export SCRATCH_DEV="$NFS_SERVER:$BASE_SCRATCH_MNT/$NFS_EXPORT"
+	export SCRATCH_MNT="$(_upper_scratch_mnt)"
+}
+
+_nfs_config_restore()
+{
+	# Remove the nfs exports created for the base fs mounts
+	[ -z "$BASE_TEST_DIR" ] || \
+		$EXPORTFS_PROG -u "$NFS_SERVER:$BASE_TEST_DIR/$NFS_EXPORT" 2> /dev/null
+	[ -z "$BASE_SCRATCH_MNT" ] || \
+		$EXPORTFS_PROG -u "$NFS_SERVER:$BASE_SCRATCH_MNT/$NFS_EXPORT" 2> /dev/null
+
+	[ -z "$BASE_TEST_DEV" ] || export TEST_DEV=$BASE_TEST_DEV
+	[ -z "$BASE_TEST_DIR" ] || export TEST_DIR=$BASE_TEST_DIR
+	[ -z "$BASE_SCRATCH_DEV" ] || export SCRATCH_DEV=$BASE_SCRATCH_DEV
+	[ -z "$BASE_SCRATCH_MNT" ] || export SCRATCH_MNT=$BASE_SCRATCH_MNT
+	[ -z "$BASE_MOUNT_OPTIONS" ] || export MOUNT_OPTIONS=$BASE_MOUNT_OPTIONS
+}
+
 # Parse config section options. This function will parse all the configuration
 # within a single section which name is passed as an argument. For section
 # name format see comments in get_config_sections().
diff --git a/common/rc b/common/rc
index 5a55e8b1..faa44505 100644
--- a/common/rc
+++ b/common/rc
@@ -2000,14 +2000,27 @@ _check_mounted_on()
 _require_scratch_nocheck()
 {
 	if _is_upper_fs; then
-		if [ -z "$BASE_SCRATCH_MNT" -o ! -d "$BASE_SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$BASE_SCRATCH_MNT as $FSTYP base dir"
-		fi
-		# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
-		# don't check $SCRATCH_MNT dir here because base fs may not be mounted
-		# and we will create the mount point anyway on mount
-		if [ "$SCRATCH_MNT" != "$(_upper_scratch_mnt)" -a ! -d "$SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$SCRATCH_MNT"
+		if [ "$(_base_fs_mode)" = legacy ] && [ "$FSTYP" = nfs ]; then
+			# legacy nfs: SCRATCH_DEV is a user provided
+			# server:/export URL
+			echo $SCRATCH_DEV | grep -q ":/" > /dev/null 2>&1
+			if [ -z "$SCRATCH_DEV" -o "$?" != "0" ]; then
+				_notrun "this test requires a valid \$SCRATCH_DEV"
+			fi
+			if [ ! -d "$SCRATCH_MNT" ]; then
+				_notrun "this test requires a valid \$SCRATCH_MNT"
+			fi
+		else
+			if [ -z "$BASE_SCRATCH_MNT" -o ! -d "$BASE_SCRATCH_MNT" ]; then
+				_notrun "this test requires a valid \$BASE_SCRATCH_MNT as $FSTYP base dir"
+			fi
+			# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
+			# don't check $SCRATCH_MNT dir here because base fs may not be mounted
+			# and we will create the mount point anyway on mount
+			if [ "$SCRATCH_MNT" != "$(_upper_scratch_mnt)" -a \
+			     ! -d "$SCRATCH_MNT" ]; then
+				_notrun "this test requires a valid \$SCRATCH_MNT"
+			fi
 		fi
 	else
     case "$FSTYP" in
@@ -2028,15 +2041,6 @@ _require_scratch_nocheck()
 			_notrun "this test requires a valid \$SCRATCH_MNT"
 		fi
 		;;
-	nfs*)
-		echo $SCRATCH_DEV | grep -q ":/" > /dev/null 2>&1
-		if [ -z "$SCRATCH_DEV" -o "$?" != "0" ]; then
-			_notrun "this test requires a valid \$SCRATCH_DEV"
-		fi
-		if [ ! -d "$SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$SCRATCH_MNT"
-		fi
-		;;
 	afs)
 		# We only support RW volumes (marked with a '%')
 		# We don't support RO volumes (marked with a '#')
@@ -2226,11 +2230,22 @@ _require_test_delalloc()
 _require_test()
 {
 	if _is_upper_fs; then
-		if [ -z "$BASE_TEST_DIR" -o ! -d "$BASE_TEST_DIR" ]; then
-			_notrun "this test requires a valid \$BASE_TEST_DIR as $FSTYP base dir"
-		fi
-		if [ ! -d "$TEST_DIR" ]; then
-			_notrun "this test requires a valid \$TEST_DIR"
+		if [ "$(_base_fs_mode)" = legacy ] && [ "$FSTYP" = nfs ]; then
+			# legacy nfs: TEST_DEV is a user provided server:/export URL
+			echo $TEST_DEV | grep -q ":/" > /dev/null 2>&1
+			if [ -z "$TEST_DEV" -o "$?" != "0" ]; then
+				_notrun "this test requires a valid \$TEST_DEV"
+			fi
+			if [ ! -d "$TEST_DIR" ]; then
+				_notrun "this test requires a valid \$TEST_DIR"
+			fi
+		else
+			if [ -z "$BASE_TEST_DIR" -o ! -d "$BASE_TEST_DIR" ]; then
+				_notrun "this test requires a valid \$BASE_TEST_DIR as $FSTYP base dir"
+			fi
+			if [ ! -d "$TEST_DIR" ]; then
+				_notrun "this test requires a valid \$TEST_DIR"
+			fi
 		fi
 	else
     case "$FSTYP" in
@@ -2251,15 +2266,6 @@ _require_test()
 			_notrun "this test requires a valid \$TEST_DIR"
 		fi
 		;;
-	nfs*)
-		echo $TEST_DEV | grep -q ":/" > /dev/null 2>&1
-		if [ -z "$TEST_DEV" -o "$?" != "0" ]; then
-			_notrun "this test requires a valid \$TEST_DEV"
-		fi
-		if [ ! -d "$TEST_DIR" ]; then
-			_notrun "this test requires a valid \$TEST_DIR"
-		fi
-		;;
 	afs)
 		# We only support RW volumes (marked with a '%')
 		# We don't support RO volumes (marked with a '#')
-- 
2.56.0

