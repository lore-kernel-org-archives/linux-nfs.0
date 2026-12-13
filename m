Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197466;
	b=tRHUwZI35Vl4qLVntaY7yI9t0C0Bveoktc2URlygbyfbvtCksqDKdh3s154aJAVC9wt4
	 7xiFF7Jphpv2zdoZJiz8kk59NTQkFXK/coFup7SnoAKw2q/qN+yVTZ0y7+OZrIQ9U+A66
	 xs70mse7wNdNJNZBpqCJtmAoy8sWOz6yJJMmjoQcF0zNHtthbHm5A/xY55XKbDeX2ZLg9
	 d6gpjjLfiOQKuj68RvdQ2wJIwIhM59fgKf7UaIXbyozVL7XIWLL+Rk92nBWr27lSJUUXP
	 DTaAqgYT850JdbRFSzlvBO14y26eoZ8PSxT7c0BAzpEGKGd1tLNfbYPhJYxEK5RAkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=061GpPoKm6OEgNh/wdALtT3FHmBTQHaFKqE3atjXzjQ=;
	b=N34E3no8vW36rj3FS+x555WSiz5Dr74AHXLTqSeldvtG0I3FlLWLWychSqB0b9vfVpu7
	 /mTSAj6dmfhPwIVEO8FiUJYHq0SVVUb5m+pCeui9vQ+ABOqmlWPgex+DyN3om3R/vKYgM
	 OBeeoovqdRV1OedUKu0Xxcx6lEHnz7JGH6hNrJ8sZf2HcfjuBcNybTsngBQNZ1K+xXFBA
	 hYW+DPOIV7o5HruCTTOPIi0vMfILBck9bUKFhMeX+Hv4sjiw0AcPIbBD6lPkhR7YZMx2l
	 NMVYwJxi2J72mBXAQkEXFbDPork1DlCqRIc2qQfwo2ARsh/7eBDur2xT0b6qvV5dRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2kX0xsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F7D606A329;
	Sun, 13 Dec 2026 21:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2kX0xsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D68561F01563;
	Sun, 13 Dec 2026 21:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197466;
	bh=061GpPoKm6OEgNh/wdALtT3FHmBTQHaFKqE3atjXzjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L2kX0xsEfs/Np0o5vFUfdAucBU3r7o31yFqtHVhgWahGjOU2SjUijzoCePhj4pO9a
	 izRZ5BMMW8uBwOi3A/waEqK3Y+W4SU4+Ynuec5DOkUiWYnr+XLOPLL5oydJ9S3k+dr
	 rXCbhUwEoUqoxwoO6SPddK6KTlZ0YbEmamLie6Pc+FRbLucIJ6MLoi7xTJ0GgWTADe
	 AQ0JRIquipSFiWZmEFKTEx7aup171sbshYGTxHAL81gPyYlT4iHrRR3lYfsIVWixHZ
	 BzT2fOHlRnJa0BRFfJJxbgzyyXFGfiTMH+87+nUHhHpPnecM8pQDc5nc1UtmyI6nJ1
	 b0T1ouZQszpeQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 3/4] common/nfs: add mount helpers for managed nfs setups
Date: Mon, 14 Dec 2026 05:30:43 +0800
Message-ID: <20261213213057.3854434-3-zlang@kernel.org>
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

Add mount/unmount lifecycle helpers for a managed nfs setup, where
the base fs directories are exported by the local nfs server and the
nfs mounts live inside the base fs mounts.

_nfs_mount() refuses to mount if the base fs is not mounted, exports
the directory with $NFS_EXPORT_OPTIONS (default
"rw,no_root_squash,insecure"), and mounts it.  The export is removed
on unmount because nfsd pins the exported filesystem until the export
is gone; the base fs unmount retries for the same reason, since nfsd
may hold file cache references for a while after the last close.
_nfs_scratch_mkfs() reformats the base scratch fs using the base fs
config variables.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/nfs | 198 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 198 insertions(+)

diff --git a/common/nfs b/common/nfs
index a03eaf48..73cfaf4d 100644
--- a/common/nfs
+++ b/common/nfs
@@ -1,6 +1,204 @@
 #
 # NFS specific common functions.
 #
+# In managed base fs mode (see _nfs_config_override in common/config)
+# the base fs mount dirs are exported by the local nfs server and the
+# nfs mounts live inside the base fs mounts:
+#
+#   BASE_TEST_DIR=/mnt/test            (base fs mount)
+#   TEST_DEV      = localhost:/mnt/test/nfs-export
+#   TEST_DIR      = /mnt/test/nfs-mnt
+#
+# The base fs is mounted and unmounted together with the nfs mount,
+# in the same way overlayfs handles its base fs mounts.
+
+# Options for exporting the base fs dirs on the local nfs server
+export NFS_EXPORT_OPTIONS=${NFS_EXPORT_OPTIONS:="rw,no_root_squash,insecure"}
+
+if [ -n "$BASE_FSTYP" ];then
+	_source_specific_fs $BASE_FSTYP
+fi
+
+# helper function to do the actual nfs mount operation.
+# Given a base fs dir, export it on the local nfs server and mount
+# the export on the given mnt.
+_nfs_mount()
+{
+	local export_dir=$1
+	local mnt=$2
+	shift 2
+
+	# In managed base fs mode the export dir lives on the base fs
+	# mount: never mount the nfs export without the base fs being
+	# mounted, otherwise the dir lands on whatever filesystem is
+	# underneath (e.g. the root fs) and the nfs server would serve
+	# that instead of the base fs.
+	if _is_base_fs_managed; then
+		local devname dev mntname base_mnt
+
+		case "$export_dir" in
+		"$BASE_TEST_DIR"/*)
+			devname=BASE_TEST_DEV; dev=$BASE_TEST_DEV
+			mntname=BASE_TEST_DIR; base_mnt=$BASE_TEST_DIR
+			;;
+		"$BASE_SCRATCH_MNT"/*)
+			devname=BASE_SCRATCH_DEV; dev=$BASE_SCRATCH_DEV
+			mntname=BASE_SCRATCH_MNT; base_mnt=$BASE_SCRATCH_MNT
+			;;
+		esac
+		[ -z "$dev" ] || \
+			_check_mounted_on $devname $dev $mntname $base_mnt || return 1
+	fi
+
+	mkdir -p $export_dir $mnt
+
+	# Re-export is a no-op if the dir is already exported, so it is
+	# safe to call on every mount.
+	$EXPORTFS_PROG -o $NFS_EXPORT_OPTIONS "$NFS_SERVER:$export_dir" || return 1
+	_mount -t $FSTYP `_common_dev_mount_options $*` "$NFS_SERVER:$export_dir" $mnt
+}
+
+_nfs_base_mount()
+{
+	local devname=$1
+	local mntname=$2
+	local dev=$3
+	local mnt=$4
+	shift 4
+
+	if [ -z "$dev" -o -z "$mnt" ] || \
+		_check_mounted_on $devname $dev $mntname $mnt; then
+		_idmapped_mount $dev $mnt
+		# no base fs or already mounted
+		return 0
+	elif [ $? -ne 1 ]; then
+		# base fs mounted but not on mount point
+		return 1
+	fi
+
+	if [ $BASE_FSTYP ]; then
+		_mount -t $BASE_FSTYP $* $dev $mnt
+	else
+		_mount $* $dev $mnt
+	fi
+
+	_idmapped_mount $dev $mnt
+}
+
+_nfs_base_test_mount()
+{
+	_nfs_base_mount BASE_TEST_DEV BASE_TEST_DIR \
+			"$BASE_TEST_DEV" "$BASE_TEST_DIR" \
+			$BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
+}
+
+_nfs_test_mount()
+{
+	if _is_base_fs_managed; then
+		_nfs_base_test_mount && \
+			_nfs_mount $BASE_TEST_DIR/$NFS_EXPORT $TEST_DIR $*
+	else
+		# legacy: mount the user provided server:/export URL directly
+		_mount -t $FSTYP `_common_dev_mount_options $*` $TEST_DEV $TEST_DIR
+	fi
+}
+
+_nfs_base_scratch_mount()
+{
+	_nfs_base_mount BASE_SCRATCH_DEV BASE_SCRATCH_MNT \
+			"$BASE_SCRATCH_DEV" "$BASE_SCRATCH_MNT" \
+			$BASE_MOUNT_OPTIONS $SELINUX_MOUNT_OPTIONS
+}
+
+_nfs_scratch_mount()
+{
+	if _is_base_fs_managed; then
+		_nfs_base_scratch_mount && \
+			_nfs_mount $BASE_SCRATCH_MNT/$NFS_EXPORT $SCRATCH_MNT $*
+	else
+		# legacy: mount the user provided server:/export URL directly
+		_mount -t $FSTYP `_common_dev_mount_options $*` $SCRATCH_DEV $SCRATCH_MNT
+	fi
+}
+
+# Reformat the base scratch fs, mount it and recreate the nfs export
+# dir.  Leaves the base fs mounted for tests to setup files.
+_nfs_scratch_mkfs()
+{
+	local fstyp=$FSTYP dev=$SCRATCH_DEV mnt=$SCRATCH_MNT ret
+
+	# unmount the nfs mount and its base fs, if any
+	_nfs_scratch_unmount
+
+	# mkfs the base scratch fs with its own config vars, without
+	# the config restore side effects on upper fs state
+	FSTYP=$BASE_FSTYP
+	SCRATCH_DEV=$BASE_SCRATCH_DEV
+	SCRATCH_MNT=$BASE_SCRATCH_MNT
+	_scratch_mkfs
+	ret=$?
+	FSTYP=$fstyp
+	SCRATCH_DEV=$dev
+	SCRATCH_MNT=$mnt
+	[ $ret -eq 0 ] || return $ret
+
+	_nfs_base_scratch_mount || return 1
+	rm -rf $BASE_SCRATCH_MNT/$NFS_EXPORT/* || return 1
+	mkdir -p $BASE_SCRATCH_MNT/$NFS_EXPORT || return 1
+}
+
+# Check that a dir is a mount point, without filtering by fs type
+# (_is_dir_mountpoint filters by $FSTYP, which cannot match the actual
+# nfs mount type, e.g. nfs4).
+_nfs_is_mounted()
+{
+	findmnt -rncv -o TARGET "$1" | head -1 | grep -q .
+}
+
+_nfs_base_unmount()
+{
+	local dev=$1
+	local mnt=$2
+	local i
+
+	[ -n "$dev" -a -n "$mnt" ] || return 0
+	_nfs_is_mounted $mnt || return 0
+
+	# nfsd may hold a reference on the exported filesystem until its
+	# file cache is laundered after the last close (default 8s, the
+	# timing varies), retry until then
+	for ((i = 0; i < 60; i++)); do
+		_unmount $mnt > /dev/null 2>&1 && return 0
+		sleep 0.5
+	done
+
+	# still mounted: real failure, report it
+	_unmount $mnt
+}
+
+_nfs_test_unmount()
+{
+	_nfs_is_mounted $TEST_DIR && _unmount $TEST_DIR
+	if _is_base_fs_managed; then
+		# nfsd holds a reference on the exported filesystem until
+		# the export is removed, so the base fs cannot be unmounted
+		# while the export is still registered
+		$EXPORTFS_PROG -u "$NFS_SERVER:$BASE_TEST_DIR/$NFS_EXPORT" 2> /dev/null
+		_nfs_base_unmount "$BASE_TEST_DEV" "$BASE_TEST_DIR"
+	fi
+}
+
+_nfs_scratch_unmount()
+{
+	_nfs_is_mounted $SCRATCH_MNT && _unmount $SCRATCH_MNT
+	if _is_base_fs_managed; then
+		# nfsd holds a reference on the exported filesystem until
+		# the export is removed, so the base fs cannot be unmounted
+		# while the export is still registered
+		$EXPORTFS_PROG -u "$NFS_SERVER:$BASE_SCRATCH_MNT/$NFS_EXPORT" 2> /dev/null
+		_nfs_base_unmount "$BASE_SCRATCH_DEV" "$BASE_SCRATCH_MNT"
+	fi
+}
 
 # given an NFS export and a NFS version number, return 0 if
 # the mounted NFS is the given version. e.g.
-- 
2.56.0

