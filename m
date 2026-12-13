Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197416;
	b=t4SGGMqBTzJFakDMLBv36TSLN/+ToOyaGiJfS3t6ZZzD3iH8Df/1syHFbpuCsvmrZ7mO
	 7ZPDgo/6Bgv+9t+HVMkkWpi/GSJGqKWqoBtyYv0ca3V/0CJMrClORbkY5lX9z0Y0rvLFt
	 QbNvi1qBSi9u7KqTbGerswBtFsPZcoduQtEnlWckNllFZNGFT6GFNUdu2hMieOHeLwRVh
	 tA0NzHKmY0ndsWEJ8n5DOQeyO8Ae61+uZDNjnmZzJx1zxPv5v+wvaa93pcu70P3Y2Hj3p
	 FpYWZkm+gY3Fm1yqEWKa+KRYzgbu+N12k8E9LpysJmStIqT1/J39WTlIysl1NMnlxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VO1ALT59/T4NbAK0AsOf+kgRfYWzGuMC29XmMaJtWvc=;
	b=ZeeBL07FGKDKu1979fZlwXeC3p/BmHH0dQRjnxPGwjYa3xTVYpVF4L2y8YItwlWl+vBl
	 J753e96rNNPqpRM6xwNfUIL+XYQaCH0F+xrLAAdHZhW0qFc9ASGsqdul3taheYKoqKyoL
	 t46AcW3b3KgSxGZdr2VcLvijYfersBB6MFvHTPTtJ8xXclkFoTdyDaWbpMjhxbBuYIp83
	 2oIcOmjt2R77FR32n9qk16EYhk7yYjqtKM2uC3GNoJIoeWOfZI2boa7TKGO1Bdteud5dY
	 6KmccX9WcDAgTOnnd2gCVS+XIJ79R7UIgtKnWOW5wltS9BP/7+M7fetTAjlGU2NIqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI1FdjQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE838606A336;
	Sun, 13 Dec 2026 21:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI1FdjQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C6D1F0156E;
	Sun, 13 Dec 2026 21:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197416;
	bh=VO1ALT59/T4NbAK0AsOf+kgRfYWzGuMC29XmMaJtWvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MI1FdjQdiisE2s9wHYoqS9CD6MLkj5loxNQ+tZJ5pTmGvFldBYyilXQ0PDhUK88YX
	 zFC7YAlRC6f3X9rba5951Q+GAX1x07HiODV0p7tBIz3yKOq0kLGsMxdc6l6jKsYLKk
	 c9PJLK5px5/o5bubJdY9QGcSJl6EzCC9MZ2i/E5htSoz5LZJuY+0LXr6+JAMMkPhJu
	 awm6ZHisgU6Kp+eZG0vPPAfEURKmMIkTSttPZ8hKkcjrwnpJxkXP3QEO99v0xYuBtK
	 d5+YuQT1ejdQWsFs28IvNySQjXo1paoDdfiCebCl7RM86EbldWykqFjY+zBe23MpJm
	 b5rDGUnSIzl4A==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 8/8] common/config,rc: move BASE_FSTYP handling out of overlay helpers
Date: Mon, 14 Dec 2026 05:29:42 +0800
Message-ID: <20261213212955.3854161-8-zlang@kernel.org>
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

Keep FSTYP and BASE_FSTYP management strictly in the generic upper-fs
entry points rather than duplicating it in the overlay specific
helpers:

  - Drop the redundant FSTYP/BASE_FSTYP assignments from
    _overlay_config_override(), as _upper_config_override() already
    derives BASE_FSTYP and applies the requested FSTYP.
  - Move the FSTYP=$BASE_FSTYP restoration from
    _overlay_config_restore() into _upper_config_restore() before
    clearing BASE_*.
  - Fail early in _upper_config_override() if an upper fs is
    configured with a block device TEST_DEV but no BASE_FSTYP could
    be determined.
  - Switch _has_metadata_journaling() in common/rc to use
    _upper_config_{restore,override}().

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 17 ++++++++++-------
 common/rc     | 12 ++++++------
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/common/config b/common/config
index 5d23f3c2..f28bde9e 100644
--- a/common/config
+++ b/common/config
@@ -864,6 +864,13 @@ _upper_config_override()
 		mode=`_base_fs_mode`
 	fi
 
+	# An upper fs on a block device needs a base fs type to manage
+	# the base fs; fail early if neither the config nor the blkid
+	# probing provided one.
+	if _is_upper_fs && [ -b "$TEST_DEV" ] && [ -z "$BASE_FSTYP" ]; then
+		_fatal "FSTYP=$FSTYP with a block device TEST_DEV requires a base fs type - set FSTYP to the base fs type in the config or environment"
+	fi
+
 	case "$mode" in
 	modern|legacy)
 		# Fail early, before any test is run, if the determined
@@ -889,8 +896,9 @@ _upper_config_restore()
 		;;
 	esac
 
-	# The restore above consumed the BASE_* vars.  Clear them so the
-	# next config section does not see stale values.
+	# Restore FSTYP to the base fs type and clear the consumed BASE_*
+	# vars, so the next config section starts from a clean state.
+	[ -z "$BASE_FSTYP" ] || export FSTYP=$BASE_FSTYP
 	unset BASE_FSTYP BASE_TEST_DEV BASE_TEST_DIR BASE_SCRATCH_DEV \
 	      BASE_SCRATCH_MNT BASE_MOUNT_OPTIONS
 }
@@ -917,10 +925,6 @@ _overlay_config_override()
 	[ ! -d "$TEST_DEV" ] || export BASE_TEST_DIR="$TEST_DEV"
 	[ ! -d "$SCRATCH_DEV" ] || export BASE_SCRATCH_MNT="$SCRATCH_DEV"
 
-	# Config file may specify base fs type, but we obay --fs overlay flag
-	[ "$FSTYP" == overlay ] || export BASE_FSTYP="$FSTYP"
-	export FSTYP=overlay
-
 	# 2. SCRATCH/TEST_DEV point to the base fs partitions.  In this case,
 	#    the new BASE_SCRATCH/TEST_DEV/MNT vars are set to the values
 	#    of the configured base fs and SCRATCH/TEST_DEV vars are set to the
@@ -959,7 +963,6 @@ _overlay_config_override()
 
 _overlay_config_restore()
 {
-	[ -z "$BASE_FSTYP" ] || export FSTYP=$BASE_FSTYP
 	[ -z "$BASE_TEST_DEV" ] || export TEST_DEV=$BASE_TEST_DEV
 	[ -z "$BASE_TEST_DIR" ] || export TEST_DIR=$BASE_TEST_DIR
 	[ -z "$BASE_SCRATCH_DEV" ] || export SCRATCH_DEV=$BASE_SCRATCH_DEV
diff --git a/common/rc b/common/rc
index 8f812abc..3edeece1 100644
--- a/common/rc
+++ b/common/rc
@@ -4404,16 +4404,16 @@ _has_metadata_journaling()
 		fi
 		;;
 	overlay)
-		# metadata journaling check is based on base filesystem configurations
-		# and  because --fs overlay option saves those configurations to BASE_*,
-		# adding restore/override the configurations before/after the check.
-		if [ ! -z $BASE_FSTYP -a $BASE_FSTYP != "overlay" ]; then
+		# The metadata journaling check is based on the base fs
+		# configuration: restore it for the check and override it
+		# back afterwards.
+		if [ -n "$BASE_FSTYP" ] && [ "$BASE_FSTYP" != "overlay" ]; then
 			local ret
 
-			_overlay_config_restore
+			_upper_config_restore
 			_has_metadata_journaling
 			ret=$?
-			_overlay_config_override
+			_upper_config_override
 			return $ret
 		else
 			echo "No metadata journaling support for legacy overlay setup"
-- 
2.56.0

