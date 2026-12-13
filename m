Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197468;
	b=mlF7eOytfRnzqbQ2G2LW9Rac2WZg6bABM+g2/NEkCtoHf2avT6GVV+wFC2Cy/C7RXV36
	 ih/K9gQGJeYAPrd/xHosbVpkszn8MtCDNANZMBs4sHL6Ey1Q2wfnaVr9ilQIayB68idSi
	 D2oJmLpc3p58v60FFCbTQZrgDS7RHI3K3qVH93QWTqBUe75Gv92X6onGjdAk4AkYvlrQl
	 NrDhyTCyfIlggsFMnKh7m+9nQMLKIRNb96648gm/12MI0lGj4UXB+FBvt1ZI/Cze4zJvo
	 09vv3aRQ3lZpaEClspjibC8i4ASWhzRFZGE8diOVuaSNNryAhvx/FRR6LWJDVf6kgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sdsK4ZTj97IB8jUzYoxItURX98kvZLDy3op+K3vv+3w=;
	b=YQVvXLFT2CVm4RrqQWi/Y1vhaiPGDe74ACIYZZRxiy2sy/qUfpgSWIvMhg7hcqyhoghu
	 wjiOhQwguL5RiFw9Pbi7XUWTn/JKdnd/ilvVppezLm6BmzjM+LgiDresKdhKecDcn7W66
	 97ksdi+rekiwo9wLbNdYhJRhyGJQqATkjMnLaCeJXOgWwXf5Iojwy6swxsnWCMEsTfYJ6
	 votRXN0FbdhbzOjRdiU3ismgG9QhuI9Nwqt1vXBsJ5McGjV4wbC8QXAiieVYwuem2LGeg
	 5UvQeBlnRiHWqvlo2oJ1oCM5BZdY2akhq+gSj9aScKcbQWF43i3NXfNRg7q3TBmCcHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzc8x8eB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE47B606A329;
	Sun, 13 Dec 2026 21:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzc8x8eB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A211F01567;
	Sun, 13 Dec 2026 21:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197468;
	bh=sdsK4ZTj97IB8jUzYoxItURX98kvZLDy3op+K3vv+3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hzc8x8eBEI+t49o0b2CFgYcQ1UvYTOJJXKy04vDh8Ud1tfiEu0Z0qJkvO84N4X6af
	 X6ZNVrmTKPH5+x0XqWY2MbKk54cYndwFauvnck/Pd3w0zqQ5fCm1KJ0FSSkhQb1CtJ
	 MUd5+2nscK3Lwe6b9FK0qRE3NAoY85MOG1oSDzs36qBkba1iJ/bRAc2WZq06HJ6/I5
	 8hfpbv5F5lLOZ998w4jHPVEDnItrgMWzpb04zc519LCFRaf6mGcn+N07fGIepFRiH8
	 jeIOWSPJ4N2lv+f4k7skJsxr0J/p0/o8iR/+1RxfcXM13xAYGL7LmGmj2IMwCR6Amj
	 kD4PW3BexT7Sg==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 4/4] common/rc: wire up the nfs mount helpers
Date: Mon, 14 Dec 2026 05:30:44 +0800
Message-ID: <20261213213057.3854434-4-zlang@kernel.org>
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

Route nfs mount/unmount/mkfs through the new helpers, recreate the
base test fs in _test_mkfs(), and unmount the nfs mounts in
_repair_scratch_fs() before repairing the base fs in managed mode.

The mid-test config round-trips (_test_mkfs(), _nfs_scratch_mkfs(),
and _has_metadata_journaling()) switch to the base fs variables
directly instead of calling _upper_config_restore(), whose unexport
side effect would drop the export out from under a live nfs mount.

The timestamp range and seek data/hole delegations now apply to
overlayfs only: nfs timestamp clamping is not visible to the client
through the attribute cache, and nfs seek behavior is
version-dependent.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/rc | 74 +++++++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 61 insertions(+), 13 deletions(-)

diff --git a/common/rc b/common/rc
index faa44505..1a3624e8 100644
--- a/common/rc
+++ b/common/rc
@@ -461,6 +461,9 @@ _try_scratch_mount()
 	if [ "$FSTYP" == "overlay" ]; then
 		_overlay_scratch_mount $*
 		return $?
+	elif [ "$FSTYP" == "nfs" ]; then
+		_nfs_scratch_mount $*
+		return $?
 	fi
 	_mount -t $FSTYP$FUSE_SUBTYP `_scratch_mount_options $*`
 	mount_ret=$?
@@ -537,6 +540,9 @@ _scratch_unmount()
 	overlay)
 		_overlay_scratch_unmount
 		;;
+	nfs)
+		_nfs_scratch_unmount
+		;;
 	btrfs)
 		_unmount $SCRATCH_MNT
 		;;
@@ -706,6 +712,9 @@ _test_mount()
     elif [ "$FSTYP" == "overlay" ]; then
         _overlay_test_mount $*
         return $?
+    elif [ "$FSTYP" == "nfs" ]; then
+        _nfs_test_mount $*
+        return $?
     fi
 
     _test_options mount
@@ -721,6 +730,8 @@ _test_unmount()
 {
 	if [ "$FSTYP" == "overlay" ]; then
 		_overlay_test_unmount
+	elif [ "$FSTYP" == "nfs" ]; then
+		_nfs_test_unmount
 	else
 		_unmount $TEST_DEV
 	fi
@@ -855,8 +866,24 @@ _metadump_dev() {
 _test_mkfs()
 {
     case $FSTYP in
-    nfs*)
-	# do nothing for nfs
+    nfs)
+	# a managed base fs needs to be recreated on the base fs device,
+	# a legacy user provided nfs server needs nothing
+	if _is_base_fs_managed; then
+		local fstyp=$FSTYP dev=$TEST_DEV ret
+
+		# unmount the nfs mount and its base fs, if any
+		_nfs_test_unmount
+		# mkfs the base fs with its own config vars, without the
+		# config restore side effects on upper fs state
+		FSTYP=$BASE_FSTYP
+		TEST_DEV=$BASE_TEST_DEV
+		_test_mkfs $*
+		ret=$?
+		FSTYP=$fstyp
+		TEST_DEV=$dev
+		[ $ret -eq 0 ] || return $ret
+	fi
 	;;
     afs*)
 	# do nothing for afs
@@ -977,9 +1004,16 @@ _scratch_cleanup_files()
 	if _is_base_fs_managed; then
 		# Avoid rm -rf /* if we messed up
 		[ -n "$BASE_SCRATCH_MNT" ] || return 1
-		_overlay_base_scratch_mount || return 1
-		rm -rf $BASE_SCRATCH_MNT/* || return 1
-		_overlay_mkdirs $BASE_SCRATCH_MNT
+		case "$FSTYP" in
+		overlay)
+			_overlay_base_scratch_mount || return 1
+			rm -rf $BASE_SCRATCH_MNT/* || return 1
+			_overlay_mkdirs $BASE_SCRATCH_MNT
+			;;
+		nfs)
+			_nfs_scratch_mkfs || return 1
+			;;
+		esac
 		# leave base fs mouted so tests can setup lower/upper dir files
 		return
 	fi
@@ -1567,11 +1601,19 @@ _repair_scratch_fs()
 	local fstyp=$FSTYP
 	local fsopts=
 	if _is_base_scratch_owned; then
-		_repair_overlay_scratch_fs
+		case "$FSTYP" in
+		overlay)
+			_repair_overlay_scratch_fs
+			_unmount $BASE_SCRATCH_MNT
+			;;
+		nfs)
+			# unmount the nfs mount and its base fs
+			_nfs_scratch_unmount
+			;;
+		esac
 		# Fall through to repair base fs
 		dev=$BASE_SCRATCH_DEV
 		fstyp=$BASE_FSTYP
-		_unmount $BASE_SCRATCH_MNT
 	fi
 	if [[ "$FSTYP" =~ ext[234]$ ]]; then
 		fsopts="-f"
@@ -2801,7 +2843,7 @@ _filesystem_timestamp_range()
 	s64max=$(((1<<63)-1))
 	s64min=$((1<<63))
 
-	if _is_upper_fs "$fstyp" && _is_base_test_owned; then
+	if [ "$fstyp" = overlay ] && _is_base_test_owned; then
 		_filesystem_timestamp_range $BASE_TEST_DEV $BASE_FSTYP
 		return
 	fi
@@ -3421,7 +3463,7 @@ _fstyp_has_non_default_seek_data_hole()
 		local fstyp=$1
 	fi
 
-	if _is_upper_fs "$fstyp" && _is_base_test_owned; then
+	if [ "$fstyp" = overlay ] && _is_base_test_owned; then
 		_fstyp_has_non_default_seek_data_hole $BASE_FSTYP
 		return
 	fi
@@ -4365,12 +4407,18 @@ _has_metadata_journaling()
 	fi
 
 	if _is_base_test_owned; then
-		local ret
-
-		_upper_config_restore
+		local ret fstyp=$FSTYP dev=$TEST_DEV mopts=$MOUNT_OPTIONS
+		# Evaluate the base fs with its own config vars, without
+		# running the full config restore (which has side effects
+		# on upper fs state, e.g. removes nfs exports).
+		FSTYP=$BASE_FSTYP
+		TEST_DEV=$BASE_TEST_DEV
+		MOUNT_OPTIONS=$BASE_MOUNT_OPTIONS
 		_has_metadata_journaling
 		ret=$?
-		_upper_config_override
+		FSTYP=$fstyp
+		TEST_DEV=$dev
+		MOUNT_OPTIONS=$mopts
 		return $ret
 	fi
 
-- 
2.56.0

