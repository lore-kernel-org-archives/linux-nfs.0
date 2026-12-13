Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197398;
	b=yfJrqJglfIa2ouCZ7T1Lwd7kyQr1NuRzD1wWrW9g9fBk/L4GtfYim0aTBx0O4G9bcX/z
	 6RmgnpvxRotjD5WQY//ufU72Ioode4qubaoIwz4nKpGC6osdefqNL9n1iSxc5u8+i95N7
	 zNeiIcSYoiEOaioHoUts+COBJUDJ/58W6K/DApiWU/tne6DY4yTd/VVT9Kkzb4jz9A630
	 sKOEf1xU11Aa/sDlJKHRf2jJvLA8kMfxTUZrWU9oBDgr02BQ5J7ML1i78OaJ62/E9iC+G
	 LLb6yLNi6JcsR1hfQWgbJ/YFgRyrQXuQOAR9P96MisxNkwPZYYUEv5jhfDCtzsQBJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ixgg7eDQHSUjxlkKupA6ljDuFsRS37EC1JDK9ojLaJw=;
	b=YBkiK/k4p+gf0iPz03f4P8wpnHpKDdnL1haFpTOhiI1jE3gFKeSmEACbUFqxuLnMZVye
	 Q15ARqhYBvcvsebGIC8E4TECgVqPjDiEdvC8qy6FHrZAn4LyxV0hl4mlDZbtaal2k+RHb
	 OERaPHKFfGJ+8f5Cc7eqVbTSNBwuaDLj4kj2LW9op3Sfk3I9KUv2ZJE+Heuvme0TTVLYQ
	 +/9mVo113ZSg86cbQG+r4kWJRm77JJtfxEMRisGUkq3quna4OXYTj+llAlBwB2Qg8kAqy
	 H7vi1UCKHycnGD6w6QAYwzt+23ZjrTcVBjR5CJmumgwqOsRwaeQYUMyH2R8GvrzMIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bCkx/fa9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4C1606A331;
	Sun, 13 Dec 2026 21:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCkx/fa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E208B1F01828;
	Sun, 13 Dec 2026 21:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197397;
	bh=ixgg7eDQHSUjxlkKupA6ljDuFsRS37EC1JDK9ojLaJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCkx/fa9XaJOsoM7clUC5w/aeAbU5aG8ppipfpteDf8z566ODgmaUT4GAtYU7FcRI
	 6J0eqbWZq79v8UFqIHPq3onTKGG3tqy6Sy/d3skr+DM3psyeLwN0vGQohhTu4OgYpd
	 pJz5X2RK6r8PLs8XerBMV/TKjToQhM2IdzerPCa6qErApae5UoZ31OMPn/wzFNnmrQ
	 gu80yvBT/LcNQxsJ8NquZ0P6JErVwLtCkH0IGtysmwcZIs+SsbWwl9a6QmqEFs+H6S
	 YlnQS11a1iBGIwfHQFW399dHyZ7MFW/0LShfGIM5xAHgy8FDHxYpccjfD5JScRjq2A
	 c3flgPRgq+FZA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 1/8] common: rename OVL_BASE_* to generic BASE_* in the framework
Date: Mon, 14 Dec 2026 05:29:35 +0800
Message-ID: <20261213212955.3854161-1-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214052942.3854084-1-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214052942.3854084-1-zlang@kernel.org>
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

The base fs configuration variables are currently named OVL_BASE_*,
because only overlayfs used them.  Rename them to generic BASE_* in
the framework (check, common/config, common/overlay and common/rc),
as a first step towards allowing other stacked or network (upper-
layer) filesystems (e.g. nfs and cifs) to store their underlying fs
configuration the same way overlayfs does.

Export transitional OVL_BASE_* aliases from _overlay_config_override,
so tests that still reference the old variable names keep working
until they are coverted in subsequent patches.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 check          |  2 +-
 common/config  | 73 +++++++++++++++++++++++++++++++++-----------------
 common/overlay | 68 +++++++++++++++++++++++-----------------------
 common/rc      | 66 ++++++++++++++++++++++-----------------------
 4 files changed, 116 insertions(+), 93 deletions(-)

diff --git a/check b/check
index afe855bc..0e4a4ab6 100755
--- a/check
+++ b/check
@@ -405,7 +405,7 @@ parse_check_args()
 		--fs)
 			if [ "$2" == "overlay" ];then
 				[ "$FSTYP" == overlay ] || \
-					export OVL_BASE_FSTYP="$FSTYP"
+					export BASE_FSTYP="$FSTYP"
 				FSTYP=overlay
 				export OVERLAY=true
 			else
diff --git a/common/config b/common/config
index 69e5d833..666ec379 100644
--- a/common/config
+++ b/common/config
@@ -651,7 +651,7 @@ _canonicalize_mountpoint()
 		return 0
 	fi
 
-	if [ "$FSTYP" != "overlay" ] || [[ "$name" == OVL_BASE_* ]]; then
+	if [ "$FSTYP" != "overlay" ] || [[ "$name" == BASE_* ]]; then
 		_fatal "common/config: $name ($dir) is not a directory"
 	fi
 
@@ -660,7 +660,7 @@ _canonicalize_mountpoint()
 	# mkdir the overlay mount point dir anyway
 	local base=`basename $dir`
 	local parent=`dirname $dir`
-	parent=`_canonicalize_mountpoint OVL_BASE_$name "$parent"`
+	parent=`_canonicalize_mountpoint BASE_$name "$parent"`
 
 	# prepend the overlay mount point to canonical parent path
 	echo "$parent/$base"
@@ -708,61 +708,84 @@ _overlay_config_override()
 	#
 	# 1. (legacy) SCRATCH/TEST_DEV point to existing directories
 	#    on an already mounted fs.  In this case, the new
-	#    OVL_BASE_SCRATCH/TEST_* vars are set to use the legacy
+	#    BASE_SCRATCH/TEST_* vars are set to use the legacy
 	#    vars values (even though they may not be mount points).
 	#
-	[ ! -d "$TEST_DEV" ] || export OVL_BASE_TEST_DIR="$TEST_DEV"
-	[ ! -d "$SCRATCH_DEV" ] || export OVL_BASE_SCRATCH_MNT="$SCRATCH_DEV"
+	[ ! -d "$TEST_DEV" ] || export BASE_TEST_DIR="$TEST_DEV"
+	[ ! -d "$SCRATCH_DEV" ] || export BASE_SCRATCH_MNT="$SCRATCH_DEV"
 
 	# Config file may specify base fs type, but we obay --fs overlay flag
-	[ "$FSTYP" == overlay ] || export OVL_BASE_FSTYP="$FSTYP"
+	[ "$FSTYP" == overlay ] || export BASE_FSTYP="$FSTYP"
 	export FSTYP=overlay
 
 	# 2. SCRATCH/TEST_DEV point to the base fs partitions.  In this case,
-	#    the new OVL_BASE_SCRATCH/TEST_DEV/MNT vars are set to the values
+	#    the new BASE_SCRATCH/TEST_DEV/MNT vars are set to the values
 	#    of the configured base fs and SCRATCH/TEST_DEV vars are set to the
 	#    overlayfs base and mount dirs inside base fs mount.
-	[ -b "$TEST_DEV" ] || [ -c "$TEST_DEV" ] || [ "$OVL_BASE_FSTYP" == tmpfs ] || return 0
+	if [ ! -b "$TEST_DEV" ] && [ ! -c "$TEST_DEV" ] && \
+	   [ "$BASE_FSTYP" != tmpfs ]; then
+		_export_ovl_base_aliases
+		return 0
+	fi
 
 	# Store original base fs vars
-	export OVL_BASE_TEST_DEV="$TEST_DEV"
-	export OVL_BASE_TEST_DIR="$TEST_DIR"
+	export BASE_TEST_DEV="$TEST_DEV"
+	export BASE_TEST_DIR="$TEST_DIR"
 	# If config does not set MOUNT_OPTIONS, its value may be
 	# leftover from previous _overlay_config_override, so
 	# don't use that value for base fs mount
 	[ "$MOUNT_OPTIONS" != "$OVERLAY_MOUNT_OPTIONS" ] || unset MOUNT_OPTIONS
-	export OVL_BASE_MOUNT_OPTIONS="$MOUNT_OPTIONS"
+	export BASE_MOUNT_OPTIONS="$MOUNT_OPTIONS"
 
 	# Set TEST vars to overlay base and mount dirs inside base fs
-	export TEST_DEV="$OVL_BASE_TEST_DIR"
-	export TEST_DIR="$OVL_BASE_TEST_DIR/$OVL_MNT"
+	export TEST_DEV="$BASE_TEST_DIR"
+	export TEST_DIR="$BASE_TEST_DIR/$OVL_MNT"
 	export MOUNT_OPTIONS="$OVERLAY_MOUNT_OPTIONS"
 
-	[ -b "$SCRATCH_DEV" ] || [ -c "$SCRATCH_DEV" ] || [ "$OVL_BASE_FSTYP" == tmpfs ] || return 0
+	if [ ! -b "$SCRATCH_DEV" ] && [ ! -c "$SCRATCH_DEV" ] && \
+	   [ "$BASE_FSTYP" != tmpfs ]; then
+		_export_ovl_base_aliases
+		return 0
+	fi
 
 	# Store original base fs vars
-	export OVL_BASE_SCRATCH_DEV="$SCRATCH_DEV"
-	export OVL_BASE_SCRATCH_MNT="$SCRATCH_MNT"
+	export BASE_SCRATCH_DEV="$SCRATCH_DEV"
+	export BASE_SCRATCH_MNT="$SCRATCH_MNT"
 
 	# Set SCRATCH vars to overlay base and mount dirs inside base fs
-	export SCRATCH_DEV="$OVL_BASE_SCRATCH_MNT"
-	export SCRATCH_MNT="$OVL_BASE_SCRATCH_MNT/$OVL_MNT"
+	export SCRATCH_DEV="$BASE_SCRATCH_MNT"
+	export SCRATCH_MNT="$BASE_SCRATCH_MNT/$OVL_MNT"
 
 	# Set fsck options, use default if user not set directly.
 	export FSCK_OPTIONS="$OVERLAY_FSCK_OPTIONS"
 	[ -z "$FSCK_OPTIONS" ] && _fsck_opts
 	export IDMAPPED_MOUNTS="$IDMAPPED_MOUNTS"
+
+	_export_ovl_base_aliases
+}
+
+# FIXME: transitional aliases to keep tests that still use the old
+# OVL_BASE_* variable names working.  Remove once all tests are
+# updated to use the generic BASE_* names.
+_export_ovl_base_aliases()
+{
+	export OVL_BASE_FSTYP="$BASE_FSTYP"
+	export OVL_BASE_TEST_DEV="$BASE_TEST_DEV"
+	export OVL_BASE_TEST_DIR="$BASE_TEST_DIR"
+	export OVL_BASE_SCRATCH_DEV="$BASE_SCRATCH_DEV"
+	export OVL_BASE_SCRATCH_MNT="$BASE_SCRATCH_MNT"
+	export OVL_BASE_MOUNT_OPTIONS="$BASE_MOUNT_OPTIONS"
 }
 
 _overlay_config_restore()
 {
 	export OVERLAY=true
-	[ -z "$OVL_BASE_FSTYP" ] || export FSTYP=$OVL_BASE_FSTYP
-	[ -z "$OVL_BASE_TEST_DEV" ] || export TEST_DEV=$OVL_BASE_TEST_DEV
-	[ -z "$OVL_BASE_TEST_DIR" ] || export TEST_DIR=$OVL_BASE_TEST_DIR
-	[ -z "$OVL_BASE_SCRATCH_DEV" ] || export SCRATCH_DEV=$OVL_BASE_SCRATCH_DEV
-	[ -z "$OVL_BASE_SCRATCH_MNT" ] || export SCRATCH_MNT=$OVL_BASE_SCRATCH_MNT
-	[ -z "$OVL_BASE_MOUNT_OPTIONS" ] || export MOUNT_OPTIONS=$OVL_BASE_MOUNT_OPTIONS
+	[ -z "$BASE_FSTYP" ] || export FSTYP=$BASE_FSTYP
+	[ -z "$BASE_TEST_DEV" ] || export TEST_DEV=$BASE_TEST_DEV
+	[ -z "$BASE_TEST_DIR" ] || export TEST_DIR=$BASE_TEST_DIR
+	[ -z "$BASE_SCRATCH_DEV" ] || export SCRATCH_DEV=$BASE_SCRATCH_DEV
+	[ -z "$BASE_SCRATCH_MNT" ] || export SCRATCH_MNT=$BASE_SCRATCH_MNT
+	[ -z "$BASE_MOUNT_OPTIONS" ] || export MOUNT_OPTIONS=$BASE_MOUNT_OPTIONS
 }
 
 # Parse config section options. This function will parse all the configuration
@@ -795,7 +818,7 @@ get_next_config() {
 
 	# We might have overriden FSTYP and TEST/SCRATCH vars with overlay values
 	# in the previous section, so restore them to original values stored in
-	# OVL_BASE_*.
+	# BASE_*.
 	# We need to do this *before* old FSTYP and MOUNT_OPTIONS are recorded
 	# and *before* SCRATCH_DEV and MOUNT_OPTIONS are unset
 	if [ "$FSTYP" == "overlay" ]; then
diff --git a/common/overlay b/common/overlay
index ebb33fdf..1f9e933e 100644
--- a/common/overlay
+++ b/common/overlay
@@ -12,8 +12,8 @@ export OVL_XATTR_NLINK="trusted.overlay.nlink"
 export OVL_XATTR_UPPER="trusted.overlay.upper"
 export OVL_XATTR_METACOPY="trusted.overlay.metacopy"
 
-if [ -n "$OVL_BASE_FSTYP" ];then
-	_source_specific_fs $OVL_BASE_FSTYP
+if [ -n "$BASE_FSTYP" ];then
+	_source_specific_fs $BASE_FSTYP
 fi
 
 # helper function to do the actual overlayfs mount operation
@@ -35,7 +35,7 @@ _overlay_mount_dirs()
 # Mount with mnt/dev of scratch mount and custom mount options
 _overlay_scratch_mount_opts()
 {
-	_mount -t overlay $OVL_BASE_SCRATCH_MNT $SCRATCH_MNT $*
+	_mount -t overlay $BASE_SCRATCH_MNT $SCRATCH_MNT $*
 }
 
 # Mount with same options/mnt/dev of scratch mount, but optionally
@@ -48,7 +48,7 @@ _overlay_scratch_mount_dirs()
 	shift 3
 
 	_overlay_mount_dirs $lowerdir $upperdir $workdir \
-				$* $OVL_BASE_SCRATCH_MNT $SCRATCH_MNT
+				$* $BASE_SCRATCH_MNT $SCRATCH_MNT
 }
 
 _overlay_mkdirs()
@@ -95,8 +95,8 @@ _overlay_base_mount()
 		return 1
 	fi
 
-	if [ $OVL_BASE_FSTYP ]; then
-		_mount -t $OVL_BASE_FSTYP $* $dev $mnt
+	if [ $BASE_FSTYP ]; then
+		_mount -t $BASE_FSTYP $* $dev $mnt
 	else
 		_mount $* $dev $mnt
 	fi
@@ -106,22 +106,22 @@ _overlay_base_mount()
 
 _overlay_base_test_mount()
 {
-	_overlay_base_mount OVL_BASE_TEST_DEV OVL_BASE_TEST_DIR \
-			"$OVL_BASE_TEST_DEV" "$OVL_BASE_TEST_DIR" \
+	_overlay_base_mount BASE_TEST_DEV BASE_TEST_DIR \
+			"$BASE_TEST_DEV" "$BASE_TEST_DIR" \
 			$TEST_FS_MOUNT_OPTS $SELINUX_MOUNT_OPTIONS
 }
 
 _overlay_test_mount()
 {
 	_overlay_base_test_mount && \
-		_overlay_mount $OVL_BASE_TEST_DIR $TEST_DIR $*
+		_overlay_mount $BASE_TEST_DIR $TEST_DIR $*
 }
 
 _overlay_base_scratch_mount()
 {
-	_overlay_base_mount OVL_BASE_SCRATCH_DEV OVL_BASE_SCRATCH_MNT \
-			"$OVL_BASE_SCRATCH_DEV" "$OVL_BASE_SCRATCH_MNT" \
-			$OVL_BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
+	_overlay_base_mount BASE_SCRATCH_DEV BASE_SCRATCH_MNT \
+			"$BASE_SCRATCH_DEV" "$BASE_SCRATCH_MNT" \
+			$BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
 }
 
 _overlay_scratch_mount()
@@ -135,7 +135,7 @@ _overlay_scratch_mount()
 	fi
 
 	_overlay_base_scratch_mount && \
-		_overlay_mount $OVL_BASE_SCRATCH_MNT $SCRATCH_MNT $*
+		_overlay_mount $BASE_SCRATCH_MNT $SCRATCH_MNT $*
 }
 
 _overlay_base_unmount()
@@ -151,13 +151,13 @@ _overlay_base_unmount()
 _overlay_test_unmount()
 {
 	_unmount $TEST_DIR
-	_overlay_base_unmount "$OVL_BASE_TEST_DEV" "$OVL_BASE_TEST_DIR"
+	_overlay_base_unmount "$BASE_TEST_DEV" "$BASE_TEST_DIR"
 }
 
 _overlay_scratch_unmount()
 {
 	_unmount $SCRATCH_MNT
-	_overlay_base_unmount "$OVL_BASE_SCRATCH_DEV" "$OVL_BASE_SCRATCH_MNT"
+	_overlay_base_unmount "$BASE_SCRATCH_DEV" "$BASE_SCRATCH_MNT"
 }
 
 # Check that a specific overlayfs feature is supported
@@ -231,9 +231,9 @@ _require_scratch_overlay_xattr_escapes()
 
 _require_scratch_overlay_verity()
 {
-	local lowerdirs="$OVL_BASE_SCRATCH_MNT/$OVL_UPPER:$OVL_BASE_SCRATCH_MNT/$OVL_LOWER"
+	local lowerdirs="$BASE_SCRATCH_MNT/$OVL_UPPER:$BASE_SCRATCH_MNT/$OVL_LOWER"
 
-	_require_scratch_verity "$OVL_BASE_FSTYP" "$OVL_BASE_SCRATCH_MNT"
+	_require_scratch_verity "$BASE_FSTYP" "$BASE_SCRATCH_MNT"
 
 	_scratch_mkfs > /dev/null 2>&1
 	_overlay_scratch_mount_dirs "$lowerdirs" "-" "-" \
@@ -246,7 +246,7 @@ _require_scratch_overlay_verity()
 # Check kernel support for <lowerdirs>::<lowerdatadir> format
 _require_scratch_overlay_lowerdata_layers()
 {
-	local lowerdirs="$OVL_BASE_SCRATCH_MNT/$OVL_UPPER::$OVL_BASE_SCRATCH_MNT/$OVL_LOWER"
+	local lowerdirs="$BASE_SCRATCH_MNT/$OVL_UPPER::$BASE_SCRATCH_MNT/$OVL_LOWER"
 
 	_scratch_mkfs > /dev/null 2>&1
 	_overlay_scratch_mount_dirs "$lowerdirs" "-" "-" \
@@ -259,8 +259,8 @@ _require_scratch_overlay_lowerdata_layers()
 # Check kernel support for lowerdir+=<lowerdir>,datadir+=<lowerdatadir> format
 _require_scratch_overlay_lowerdir_add_layers()
 {
-	local lowerdir="$OVL_BASE_SCRATCH_MNT/$OVL_UPPER"
-	local datadir="$OVL_BASE_SCRATCH_MNT/$OVL_LOWER"
+	local lowerdir="$BASE_SCRATCH_MNT/$OVL_UPPER"
+	local datadir="$BASE_SCRATCH_MNT/$OVL_LOWER"
 
 	_scratch_mkfs > /dev/null 2>&1
 	_overlay_scratch_mount_opts \
@@ -274,8 +274,8 @@ _require_scratch_overlay_lowerdir_add_layers()
 # Check kernel support for datadir+=<datadir> without "metacopy=on" option
 _require_scratch_overlay_datadir_without_metacopy()
 {
-	local lowerdir="$OVL_BASE_SCRATCH_MNT/$OVL_UPPER"
-	local datadir="$OVL_BASE_SCRATCH_MNT/$OVL_LOWER"
+	local lowerdir="$BASE_SCRATCH_MNT/$OVL_UPPER"
+	local datadir="$BASE_SCRATCH_MNT/$OVL_LOWER"
 
 	_scratch_mkfs > /dev/null 2>&1
 	_overlay_scratch_mount_opts \
@@ -289,8 +289,8 @@ _require_scratch_overlay_datadir_without_metacopy()
 # Check kernel support for the "redirect_dir=followdata" mount option
 _require_scratch_overlay_redirect_followdata()
 {
-	local lowerdir="$OVL_BASE_SCRATCH_MNT/$OVL_UPPER"
-	local datadir="$OVL_BASE_SCRATCH_MNT/$OVL_LOWER"
+	local lowerdir="$BASE_SCRATCH_MNT/$OVL_UPPER"
+	local datadir="$BASE_SCRATCH_MNT/$OVL_LOWER"
 
 	_scratch_mkfs > /dev/null 2>&1
 	_overlay_scratch_mount_opts \
@@ -450,26 +450,26 @@ _overlay_check_fs()
 _check_overlay_test_fs()
 {
 	_overlay_check_fs "$TEST_DIR" \
-		OVL_BASE_TEST_DEV OVL_BASE_TEST_DIR \
-		"$OVL_BASE_TEST_DEV" "$OVL_BASE_TEST_DIR" \
+		BASE_TEST_DEV BASE_TEST_DIR \
+		"$BASE_TEST_DEV" "$BASE_TEST_DIR" \
 		$TEST_FS_MOUNT_OPTS $SELINUX_MOUNT_OPTIONS
 }
 
 _check_overlay_scratch_fs()
 {
 	_overlay_check_fs "$SCRATCH_MNT" \
-		OVL_BASE_SCRATCH_DEV OVL_BASE_SCRATCH_MNT \
-		"$OVL_BASE_SCRATCH_DEV" "$OVL_BASE_SCRATCH_MNT" \
-		$OVL_BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
+		BASE_SCRATCH_DEV BASE_SCRATCH_MNT \
+		"$BASE_SCRATCH_DEV" "$BASE_SCRATCH_MNT" \
+		$BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
 }
 
 _repair_overlay_scratch_fs()
 {
 	# Base fs needs to be mounted for overlayfs check
 	_overlay_base_scratch_mount
-	_overlay_fsck_dirs $OVL_BASE_SCRATCH_MNT/$OVL_LOWER \
-		$OVL_BASE_SCRATCH_MNT/$OVL_UPPER \
-		$OVL_BASE_SCRATCH_MNT/$OVL_WORK -y
+	_overlay_fsck_dirs $BASE_SCRATCH_MNT/$OVL_LOWER \
+		$BASE_SCRATCH_MNT/$OVL_UPPER \
+		$BASE_SCRATCH_MNT/$OVL_WORK -y
 	local res=$?
 	case $res in
 	$FSCK_OK|$FSCK_NONDESTRUCT)
@@ -529,9 +529,9 @@ _unionmount_testsuite_run()
 	# for both layers in samefs runs.
 	if (echo $* | grep -qv samefs) ; then
 		_overlay_base_test_mount
-		export UNIONMOUNT_LOWERDIR=$OVL_BASE_TEST_DIR/union
+		export UNIONMOUNT_LOWERDIR=$BASE_TEST_DIR/union
 	fi
-	export UNIONMOUNT_BASEDIR=$OVL_BASE_SCRATCH_MNT/union
+	export UNIONMOUNT_BASEDIR=$BASE_SCRATCH_MNT/union
 	export UNIONMOUNT_MNTOPTIONS="$OVERLAY_MOUNT_OPTIONS"
 
 	_scratch_mkfs
diff --git a/common/rc b/common/rc
index 750a8d83..8f812abc 100644
--- a/common/rc
+++ b/common/rc
@@ -574,7 +574,7 @@ _scratch_cycle_mount()
         return
         ;;
     overlay)
-        if [ "$OVL_BASE_FSTYP" = tmpfs ]; then
+        if [ "$BASE_FSTYP" = tmpfs ]; then
             _unmount $SCRATCH_MNT
             unmounted=true
         fi
@@ -592,13 +592,13 @@ _scratch_shutdown()
 {
 	if [ $FSTYP = "overlay" ]; then
 		# In lagacy overlay usage, it may specify directory as
-		# SCRATCH_DEV, in this case OVL_BASE_SCRATCH_DEV
-		# will be null, so check OVL_BASE_SCRATCH_DEV before
+		# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
+		# will be null, so check BASE_SCRATCH_DEV before
 		# running shutdown to avoid shutting down base fs accidently.
-		if [ -z $OVL_BASE_SCRATCH_DEV ]; then
+		if [ -z $BASE_SCRATCH_DEV ]; then
 			_fail "_scratch_shutdown: call _require_scratch_shutdown first in test"
 		else
-			$here/src/godown $* $OVL_BASE_SCRATCH_MNT
+			$here/src/godown $* $BASE_SCRATCH_MNT
 		fi
 	else
 		$here/src/godown $* $SCRATCH_MNT
@@ -610,7 +610,7 @@ _scratch_shutdown()
 _scratch_shutdown_handle()
 {
 	if [ $FSTYP = "overlay" ]; then
-		echo $OVL_BASE_SCRATCH_MNT
+		echo $BASE_SCRATCH_MNT
 	else
 		echo $SCRATCH_MNT
 	fi
@@ -620,10 +620,10 @@ _scratch_shutdown_and_syncfs()
 {
 	if [ $FSTYP = "overlay" ]; then
 		# In legacy overlay usage, it may specify directory as
-		# SCRATCH_DEV, in this case OVL_BASE_SCRATCH_DEV
-		# will be null, so check OVL_BASE_SCRATCH_DEV before
+		# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
+		# will be null, so check BASE_SCRATCH_DEV before
 		# running shutdown to avoid shutting down base fs accidently.
-		if [ -z $OVL_BASE_SCRATCH_DEV ]; then
+		if [ -z $BASE_SCRATCH_DEV ]; then
 			_fail "_scratch_shutdown: call _require_scratch_shutdown first in test"
 		fi
 		# This command is complicated a bit because in the case of overlayfs the
@@ -748,7 +748,7 @@ _test_cycle_mount()
         return
         ;;
     overlay)
-        if [ "$OVL_BASE_FSTYP" = tmpfs ]; then
+        if [ "$BASE_FSTYP" = tmpfs ]; then
             _unmount $TEST_DIR
             unmounted=true
         fi
@@ -990,10 +990,10 @@ _scratch_cleanup_files()
 	case $FSTYP in
 	overlay)
 		# Avoid rm -rf /* if we messed up
-		[ -n "$OVL_BASE_SCRATCH_MNT" ] || return 1
+		[ -n "$BASE_SCRATCH_MNT" ] || return 1
 		_overlay_base_scratch_mount || return 1
-		rm -rf $OVL_BASE_SCRATCH_MNT/* || return 1
-		_overlay_mkdirs $OVL_BASE_SCRATCH_MNT
+		rm -rf $BASE_SCRATCH_MNT/* || return 1
+		_overlay_mkdirs $BASE_SCRATCH_MNT
 		# leave base fs mouted so tests can setup lower/upper dir files
 		;;
 	*)
@@ -1581,12 +1581,12 @@ _repair_scratch_fs()
 	local dev=$SCRATCH_DEV
 	local fstyp=$FSTYP
 	local fsopts=
-	if [ $FSTYP = "overlay" -a -n "$OVL_BASE_SCRATCH_DEV" ]; then
+	if [ $FSTYP = "overlay" -a -n "$BASE_SCRATCH_DEV" ]; then
 		_repair_overlay_scratch_fs
 		# Fall through to repair base fs
-		dev=$OVL_BASE_SCRATCH_DEV
-		fstyp=$OVL_BASE_FSTYP
-		_unmount $OVL_BASE_SCRATCH_MNT
+		dev=$BASE_SCRATCH_DEV
+		fstyp=$BASE_FSTYP
+		_unmount $BASE_SCRATCH_MNT
 	fi
 	if [[ "$FSTYP" =~ ext[234]$ ]]; then
 		fsopts="-f"
@@ -2080,13 +2080,13 @@ _require_scratch_nocheck()
 		fi
 		;;
 	overlay)
-		if [ -z "$OVL_BASE_SCRATCH_MNT" -o ! -d "$OVL_BASE_SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$OVL_BASE_SCRATCH_MNT as ovl base dir"
+		if [ -z "$BASE_SCRATCH_MNT" -o ! -d "$BASE_SCRATCH_MNT" ]; then
+			_notrun "this test requires a valid \$BASE_SCRATCH_MNT as ovl base dir"
 		fi
-		# if $SCRATCH_MNT is derived from $OVL_BASE_SCRATCH_MNT then
+		# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
 		# don't check $SCRATCH_MNT dir here because base fs may not be mounted
 		# and we will create the mount point anyway on _overlay_mount
-		if [ "$SCRATCH_MNT" != "$OVL_BASE_SCRATCH_MNT/$OVL_MNT" -a ! -d "$SCRATCH_MNT" ]; then
+		if [ "$SCRATCH_MNT" != "$BASE_SCRATCH_MNT/$OVL_MNT" -a ! -d "$SCRATCH_MNT" ]; then
 			_notrun "this test requires a valid \$SCRATCH_MNT"
 		fi
 		;;
@@ -2307,7 +2307,7 @@ _require_test()
 		fi
 		;;
 	overlay)
-		if [ -z "$OVL_BASE_TEST_DIR" -o ! -d "$OVL_BASE_TEST_DIR" ]; then
+		if [ -z "$BASE_TEST_DIR" -o ! -d "$BASE_TEST_DIR" ]; then
 			_notrun "this test requires a valid \$TEST_DIR as ovl base dir"
 		fi
 		if [ ! -d "$TEST_DIR" ]; then
@@ -2830,8 +2830,8 @@ _filesystem_timestamp_range()
 		echo "$s64min $s64max"
 		;;
 	overlay)
-		if [ ! -z $OVL_BASE_FSTYP -a $OVL_BASE_FSTYP != "overlay" ]; then
-			_filesystem_timestamp_range $OVL_BASE_TEST_DEV $OVL_BASE_FSTYP
+		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
+			_filesystem_timestamp_range $BASE_TEST_DEV $BASE_FSTYP
 		else
 			echo "-1 -1"
 		fi
@@ -3442,8 +3442,8 @@ _fstyp_has_non_default_seek_data_hole()
 		return $?
 		;;
 	overlay)
-		if [ ! -z $OVL_BASE_FSTYP -a $OVL_BASE_FSTYP != "overlay" ]; then
-			_fstyp_has_non_default_seek_data_hole $OVL_BASE_FSTYP
+		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
+			_fstyp_has_non_default_seek_data_hole $BASE_FSTYP
 			return $?
 		else
 			# Assume that base fs has default behavior
@@ -4198,14 +4198,14 @@ _require_scratch_shutdown()
 	_scratch_mount
 
 	if [ $FSTYP = "overlay" ]; then
-		if [ -z $OVL_BASE_SCRATCH_DEV ]; then
+		if [ -z $BASE_SCRATCH_DEV ]; then
 			# In legacy overlay usage, it may specify directory as
-			# SCRATCH_DEV, in this case OVL_BASE_SCRATCH_DEV
-			# will be null, so check OVL_BASE_SCRATCH_DEV before
+			# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
+			# will be null, so check BASE_SCRATCH_DEV before
 			# running shutdown to avoid shutting down base fs accidently.
-			_notrun "This test requires a valid $OVL_BASE_SCRATCH_DEV as ovl base fs"
+			_notrun "This test requires a valid \$BASE_SCRATCH_DEV as ovl base fs"
 		else
-			$here/src/godown -f $OVL_BASE_SCRATCH_MNT 2>&1 \
+			$here/src/godown -f $BASE_SCRATCH_MNT 2>&1 \
 			|| _notrun "Underlying filesystem does not support shutdown"
 		fi
 	else
@@ -4405,9 +4405,9 @@ _has_metadata_journaling()
 		;;
 	overlay)
 		# metadata journaling check is based on base filesystem configurations
-		# and  because --fs overlay option saves those configurations to OVL_BASE_*,
+		# and  because --fs overlay option saves those configurations to BASE_*,
 		# adding restore/override the configurations before/after the check.
-		if [ ! -z $OVL_BASE_FSTYP -a $OVL_BASE_FSTYP != "overlay" ]; then
+		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
 			local ret
 
 			_overlay_config_restore
-- 
2.56.0

