Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197403;
	b=vWwcw1fGxnHJ84czphFkSuZ+1vcUmaImdDnjKTX1C7ROhdxlqNwRvcgSJBXrzSTA+DEN
	 vVdwyP4G4s/xjxwFcBrPAKZP00MrfqXqpO/HFQM3lt2lM9drfesExWphgT/exGcHQY+9A
	 MG0ynLrBGOF81oZfxrCCnBxCEsHApEpMil5IY1jhEMpYfbnI3JqfHx1xTSKfCmuvhnxKb
	 5DgEhwlKgB4RX+ZFGUH2u5NqG0lbpehOhsc+m9Z03aSfPyRC2KZ5teLoLk2N8bVaq+kTN
	 VlVU+7QjMZkmURauYxfkCkSXDadPeexZwg7nYkut5LTQW4OM2+RoDg+RHNYqeXoJLZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/sL6naze+sYFeeYapG+kWPe+Y8KVj63DjT7NwU65QtA=;
	b=k4E33oFykrroprS49B+UUFnowNWBDDwnER8VaHFri/jbYJFXsE4I1Jy4qzp+bpjEwWZl
	 7U0ofXCZacWjDSG+zIDFjUORW8zFDlOCSEVy9nqpQkf9Tcv93ak5Tx4+rtqDD/k21vGGm
	 WGCQLuRYdj/YPVwTNrJXII58FqJIgMpwWZYWyjr85pi5b7AXxVVsXYTN9sQNC2YPcT8J8
	 Muibhsnoip8jagIp07ONGpf3seH92Wt0ZjYgBonZ76jnBvoHUxvrqmdJV0Z1PJX6aZxnD
	 budfJdxftsftWWF5LajTAQPOPIIp6KB63rwpRyw0Eb3XpUYKnYIahRPyaMg5XnzDiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ5B2A4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2681A606A6B2;
	Sun, 13 Dec 2026 21:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ5B2A4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB231F0180F;
	Sun, 13 Dec 2026 21:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197402;
	bh=/sL6naze+sYFeeYapG+kWPe+Y8KVj63DjT7NwU65QtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oJ5B2A4U8hiSGABNvqD3O6ponlaajMuL2/jNbO6xqQr6K2a5AqvE04bPr1rVXxAKm
	 XOePB77QsghdplWXyOB37ab5Qya9RgkBhlcm2FosscmZi5GhuHfcwNsNUYeqedyptO
	 IOK8Wy8yBTP0UG4Ev+1fUSMHl+5WdM21jSMbJAtij8+8peu9ppEhis2LH3oswA6TND
	 Wqb+g9iXAe1J6uKghVvPpNIuLOksavEPllj4MxOgunFUfu9QmvzDoqG6/Av1LQroF/
	 IycyiYKnxwoprC5bQGsJ75Qn/5TCg0CyLOjFcd0pZqj3o0OgBSC9f2zgrX1TtqUY5w
	 lwhy1CUPtfNbA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 3/8] common/config: remove transitional OVL_BASE_* aliases totally
Date: Mon, 14 Dec 2026 05:29:37 +0800
Message-ID: <20261213212955.3854161-3-zlang@kernel.org>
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

All tests now use the generic BASE_* variable names, so drop the
transitional aliases that kept the old OVL_BASE_* names working.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 27 ++-------------------------
 1 file changed, 2 insertions(+), 25 deletions(-)

diff --git a/common/config b/common/config
index 666ec379..34d35b79 100644
--- a/common/config
+++ b/common/config
@@ -722,11 +722,7 @@ _overlay_config_override()
 	#    the new BASE_SCRATCH/TEST_DEV/MNT vars are set to the values
 	#    of the configured base fs and SCRATCH/TEST_DEV vars are set to the
 	#    overlayfs base and mount dirs inside base fs mount.
-	if [ ! -b "$TEST_DEV" ] && [ ! -c "$TEST_DEV" ] && \
-	   [ "$BASE_FSTYP" != tmpfs ]; then
-		_export_ovl_base_aliases
-		return 0
-	fi
+	[ -b "$TEST_DEV" ] || [ -c "$TEST_DEV" ] || [ "$BASE_FSTYP" == tmpfs ] || return 0
 
 	# Store original base fs vars
 	export BASE_TEST_DEV="$TEST_DEV"
@@ -742,11 +738,7 @@ _overlay_config_override()
 	export TEST_DIR="$BASE_TEST_DIR/$OVL_MNT"
 	export MOUNT_OPTIONS="$OVERLAY_MOUNT_OPTIONS"
 
-	if [ ! -b "$SCRATCH_DEV" ] && [ ! -c "$SCRATCH_DEV" ] && \
-	   [ "$BASE_FSTYP" != tmpfs ]; then
-		_export_ovl_base_aliases
-		return 0
-	fi
+	[ -b "$SCRATCH_DEV" ] || [ -c "$SCRATCH_DEV" ] || [ "$BASE_FSTYP" == tmpfs ] || return 0
 
 	# Store original base fs vars
 	export BASE_SCRATCH_DEV="$SCRATCH_DEV"
@@ -760,21 +752,6 @@ _overlay_config_override()
 	export FSCK_OPTIONS="$OVERLAY_FSCK_OPTIONS"
 	[ -z "$FSCK_OPTIONS" ] && _fsck_opts
 	export IDMAPPED_MOUNTS="$IDMAPPED_MOUNTS"
-
-	_export_ovl_base_aliases
-}
-
-# FIXME: transitional aliases to keep tests that still use the old
-# OVL_BASE_* variable names working.  Remove once all tests are
-# updated to use the generic BASE_* names.
-_export_ovl_base_aliases()
-{
-	export OVL_BASE_FSTYP="$BASE_FSTYP"
-	export OVL_BASE_TEST_DEV="$BASE_TEST_DEV"
-	export OVL_BASE_TEST_DIR="$BASE_TEST_DIR"
-	export OVL_BASE_SCRATCH_DEV="$BASE_SCRATCH_DEV"
-	export OVL_BASE_SCRATCH_MNT="$BASE_SCRATCH_MNT"
-	export OVL_BASE_MOUNT_OPTIONS="$BASE_MOUNT_OPTIONS"
 }
 
 _overlay_config_restore()
-- 
2.56.0

