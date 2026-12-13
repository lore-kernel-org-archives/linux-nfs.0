Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197434;
	b=C1zJ8Mz1iZtaYUC9fQjqPd5PZzBT+6y3LxLhKb8IA1f2j3PdPhWWArHKbkGbPIXRkD26
	 TvdMUB2ziN5+GxpEQRMkdjdUJjUyhs2d40FF6Kn5W34WdlqM2gHAFPDi+WLB77LzM8JYZ
	 3V2AzzKf80OAeja4MY4xlV2eZO1H6u/FVGC7+tWyPbJOdik7fgx0+v5JganGWcAeznkCJ
	 XJgq1nKvanO7lLaRiOAPrKQONFhIkAM0dYc4t7takWSrgPJ9Ks9cqC/RSqo9lXgbMMbHJ
	 0XXKYRMlseVBzUwoNU7YL5w3z4N/tAcPx5pS2c+c5vPneZk3Y6+PlsckU8jFYDWLJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=it2Kldm9LSC+DaADsuPMhYVLsFmxhixQoCJ66W72KUY=;
	b=ouArHw1whRoaKVsqdgrORKTFFKuFl4K6NgUajx8fas/LNUDTt6Lj0wYBo0uLSqzfE3aG
	 qNQtT826lBLeQa1Ida8N2FpypVO0aaL8gxN/bdccuzb/l8+Kc2qm00ZI7slprRJTQl5KO
	 287pvvouwWjxNWKCir2rbCBQSPp1ZoTQ+PD9IlRCiUld1SXODDFa55FtqQHT9PQFetJYl
	 2NnCGZPbgBO8d+DdFRIxn+ryZFMsGJj85ZhnHIumSstGXnXLrRHjFQdwxD0fN3mBCyPIX
	 bt7gpX/OeM4iOUpezUQt51JlZQfz2w4bOtu1rAqX0GRo+JCwhKXV8iIRnlXle5X6ZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGAVc+mT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E97C606A68C;
	Sun, 13 Dec 2026 21:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGAVc+mT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208841F01563;
	Sun, 13 Dec 2026 21:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197434;
	bh=it2Kldm9LSC+DaADsuPMhYVLsFmxhixQoCJ66W72KUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DGAVc+mTcicrS2FwXsUkGGkRF8Fh2z3Ja0V85vQCVn7zmMDHzy7upfBxtCOMZzjiY
	 wR5zSxrF5Jo/v/wxIC/m7Q1pwzycSjh+LKto9N23gaP1iEHLykL+vKtTei/nSH8qMQ
	 w6DmglftbJoq398TqKeVaH64IBHVZeuqFNcEkGaLdZ03/mJadnkTdn142eVftPuYp4
	 SxmS5Md0IVaNt97uc4bwKtVMAdbHsUxxpo3DnFeSA0ko2e45fdfcxzpwFmTRaCc22B
	 UyLvoB65q3SyHEapk2ltzd9YfgCxQje5aYcThssz5s9ccE18SoG+PPRV5MiwTW70+S
	 xFc/Bmo90A10w==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 2/6] common/rc: use _is_base_fs_managed() in shutdown helpers
Date: Mon, 14 Dec 2026 05:30:13 +0800
Message-ID: <20261213213029.3854311-2-zlang@kernel.org>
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

_require_scratch_shutdown() and the _scratch_shutdown*() helpers
operate on the base fs mount only when fstests manages the base fs.
Gate them on _is_base_fs_managed() instead of FSTYP=overlay checks:
in legacy mode there is no managed base fs, so shutdown falls back to
the upper fs mount and fails naturally, matching the "treat the upper
fs as a local fs in legacy mode" rule.  Drop the legacy
BASE_SCRATCH_DEV guards.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 20 ++++++++++++++++++++
 common/rc     | 41 +++++++++--------------------------------
 2 files changed, 29 insertions(+), 32 deletions(-)

diff --git a/common/config b/common/config
index f28bde9e..d1c57367 100644
--- a/common/config
+++ b/common/config
@@ -753,6 +753,26 @@ _is_base_fs_managed()
 	[ "$(_base_fs_mode)" == "modern" ]
 }
 
+# The managed mode label alone does not guarantee that fstests itself
+# mounts the base fs: with legacy dir sources the override points the
+# base layer at foreign mounts, which fstests must not operate on
+# (e.g. shut down).  These check that the base fs is backed by a real
+# device.
+_is_base_fs_owned()
+{
+	_is_base_fs_managed && { [ -n "$BASE_TEST_DEV" ] || [ -n "$BASE_SCRATCH_DEV" ]; }
+}
+
+_is_base_test_owned()
+{
+	_is_base_fs_managed && [ -n "$BASE_TEST_DEV" ]
+}
+
+_is_base_scratch_owned()
+{
+	_is_base_fs_managed && [ -n "$BASE_SCRATCH_DEV" ]
+}
+
 # The per-fs config override dispatch table, keyed by the base fs
 # mode.
 #
diff --git a/common/rc b/common/rc
index 505068e1..f9f1c191 100644
--- a/common/rc
+++ b/common/rc
@@ -592,16 +592,8 @@ _scratch_cycle_mount()
 
 _scratch_shutdown()
 {
-	if [ $FSTYP = "overlay" ]; then
-		# In lagacy overlay usage, it may specify directory as
-		# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
-		# will be null, so check BASE_SCRATCH_DEV before
-		# running shutdown to avoid shutting down base fs accidently.
-		if [ -z $BASE_SCRATCH_DEV ]; then
-			_fail "_scratch_shutdown: call _require_scratch_shutdown first in test"
-		else
-			$here/src/godown $* $BASE_SCRATCH_MNT
-		fi
+	if _is_base_scratch_owned; then
+		$here/src/godown $* $BASE_SCRATCH_MNT
 	else
 		$here/src/godown $* $SCRATCH_MNT
 	fi
@@ -611,7 +603,7 @@ _scratch_shutdown()
 # Caller should _require_scratch_shutdown before using this.
 _scratch_shutdown_handle()
 {
-	if [ $FSTYP = "overlay" ]; then
+	if _is_base_scratch_owned; then
 		echo $BASE_SCRATCH_MNT
 	else
 		echo $SCRATCH_MNT
@@ -620,16 +612,9 @@ _scratch_shutdown_handle()
 
 _scratch_shutdown_and_syncfs()
 {
-	if [ $FSTYP = "overlay" ]; then
-		# In legacy overlay usage, it may specify directory as
-		# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
-		# will be null, so check BASE_SCRATCH_DEV before
-		# running shutdown to avoid shutting down base fs accidently.
-		if [ -z $BASE_SCRATCH_DEV ]; then
-			_fail "_scratch_shutdown: call _require_scratch_shutdown first in test"
-		fi
-		# This command is complicated a bit because in the case of overlayfs the
-		# syncfs fd needs to be opened before shutdown and it is different from the
+	if _is_base_scratch_owned; then
+		# This command is complicated a bit because the syncfs fd needs
+		# to be opened before shutdown and it is different from the
 		# shutdown fd, so we cannot use the _scratch_shutdown() helper.
 		# Filter out xfs_io output of active fds.
 		$XFS_IO_PROG -x -c "open $(_scratch_shutdown_handle)" -c 'shutdown -f ' \
@@ -4199,17 +4184,9 @@ _require_scratch_shutdown()
 	_scratch_mkfs > /dev/null 2>&1 || _notrun "_scratch_mkfs failed on $SCRATCH_DEV"
 	_scratch_mount
 
-	if [ $FSTYP = "overlay" ]; then
-		if [ -z $BASE_SCRATCH_DEV ]; then
-			# In legacy overlay usage, it may specify directory as
-			# SCRATCH_DEV, in this case BASE_SCRATCH_DEV
-			# will be null, so check BASE_SCRATCH_DEV before
-			# running shutdown to avoid shutting down base fs accidently.
-			_notrun "This test requires a valid \$BASE_SCRATCH_DEV as ovl base fs"
-		else
-			$here/src/godown -f $BASE_SCRATCH_MNT 2>&1 \
-			|| _notrun "Underlying filesystem does not support shutdown"
-		fi
+	if _is_base_scratch_owned; then
+		$here/src/godown -f $BASE_SCRATCH_MNT 2>&1 \
+		|| _notrun "base fs $BASE_FSTYP does not support shutdown"
 	else
 		$here/src/godown -f $SCRATCH_MNT 2>&1 \
 			|| _notrun "$FSTYP does not support shutdown"
-- 
2.56.0

