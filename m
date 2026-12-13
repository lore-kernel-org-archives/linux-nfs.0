Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197437;
	b=B3fgGW82c4shWhLYrNEqZZHWqKoVUHqFNaLGrxKY4I3NeYEZTeEWlGHUcd8ES9fknH4+
	 h/R9m1HSSo0x2aI4qHZvzaoHE8dOfBgIOGKVF7A/JL6Cn40C3lLXCj7lPf/CjyR1ZIYQN
	 GKwDBqDrYlYCXmRVRMPeOPBH0Kvxn+HaisyQBMCzLH09/81Pa7pmNL0FXcIke/mAIb0u5
	 krc99R/DL08eOgS/+jgME6p56dLXE0AqnYkokuH7nQASzdMZ0OtsQTGxYZYej1ZQlYNhH
	 zZwh7YM71cjCYP0uUnnN/tIeP6XoBAzssCyFkjYK3PF3MrfvR7sU2T+oO7i9r0PWCCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1RYMEisXlm01sbxKsBe3MeyUgx+ita0lGeQNjgzX9cc=;
	b=tcS9JvZhmovZZt7ggnKSCL00XKCcZ8qkWuIMjZJx3to2m6aKQC50zvyWo5zLVEeWgZtF
	 wequnT1TGmi/MXszrADLeYWSsmhtXzujgVqy2nl5LIEMaL/iq1KxJE+7wfeYG8WGG8N4H
	 RXlgKwwpr3jrTxlPJdXI58MwicK3lPoUV+fZS5u1y4BSGUz3HSjGmi8LxSnkOK+cbjBht
	 T98qPMXSK+rb2QKScujbL2ZGMnBMq5MRAnh1eUD+0kp64QYBnA0tGdyzHSC529rACbhbp
	 JkpxJ2QeftnT65NApDJOPwNBXCSoLJ94/2CNhI4gJxoMQbpZ2BymuyKFBPnpVgkZo2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7E4mNOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C05606A32E;
	Sun, 13 Dec 2026 21:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7E4mNOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBACA1F00936;
	Sun, 13 Dec 2026 21:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197436;
	bh=1RYMEisXlm01sbxKsBe3MeyUgx+ita0lGeQNjgzX9cc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7E4mNOfFMRCclM17j+obLHNI7m/w1PhFwlX4AJe2GPG0VYw7IGT4ZazP5b82jeaH
	 ff+8IAggO5neSrsoIlDZWt3h/PLe+Mj+G5ubppIJFatrG9atO9WhNWih603b/xzFtC
	 o1mFlby+jM68CQ7J0UYeJ0xgULymKTOP0lLr52hsMfgcFhV1VSOHH6rjJ7PbY4uZYq
	 CbzvgbcLQHbVkrFaPPqE3/TUuL5kkJMdUdOlKU2hGwH7XbkuE6gSpzKWfOaRpsEuKo
	 bnHKkBZ1GsRuIhJRQG84YY9zLPMma0vDvcRGR5Ff5PIbSQveHPgMRKHGiYoK2Ui2rf
	 sFgZrgodx1IDA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 3/6] common/rc: pull upper fs checks out of per-fs case statements
Date: Mon, 14 Dec 2026 05:30:14 +0800
Message-ID: <20261213213029.3854311-3-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214053017.3854084-2-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214053017.3854084-2-zlang@kernel.org>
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

_require_scratch_nocheck() and _require_test() validate the upper fs
source dirs, which exist in both base fs modes.  Pull their overlay
branches out before the per-fs case statements and gate them on
_is_upper_fs().

_scratch_cleanup_files() cleans the managed base fs only in modern
mode; in legacy mode there is no base fs to manage, so it falls back
to the usual mount-and-clean scratch path.  For overlay, this only
changes the legacy cleanup path.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/rc | 58 +++++++++++++++++++++++++++----------------------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/common/rc b/common/rc
index f9f1c191..a7af9c5b 100644
--- a/common/rc
+++ b/common/rc
@@ -974,22 +974,20 @@ _mkfs_dev()
 # remove all files in $SCRATCH_MNT, useful when testing on NFS/AFS/CIFS
 _scratch_cleanup_files()
 {
-	case $FSTYP in
-	overlay)
+	if _is_base_fs_managed; then
 		# Avoid rm -rf /* if we messed up
 		[ -n "$BASE_SCRATCH_MNT" ] || return 1
 		_overlay_base_scratch_mount || return 1
 		rm -rf $BASE_SCRATCH_MNT/* || return 1
 		_overlay_mkdirs $BASE_SCRATCH_MNT
 		# leave base fs mouted so tests can setup lower/upper dir files
-		;;
-	*)
-		[ -n "$SCRATCH_MNT" ] || return 1
-		_scratch_mount
-		rm -rf $SCRATCH_MNT/*
-		_scratch_unmount
-		;;
-	esac
+		return
+	fi
+
+	[ -n "$SCRATCH_MNT" ] || return 1
+	_scratch_mount
+	rm -rf $SCRATCH_MNT/*
+	_scratch_unmount
 }
 
 _scratch_mkfs()
@@ -2001,6 +1999,17 @@ _check_mounted_on()
 # finishes the test with the filesystem in a corrupt state
 _require_scratch_nocheck()
 {
+	if _is_upper_fs; then
+		if [ -z "$BASE_SCRATCH_MNT" -o ! -d "$BASE_SCRATCH_MNT" ]; then
+			_notrun "this test requires a valid \$BASE_SCRATCH_MNT as $FSTYP base dir"
+		fi
+		# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
+		# don't check $SCRATCH_MNT dir here because base fs may not be mounted
+		# and we will create the mount point anyway on _overlay_mount
+		if [ "$SCRATCH_MNT" != "$BASE_SCRATCH_MNT/$OVL_MNT" -a ! -d "$SCRATCH_MNT" ]; then
+			_notrun "this test requires a valid \$SCRATCH_MNT"
+		fi
+	else
     case "$FSTYP" in
 	glusterfs)
 		echo $SCRATCH_DEV | grep -E -q ":/?" > /dev/null 2>&1
@@ -2066,17 +2075,6 @@ _require_scratch_nocheck()
 		     _notrun "this test requires a valid \$SCRATCH_MNT"
 		fi
 		;;
-	overlay)
-		if [ -z "$BASE_SCRATCH_MNT" -o ! -d "$BASE_SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$BASE_SCRATCH_MNT as ovl base dir"
-		fi
-		# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
-		# don't check $SCRATCH_MNT dir here because base fs may not be mounted
-		# and we will create the mount point anyway on _overlay_mount
-		if [ "$SCRATCH_MNT" != "$BASE_SCRATCH_MNT/$OVL_MNT" -a ! -d "$SCRATCH_MNT" ]; then
-			_notrun "this test requires a valid \$SCRATCH_MNT"
-		fi
-		;;
 	tmpfs)
 		if [ -z "$SCRATCH_DEV" -o ! -d "$SCRATCH_MNT" ];
 		then
@@ -2107,6 +2105,7 @@ _require_scratch_nocheck()
 		fi
 		 ;;
     esac
+	fi
 
     _check_mounted_on SCRATCH_DEV $SCRATCH_DEV SCRATCH_MNT $SCRATCH_MNT
     local err=$?
@@ -2226,6 +2225,14 @@ _require_test_delalloc()
 #
 _require_test()
 {
+	if _is_upper_fs; then
+		if [ -z "$BASE_TEST_DIR" -o ! -d "$BASE_TEST_DIR" ]; then
+			_notrun "this test requires a valid \$BASE_TEST_DIR as $FSTYP base dir"
+		fi
+		if [ ! -d "$TEST_DIR" ]; then
+			_notrun "this test requires a valid \$TEST_DIR"
+		fi
+	else
     case "$FSTYP" in
 	glusterfs)
 		echo $TEST_DEV | grep -E -q ":/?" > /dev/null 2>&1
@@ -2293,14 +2300,6 @@ _require_test()
 			_notrun "this test requires a valid \$TEST_DIR"
 		fi
 		;;
-	overlay)
-		if [ -z "$BASE_TEST_DIR" -o ! -d "$BASE_TEST_DIR" ]; then
-			_notrun "this test requires a valid \$TEST_DIR as ovl base dir"
-		fi
-		if [ ! -d "$TEST_DIR" ]; then
-			_notrun "this test requires a valid \$TEST_DIR"
-		fi
-		;;
 	tmpfs)
 		if [ -z "$TEST_DEV" -o ! -d "$TEST_DIR" ];
 		then
@@ -2331,6 +2330,7 @@ _require_test()
 		fi
 		 ;;
     esac
+	fi
 
     _check_mounted_on TEST_DEV $TEST_DEV TEST_DIR $TEST_DIR
     local err=$?
-- 
2.56.0

