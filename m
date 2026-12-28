Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477037;
	b=XicRHMH6/xzMJS6lqYEY3iDbpd2Q9ySSWbxv4tajaPt1k1jpy1g5MPHzm6lSFS2LDElb
	 1aNOuSHEeGlipdLcKg9CbfBdEEn3bkw/VUC2og9t+10TWqWwnhCxh/xm1qVm2+XrhL/c5
	 gAOi+/LeAXfYQi1rhpie5Jue7hD44zcT5/ippim5Ql+LCrOCYFGyQ788H1tgwTyRgiGX9
	 Zhj4H4gvMOYBoZgxYGh7BU2Z71XkM6ZL5IK9fcCXZb766Sng/s+LT8CKuTb3SEqv7oVZq
	 Ll2ORwBjV1c0QknKVh/8qboNvnfAjhgh1h2QOAob1EYVKUiNwEClina0BUKHjeNbh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kP0eqfemk56k4jA/fv7OWoNVpJOXlhd+pMTBioKP8NI=;
	b=DsC3yORQqscfYp3HzycK9mLWPauMo0ntEsJ8ec5UXDhRKsNqL2EV1I7GhfCR/85U347A
	 bzXYZO0C/2kBrpWTEpR6Mutp9V1H2ARf7IlWbTb7/+8+/1ej4QysDneGihrvWlSwsRjzt
	 9/VliSOgkzCJkhWB2NhhwPgHFqKMF3nIcTXVBWFQHY/MKaM/hRvySik8GELlly8bC1iaf
	 CasEULj7EPtcmcpROhyHm0oxhJXC+5rqJLNo5w+Q8zb0u3CUbDtFiPXA8GPH9s1mnov71
	 X5oMK4gy08FsmV90lVSNRD0LtktckdfdpyU38INetrx99U17Iop+kWR5wSEGRRAQP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHRkvrlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB096606A31F;
	Mon, 28 Dec 2026 16:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHRkvrlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BD181F000DA;
	Mon, 28 Dec 2026 16:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477037;
	bh=kP0eqfemk56k4jA/fv7OWoNVpJOXlhd+pMTBioKP8NI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nHRkvrlXwy8jtuKF4SgoVZtK+WcqmECXX4Or4bIIjmG4WyT1Kuk4s40/397wvAn/6
	 WsW7PkVdedMoYMAPxGSPwigU5YBfqgaA0A2/DLsn4A06OEdsR1cI3+9WTSAwHgiXYy
	 ElCz0Vd+pveU35uxOQWoFtDnpzwcJqCpN/3rR46OWUrXAMs/bAZpjDqwtBgnVEIOS9
	 dfjz6jO5GcNQWgDwxUUbb+ZWvEk2CaFohVC/LzburaCcd3wg/p5caII4Tm0UlJbZ/v
	 XgKGgT070mSTgJcbndfsK9VgO1bFLx1XzqpsRwjUeTA8YqCzHxzp7tRs90TpzTVeIO
	 SfVeGCNtFyAxQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [RFC PATCH 3/3] nfs: mounting with max_session_slots=1 must not hang
Date: Tue, 29 Dec 2026 00:57:10 +0800
Message-ID: <20261228165710.2851876-4-zlang@kernel.org>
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

A server may reject a CREATE_SESSION requesting a single forechannel
slot, e.g. with NFS4ERR_TOOSMALL; a buggy client parks mount.nfs in
D state in nfs_wait_client_init_complete() in that case, while a
fixed client fails the mount immediately with EIO.  A server may
also grant more slots than requested: RFC 8881 Section 18.36.3
permits the server to change the forechannel ca_maxrequests value in
either direction, e.g. raising a one-slot request to a two-slot
minimum, and the mount must then succeed and unmount cleanly.

The test unmounts only the upper test mount (via the new
_test_unmount_shallow) and then sets max_session_slots=1, so the
mount below issues a fresh CREATE_SESSION on a regular test setup.
It mounts with a kill timeout, since the client waits killably and
SIGKILL makes the mount fail instead of leaving a stuck kernel
client:

 - the mount succeeds: the server accepted the one-slot request or
   granted more slots; unmount cleanly (pass)
 - the mount times out: the client hangs, which is the bug this
   test catches (fail)
 - the mount fails within the timeout: the required clean failure
   (pass)

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/nfs/003     | 81 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/nfs/003.out |  2 ++
 2 files changed, 83 insertions(+)
 create mode 100755 tests/nfs/003
 create mode 100644 tests/nfs/003.out

diff --git a/tests/nfs/003 b/tests/nfs/003
new file mode 100755
index 00000000..4109970a
--- /dev/null
+++ b/tests/nfs/003
@@ -0,0 +1,81 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Zorro Lang. All Rights Reserved.
+#
+# FS QA Test No. 003
+#
+# Mounting an NFSv4.1+ test device with max_session_slots=1 must
+# never hang.  A server may reject the CREATE_SESSION, e.g. with
+# NFS4ERR_TOOSMALL, and the client must fail the mount quickly
+# instead of hanging forever in nfs_wait_client_init_complete().
+# A server may also grant more slots than requested: RFC 8881
+# Section 18.36.3 permits the server to change the forechannel
+# ca_maxrequests value in either direction, e.g. raising a one-slot
+# request to a two-slot minimum, and the mount must then succeed
+# and unmount cleanly.  Only a hung mount or failed unmount fails
+# the test.
+#
+. ./common/preamble
+_begin_fstest auto quick mount
+
+# Override the default cleanup function.
+_cleanup()
+{
+	cd /
+	# Restore the module parameter first, so the test device is
+	# remounted below with the original session size.
+	if [ -n "$orig_slots" ]; then
+		echo $orig_slots > $SLOTS_PARAM 2>/dev/null
+	fi
+	# Return a mounted test device to the framework, with a normal
+	# (non single-slot) session.  Only unmount if still mounted, so
+	# _unmount() does not record a spurious failure in $seqres.full.
+	if [ "$test_unmounted" = "1" ]; then
+		_nfs_is_mounted "$TEST_DIR" && _test_unmount_shallow
+		_test_mount_shallow
+	fi
+	rm -r -f $tmp.*
+}
+
+_fixed_by_fs_commit nfs xxxxxxxxxxxx \
+	"NFSv4: fail cleanly when the server rejects a too-small session"
+_require_test
+# The forechannel slot minimum is an NFSv4.1+ session property.
+_require_test_nfs_version 4.1+
+_require_command "$TIMEOUT_PROG" timeout
+
+SLOTS_PARAM=/sys/module/nfs/parameters/max_session_slots
+[ -w "$SLOTS_PARAM" ] || _notrun "$SLOTS_PARAM is not writable"
+
+orig_slots=$(cat $SLOTS_PARAM)
+[ "$orig_slots" -gt 1 ] || _notrun "max_session_slots is already $orig_slots"
+
+# Unmount only the upper test mount: keep the base fs (and, for nfs,
+# the export) alive, and drop the nfs_client so the mount below
+# issues a fresh CREATE_SESSION.
+_test_unmount_shallow || _fail "failed to unmount TEST_DIR"
+test_unmounted=1
+
+echo 1 > $SLOTS_PARAM
+
+# Kill on timeout: the client waits killably, so SIGKILL wakes it
+# and the mount fails instead of leaving a stuck kernel client.
+mount_opts=$(_test_dev_mount_options)
+$TIMEOUT_PROG -s KILL 30 $MOUNT_PROG -t $FSTYP \
+	$mount_opts "$TEST_DEV" "$TEST_DIR" >>$seqres.full 2>&1
+rc=$?
+
+if [ $rc -eq 0 ]; then
+	# The server accepted the one-slot request or granted more
+	# slots than requested (RFC 8881 Section 18.36.3 permits the
+	# server to change the forechannel value in either direction).
+	_test_unmount_shallow || \
+		_fail "umount after a max_session_slots=1 mount failed"
+elif [ $rc -eq 124 -o $rc -eq 137 ]; then
+	_fail "mount with max_session_slots=1 hung instead of failing cleanly"
+fi
+
+# The mount either succeeded and unmounted cleanly or failed within
+# the timeout: both are clean outcomes, as required.
+echo "Silence is golden"
+_exit 0
diff --git a/tests/nfs/003.out b/tests/nfs/003.out
new file mode 100644
index 00000000..6895fc80
--- /dev/null
+++ b/tests/nfs/003.out
@@ -0,0 +1,2 @@
+QA output created by 003
+Silence is golden
-- 
2.52.1

