Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197460;
	b=zX2q6XHwCOZmHmxqtsQifkeYmS8RLUq/MP6WeYIT9G51zRRtceTyRhqmeK3GA72fkcG2
	 8KbxQd4HIYMgKKjNGleP1wE0kYjApLnVLiTsSpTlAaYwc/S5q7LY/g2ulDw9vUv281nB1
	 KpgUg/6lxxGdu56IwmxQ4VNjQyXs0UoEIHJ69RlgEQqmEJ6qOf7Q/vSliTHrhCqXkufDF
	 Q6pypHMNbZ+d9FwXMExzzrN8SvxSUQnC7QGR9WN84+CP5v6wTgORSB2Iy27RZUljWixPJ
	 CfsWg14loz4b3uts3EePUWqeezFIT+/G+56lYoYLit6vwp/zdmpF+NHVSG59clICcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nOREQiKqc54gl5aOe1w8AV6ZQ9GtSUxVdEKdTw+oktA=;
	b=sG/fCUNQ7BykfnD9ZG0aIvrxMW+ale25/Uj9elrSAfXJ31+ZNYd3GTl16U3bdMGJoAnf
	 kCYkRUdcr6bYJkthuvoiWzkqFqA5lLEMtisjIrQicrvI8stiI3b3styvAtdsUhA4kayod
	 QYupBfhHGGtUAMo1sUYluFKE9jtauRHr7YBWpE5Sv1g0fkRAg7YKsrFS7FfDDVHXBdA6T
	 1ZuE7rsdDIBivg9oxRrQdWBGsHb9GRA3lr4FhuJB6AkXbn2s4P2Etgh+ldmv/7HCXZNyG
	 NvXLUJXChh9EtnWDemuk4kF1jWjFSdActo87WNieHDR9zA8GR1RTQzS5zjAhCkwCg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbfJlaeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB38606A31D;
	Sun, 13 Dec 2026 21:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbfJlaeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462931F00936;
	Sun, 13 Dec 2026 21:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197460;
	bh=nOREQiKqc54gl5aOe1w8AV6ZQ9GtSUxVdEKdTw+oktA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TbfJlaeByqhwqnoBSSBdm/dITR4/WC1hJ2+c650oxHPXl2/2Nvhk2hV0bbwwrwa9J
	 nyWnFUIzYWusuNCrSpoJl9uZLu/AXvKxMeBZA2CUyeYs/zJH36N8gvluAaPSh18Le7
	 FjvpwxdmoLbWefI8Cnm3k41qLaFKRK9kBNiFzWLOaEOOSZ61WtRa+oeqHBYEW1Ggwo
	 qkzq5SsZI8Zjd/q8dzmzN7dHnsmmiQQzY8sTV5kbir06o6tqbMNk3jOolsqurUJh6A
	 B0HS/0T2gBDU9PjZceCaqC/KsqHJPfpG2ytGYnLMd/C6BF4aX3EJTbtnyj7BXSYmGY
	 NwHKlSxWsgXag==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 1/4] common: add upper fs mount point helpers
Date: Mon, 14 Dec 2026 05:30:41 +0800
Message-ID: <20261213213057.3854434-1-zlang@kernel.org>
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

The upper fs mount point directories live inside the base fs mounts.
Add helpers to derive them from the current upper fs so that callers
do not need to know each upper fs's mount dir name:

  - _upper_mnt_name(): the upper fs mount dir name (e.g. ovl-mnt)
  - _upper_test_dir(): the upper fs mount point for the test base fs
  - _upper_scratch_mnt(): the upper fs mount point for the scratch
    base fs

Use these helpers in _overlay_config_override() and
_require_scratch_nocheck(). No behavior change.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 26 ++++++++++++++++++++++++--
 common/rc     |  4 ++--
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/common/config b/common/config
index d1c57367..87d41b1f 100644
--- a/common/config
+++ b/common/config
@@ -773,6 +773,28 @@ _is_base_scratch_owned()
 	_is_base_fs_managed && [ -n "$BASE_SCRATCH_DEV" ]
 }
 
+# The upper fs mount point dirs live inside the base fs mounts.
+# Derive them from the current upper fs, so that consumers do not
+# need to know each upper fs's mount dir name.
+_upper_mnt_name()
+{
+	case "$FSTYP" in
+	overlay)
+		echo $OVL_MNT
+		;;
+	esac
+}
+
+_upper_test_dir()
+{
+	echo "$BASE_TEST_DIR/$(_upper_mnt_name)"
+}
+
+_upper_scratch_mnt()
+{
+	echo "$BASE_SCRATCH_MNT/$(_upper_mnt_name)"
+}
+
 # The per-fs config override dispatch table, keyed by the base fs
 # mode.
 #
@@ -962,7 +984,7 @@ _overlay_config_override()
 
 	# Set TEST vars to overlay base and mount dirs inside base fs
 	export TEST_DEV="$BASE_TEST_DIR"
-	export TEST_DIR="$BASE_TEST_DIR/$OVL_MNT"
+	export TEST_DIR="$(_upper_test_dir)"
 	export MOUNT_OPTIONS="$OVERLAY_MOUNT_OPTIONS"
 
 	[ -b "$SCRATCH_DEV" ] || [ -c "$SCRATCH_DEV" ] || [ "$BASE_FSTYP" == tmpfs ] || return 0
@@ -973,7 +995,7 @@ _overlay_config_override()
 
 	# Set SCRATCH vars to overlay base and mount dirs inside base fs
 	export SCRATCH_DEV="$BASE_SCRATCH_MNT"
-	export SCRATCH_MNT="$BASE_SCRATCH_MNT/$OVL_MNT"
+	export SCRATCH_MNT="$(_upper_scratch_mnt)"
 
 	# Set fsck options, use default if user not set directly.
 	export FSCK_OPTIONS="$OVERLAY_FSCK_OPTIONS"
diff --git a/common/rc b/common/rc
index 4725fedd..5a55e8b1 100644
--- a/common/rc
+++ b/common/rc
@@ -2005,8 +2005,8 @@ _require_scratch_nocheck()
 		fi
 		# if $SCRATCH_MNT is derived from $BASE_SCRATCH_MNT then
 		# don't check $SCRATCH_MNT dir here because base fs may not be mounted
-		# and we will create the mount point anyway on _overlay_mount
-		if [ "$SCRATCH_MNT" != "$BASE_SCRATCH_MNT/$OVL_MNT" -a ! -d "$SCRATCH_MNT" ]; then
+		# and we will create the mount point anyway on mount
+		if [ "$SCRATCH_MNT" != "$(_upper_scratch_mnt)" -a ! -d "$SCRATCH_MNT" ]; then
 			_notrun "this test requires a valid \$SCRATCH_MNT"
 		fi
 	else
-- 
2.56.0

