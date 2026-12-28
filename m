Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477035;
	b=waDLaRVbfdl9/1+FPylN/hXUfjyjXMthyj38o0PEJcQqR72USXSaqDUd1lVXzJnbGBwm
	 9D/ByJa0M+FHlTqcVSkrknJZt+Wy9j76ArSZBeWzk8ux/QoieRZ0WCKweOeBGfCgtvB1+
	 DWLtvGlDCUPJ73Gt9//KVNSwVvxbAaZ/b46eYXBYRXDWJjQaBJahevcV8B2o6ynFfDSZl
	 fSbJcWpZ+LoipygiSA/0ILBN36UgTN5QJtpfWSYxEL4j2slvUnbh8GeeGlNc7JfENkZys
	 +Il9o5/MB97s35db2nHWNJZYfOkhY57J0KTEE4dKWjJFNcDUeoV0vE6Vsmon3Ybr1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/nRMlXo5TUcNTOKMni6nm7B7sNlYxthQKwvewr/0OaM=;
	b=3D+GhiE4jdkHYPYHePUWAWLUULsLybKCAeTKgYBYZ27gsAqWBH6WV3YKJ+b0eiMKxWBp
	 qNd7iWgL6a00Yf0oNXWnqr4UU+OFGQvJriYZ3Sj+fNW06YEv4EC4DyYlskPDGF35iBLzX
	 DpGEMyIBc/AfwhS6DvWq6BkUuMVdABxo36FHH5oN+QjU+dqW8bVs+EK1hxaVfpFEbXdbT
	 ZmKihQvwhcpcC0YpeCgCjz5CF6UURsxhdEqr9fMiKAQ1zloCxS3ALxb0fhSPBL1RcJT9d
	 7drloq5CEpNGAldWtwATKdoDHQCHJC9Myc6S/nGH9ZJCF2tafUsEKMpM+I4uJI1TlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WziCuzU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8D2606A31F;
	Mon, 28 Dec 2026 16:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WziCuzU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069BB1F000DA;
	Mon, 28 Dec 2026 16:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477034;
	bh=/nRMlXo5TUcNTOKMni6nm7B7sNlYxthQKwvewr/0OaM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WziCuzU5UJtlUQwkO1p+rGzdARxvT5742LJWI8HJSMA2nh+2Ad/TgHMjJVF5D+b9V
	 GeV9sPbLjDQQU5FBro/ynt/IftG6Htpg3kgBUtokbBDZkPSZ1aBZlfLUl7AuxA4gV0
	 5aUdKUHBKEA7cZlGuunV8uCSayUYFEzC7t5g58ICdT1LMOaGr87XhObSeAsCJJOLg6
	 Yr1j3PERhKEKqKYQ+jXQhYbhz9Wnoz84v3ZztocKTmuQakD16QUb3zcog+oW6KTynz
	 QP1jZAPoFA2Gb+CcaxK/kW1mqTF2uTiyAnG95qvvyUDTkvfc9tTW11h8cL0DFkrzy6
	 kAhA7rop7eumQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [RFC PATCH 1/3] common/rc: add shallow test mount and unmount helpers
Date: Tue, 29 Dec 2026 00:57:08 +0800
Message-ID: <20261228165710.2851876-2-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261228165710.2851876-1-zlang@kernel.org>
References: <20261228165710.2851876-1-zlang@kernel.org>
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

Managed upper filesystems (overlay, and nfs in base-fs mode) take
the base fs down together with the upper mount; tests that cycle the
upper fs by hand need the base fs (and, for nfs, the export) to stay
alive.

Extract the shallow mount logic from _test_mount() into
_test_mount_shallow(), mirroring _try_scratch_mount_shallow(), and
have _test_mount() fall through to it.  The ceph-fuse special case
moves into _test_mount_shallow() along with the generic body: it is
part of how the upper fs is mounted, not of base fs management.  Add
the matching _test_unmount_shallow() and use it in _test_unmount().
Use the new helper in the legacy nfs test mount as well, mirroring
the scratch side.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/nfs |  2 +-
 common/rc  | 59 ++++++++++++++++++++++++++++++++++++++++++------------
 2 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/common/nfs b/common/nfs
index 98e78416..26da7610 100644
--- a/common/nfs
+++ b/common/nfs
@@ -103,7 +103,7 @@ _nfs_test_mount()
 				$(_test_dev_mount_options $*)
 	else
 		# legacy: mount the user provided server:/export URL directly
-		_mount -t $FSTYP $(_test_dev_mount_options $*) "$TEST_DEV" "$TEST_DIR"
+		_test_mount_shallow $*
 	fi
 }
 
diff --git a/common/rc b/common/rc
index 77cfcda4..37c2b634 100644
--- a/common/rc
+++ b/common/rc
@@ -750,12 +750,7 @@ _idmapped_mount()
 
 _test_mount()
 {
-    local mount_ret
-
-    if [ "$FSTYP" == "ceph-fuse" ]; then
-        $CEPH_FUSE_BIN_PATH $TEST_FS_MOUNT_OPTS $TEST_DIR 2> /dev/null
-        return $?
-    elif [ "$FSTYP" == "overlay" ]; then
+    if [ "$FSTYP" == "overlay" ]; then
         _overlay_test_mount $*
         return $?
     elif [ "$FSTYP" == "nfs" ]; then
@@ -763,12 +758,50 @@ _test_mount()
         return $?
     fi
 
-    _mount -t $FSTYP$FUSE_SUBTYP $(_test_mount_options $*)
-    mount_ret=$?
-    [ $mount_ret -ne 0 ] && return $mount_ret
-    _idmapped_mount $TEST_DEV $TEST_DIR
-    _prepare_for_eio_shutdown $TEST_DEV
-    return 0
+    _test_mount_shallow $*
+}
+
+# Mount the upper test fs without any base fs management: the
+# overlay/nfs branches assume the base fs is already mounted and
+# prepared, e.g. after _test_mount() followed by
+# _test_unmount_shallow().  Unlike _test_mount(), remount arguments
+# are not handled specially.
+_test_mount_shallow()
+{
+	local mount_ret
+
+	if [ "$FSTYP" == "ceph-fuse" ]; then
+		$CEPH_FUSE_BIN_PATH $TEST_FS_MOUNT_OPTS $TEST_DIR 2> /dev/null
+		return $?
+	elif [ "$FSTYP" == "overlay" ]; then
+		_overlay_mount $BASE_TEST_DIR $TEST_DIR \
+			$(_test_dev_mount_options $*)
+		return $?
+	elif [ "$FSTYP" == "nfs" ]; then
+		_mount -t $FSTYP $(_test_dev_mount_options $*) "$TEST_DEV" "$TEST_DIR"
+		return $?
+	fi
+
+	_mount -t $FSTYP$FUSE_SUBTYP $(_test_mount_options $*)
+	mount_ret=$?
+	[ $mount_ret -ne 0 ] && return $mount_ret
+	_idmapped_mount $TEST_DEV $TEST_DIR
+	_prepare_for_eio_shutdown $TEST_DEV
+	return 0
+}
+
+# Unmount the upper test fs without unmounting the base fs
+# underneath (if any).
+_test_unmount_shallow()
+{
+	case "$FSTYP" in
+	overlay|nfs|btrfs|tmpfs)
+		_unmount "$TEST_DIR"
+		;;
+	*)
+		_unmount "$TEST_DEV"
+		;;
+	esac
 }
 
 _test_unmount()
@@ -778,7 +811,7 @@ _test_unmount()
 	elif [ "$FSTYP" == "nfs" ]; then
 		_nfs_test_unmount
 	else
-		_unmount $TEST_DEV
+		_test_unmount_shallow
 	fi
 }
 
-- 
2.52.1

