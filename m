Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197439;
	b=AOt3ubj5NFegtsoJ6cFTC0v0jBRoQgzu2weJVL1oKiYAL8uXlRf2srCLROnJGsQvbY8h
	 pppAFhY1fJ9AVdgcbr3pPw95jo5IPN4+VYspgcWcUV5bUdLvUc7AfRotHuDCrfwN6A0Qj
	 QXA2K7noNF+OLmoRoUM1TisjYXDb6t7yMCuYcMGpKwLIxZ4KPZxbp3y3R+L5Tc7rrJ07c
	 ptsPWnfIAYf/23GttMxgUazAumLO6hNZylcmlhrJQ+8x/ogHceY0cOaJezsTtxdPqrTYD
	 SVpLa6JrbRulz0NEXE/SobISz3UnZ1CstyiZugyVkoBSNLtF1qpYaB0atTQTzLZho1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WgaSyuUDr7qCquUxKvSS1ylhC19hMUMA76hVZj66mxk=;
	b=v9/t3Clz7hR61gAqHWzYGGsudjaM9llZ+aVgeh1cPRnQCXDCZVXpbjhMfbxptzT/7SrZ
	 iND+2j3/AcXWtcgEdvxXK3Vi7Q95+/w7wx01gUCo9zAu8Q72rrl6asjnXSPdzOBmc7Nw/
	 f//l30cj/fwEzJZ+2c9EhS3Uj9TT4l3xELOo0GvawE5ofnKEG5FBqX7sIMTZa8+eLSwlo
	 GRHoeZchP16+ZwA5MLhh7yRb5UP+OEpT/d2LOWZI6AoQ2bl7xGcyj2iHQCAIaggPurePO
	 hprZIRpLCTrFSfRFKLKmWp4LE5IKGm0DqccxHFMIasKtMOf5StyMo0prIu+P5tM39oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEL9sbOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97326606A33A;
	Sun, 13 Dec 2026 21:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEL9sbOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701E81F01562;
	Sun, 13 Dec 2026 21:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197439;
	bh=WgaSyuUDr7qCquUxKvSS1ylhC19hMUMA76hVZj66mxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEL9sbOx5qA5V77rM178fwi2Hj523fLaFZ65KLQ5P78u013ZIx54Dtiv6oEmiUjU7
	 SFWLXQoT03Vwxcmzo9lbtGaT22+GS6UOZIRYnZ70UajS89/FqFIs8zcurF3ilniTr0
	 PhnMJxOo17NOfkVrKqvxS9d9Azh+w3l5aFalpMQWWAWaMluEepQyR4paDOG3H9ORJT
	 EdigIyyj2+qz2xvwkEr9Fnm97FQRfuNAwrEJ0mwyp4EuopB7In3d8e7fhW6rOC+1rN
	 lJM8Z83F0UyHcWqLIgp4N2teTwAAupO/GGU8LzVwn8eTiZHoCj2NMvIVIuWJHP2WQs
	 dEuC1rSAbnJcw==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 4/6] common/rc: delegate base fs capability queries via ownership helpers
Date: Mon, 14 Dec 2026 05:30:15 +0800
Message-ID: <20261213213029.3854311-4-zlang@kernel.org>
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

_filesystem_timestamp_range, _fstyp_has_non_default_seek_data_hole,
and _has_metadata_journaling consult the base fs for upper fs
configurations.  Gate this delegation on _is_base_test_owned (plus
_is_upper_fs on the fs type argument for the two functions that
recurse on it).  In legacy mode, the upper fs is treated as a local
fs and handled by the per-fs case statement, which now reports no
metadata journaling for overlay just like other journal-less
filesystems.

Similarly, gate the base fs repair path in _repair_scratch_fs() on
_is_base_scratch_owned().

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/rc | 57 +++++++++++++++++++++----------------------------------
 1 file changed, 22 insertions(+), 35 deletions(-)

diff --git a/common/rc b/common/rc
index a7af9c5b..4725fedd 100644
--- a/common/rc
+++ b/common/rc
@@ -1566,7 +1566,7 @@ _repair_scratch_fs()
 	local dev=$SCRATCH_DEV
 	local fstyp=$FSTYP
 	local fsopts=
-	if [ $FSTYP = "overlay" -a -n "$BASE_SCRATCH_DEV" ]; then
+	if _is_base_scratch_owned; then
 		_repair_overlay_scratch_fs
 		# Fall through to repair base fs
 		dev=$BASE_SCRATCH_DEV
@@ -2795,6 +2795,11 @@ _filesystem_timestamp_range()
 	s64max=$(((1<<63)-1))
 	s64min=$((1<<63))
 
+	if _is_upper_fs "$fstyp" && _is_base_test_owned; then
+		_filesystem_timestamp_range $BASE_TEST_DEV $BASE_FSTYP
+		return
+	fi
+
 	case $fstyp in
 	ext2)
 		echo "$s32min $s32max"
@@ -2816,13 +2821,6 @@ _filesystem_timestamp_range()
 	btrfs)
 		echo "$s64min $s64max"
 		;;
-	overlay)
-		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
-			_filesystem_timestamp_range $BASE_TEST_DEV $BASE_FSTYP
-		else
-			echo "-1 -1"
-		fi
-		;;
 	ocfs2)
 		echo "$s64min $s64max"
 		;;
@@ -3417,6 +3415,11 @@ _fstyp_has_non_default_seek_data_hole()
 		local fstyp=$1
 	fi
 
+	if _is_upper_fs "$fstyp" && _is_base_test_owned; then
+		_fstyp_has_non_default_seek_data_hole $BASE_FSTYP
+		return
+	fi
+
 	case "$fstyp" in
 	btrfs|ext4|xfs|cifs|f2fs|gfs2|ocfs2|tmpfs)
 		return 0
@@ -3428,15 +3431,6 @@ _fstyp_has_non_default_seek_data_hole()
 		[ "$nfsvers" = "4.2" ]
 		return $?
 		;;
-	overlay)
-		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
-			_fstyp_has_non_default_seek_data_hole $BASE_FSTYP
-			return $?
-		else
-			# Assume that base fs has default behavior
-			return 1
-		fi
-		;;
 	*)
 		# by default fstyp has default SEEK_HOLE behavior;
 		# if your fs has non-default behavior, add it to whitelist above!
@@ -4364,8 +4358,18 @@ _has_metadata_journaling()
 		local dev=$1
 	fi
 
+	if _is_base_test_owned; then
+		local ret
+
+		_upper_config_restore
+		_has_metadata_journaling
+		ret=$?
+		_upper_config_override
+		return $ret
+	fi
+
 	case "$FSTYP" in
-	ext2|vfat|msdos|udf|exfat|tmpfs|hfs|hfsplus)
+	ext2|vfat|msdos|udf|exfat|tmpfs|hfs|hfsplus|overlay)
 		echo "$FSTYP does not support metadata journaling"
 		return 1
 		;;
@@ -4382,23 +4386,6 @@ _has_metadata_journaling()
 			return 1
 		fi
 		;;
-	overlay)
-		# The metadata journaling check is based on the base fs
-		# configuration: restore it for the check and override it
-		# back afterwards.
-		if [ -n "$BASE_FSTYP" ] && [ "$BASE_FSTYP" != "overlay" ]; then
-			local ret
-
-			_upper_config_restore
-			_has_metadata_journaling
-			ret=$?
-			_upper_config_override
-			return $ret
-		else
-			echo "No metadata journaling support for legacy overlay setup"
-			return 1
-		fi
-		;;
 	*)
 		# by default we pass; if you need to, add your fs above!
 		;;
-- 
2.56.0

