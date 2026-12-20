Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801195;
	b=giQwXyvMIeww1oBTsA9nVDmVgLCp7Wfu0znkuuFXYLRn7JtgABTF7QcAy5454GG2+S3o
	 D6O1M7GePzrV31D3cWc8yfIjtcOZOK2m32Xv49YVOq7kFhYOJ1pmYX7Ec3K7HB/eddLmw
	 86oAGzuRGyZaGZEu9Ld7PgrxtfON61uDYcGXCMTywY9w5bF4N4XkuC3a2cdXFHc+L2fcs
	 q+9JMkbEdr2SMdpX025t2jV5MvvutDVidpSt9y9ecqJCSgbvzyG++pi1UTK8PiJbvX7h0
	 kZowoBQhS6R2srJ8+olDdTXASPdLsy2pT+3hrdFZuP3cWXx4UhFgG0aLYZYKT1W8sDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=77kRxT09fmGKF+ZQ2xqAxhN6wdjNBt4wXSygCvh4tGk=;
	b=0BNfWsI+26kPodXUC60GPufrK4VHhYfSiY6JBUjWZg5XOM+YbG5f7cGZ5eI3zz200e0M
	 CztgN2kwhNi3IR/yMYVyWBWoXKM3mdiyMc6IgPcifxSWR5sDv3Y9GcQ8U11XEuYHQrX+o
	 Y2ASzioBdpE23vnDxDoPPzrXCnTkCN+4nw5uxWSAtLFcYUt4GJNp3BEYpqqGSPqzn1X8m
	 ODfRioiIsHFkvc994GSXbYYReSje2mrLo9ygf06pd9VgGJ0q6wd8JMsY4Q0E47NLbOXbj
	 PaLm3yzAT/kloMPiAvRzQMPHSQ4k7DTiU3Wbi7jb1Tw8w7Vin1Ue/dtkHdfmzVTTMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwWVGNRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B1A606A333;
	Sun, 20 Dec 2026 21:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwWVGNRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421951F00AE7;
	Sun, 20 Dec 2026 21:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801195;
	bh=77kRxT09fmGKF+ZQ2xqAxhN6wdjNBt4wXSygCvh4tGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cwWVGNRxMi4o6yjevZkNRYp+ReRsfaX4f4/6QBAp46SNZl6xWgkDe3bopM4F+90op
	 T87bmRy/e+xA//AIpwYWrOZM9fZGxL8vOEkhv7v7npGST93c/ZOEuoOe1jigeXT/w3
	 NplXLs3wN2cFqP0FKN0n28ooPNSgqTkgMSCpDGQsr0uGz/ReoJyDGz40m05LsqC9sq
	 TOzpMbqraAYa/uotDftkfylNNCa3QQjGzu8LhLcmw2R94HZdH25FPW9f1G6qLl8saz
	 bCs58hEYkHI0FiY9UyoOCIdpOniawaREATdkeC0yIzk7T+zba98/Pwo7rnd1nqFpwg
	 59QpKYAxbFOmA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 4/4] nfs: verify explicit utimensat under delegated timestamps
Date: Mon, 21 Dec 2026 05:12:58 +0800
Message-ID: <20261220211258.1701920-5-zlang@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220211258.1701920-1-zlang@kernel.org>
References: <20261220211258.1701920-1-zlang@kernel.org>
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

Server-assisted variant of generic/816: confirm on the server that
an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754) delegation has
actually been granted before running the explicit utimensat
scenarios, and _notrun when the server cannot be inspected or
grants no delegation.  A granted delegation turns the
lost-timestamp failure of generic/816 into a deterministic one:
while the delegation is held the client caches explicit times
locally and flushes them at delegation return via TIME_DELEG_*,
where knfsd ignores values that predate the original time and
clamps future values to the current server time.

The grant check and the server inspection live in the new
_require_nfs_server_delegation() (common/nfs) and
_require_server_procfs() (common/multihost) helpers.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/multihost  |  10 +++++
 common/nfs        |  35 +++++++++++++++
 tests/nfs/002     | 107 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nfs/002.out |   2 +
 4 files changed, 154 insertions(+)
 create mode 100755 tests/nfs/002
 create mode 100644 tests/nfs/002.out

diff --git a/common/multihost b/common/multihost
index 3ce72aac..fc3b94cd 100644
--- a/common/multihost
+++ b/common/multihost
@@ -68,3 +68,13 @@ _require_server_side_reachable()
 	_server_root_exec true 2>/dev/null ||
 		_notrun "server $server is not reachable via ssh"
 }
+
+# Require that the server exposes /proc/<entry> (e.g. "fs/nfsd/clients").
+_require_server_procfs()
+{
+	local path="/proc/${1#/}"
+
+	_require_server_side_reachable
+	_server_root_exec "test -e '$path'" 2>/dev/null || \
+		_notrun "server does not expose $path"
+}
diff --git a/common/nfs b/common/nfs
index 3cc10a3f..153a8c3a 100644
--- a/common/nfs
+++ b/common/nfs
@@ -252,3 +252,38 @@ _require_scratch_nfs_version()
 	fi
 	_scratch_unmount
 }
+
+# Require that the NFS server actually grants delegations on the given
+# mountpoint/directory (defaults to $TEST_DIR).  This is a server-assisted
+# check that creates a probe file under $dir and inspects knfsd's
+# /proc/fs/nfsd/clients/*/states on the server for a "type: deleg" state.
+_require_nfs_server_delegation()
+{
+	local dir=${1:-$TEST_DIR}
+	local probe="$dir/deleg-probe-$$"
+	local granted=0
+	local i
+
+	[ -d "$dir" ] || _fail "Usage: _require_nfs_server_delegation [dir]"
+	_require_server_procfs fs/nfsd/clients
+
+	# On a fresh mount (or new clientid), knfsd's CB_NULL callback probe
+	# is asynchronous and the first OPEN often arrives before the callback
+	# channel is marked UP, so no delegation is granted yet.  Retry a few
+	# times with a short sleep to give the probe time to complete; this
+	# also warms up the callback channel for the test that follows.
+	for i in 1 2 3 4 5; do
+		rm -f "$probe"
+		echo "probe" > "$probe"
+		if _server_root_exec \
+		   'grep -q "type: deleg" /proc/fs/nfsd/clients/*/states 2>/dev/null'; then
+			granted=1
+			break
+		fi
+		sleep 0.5
+	done
+	rm -f "$probe"
+
+	[ $granted -eq 1 ] || \
+		_notrun "NFS server did not grant a delegation on $dir"
+}
diff --git a/tests/nfs/002 b/tests/nfs/002
new file mode 100755
index 00000000..b10082a9
--- /dev/null
+++ b/tests/nfs/002
@@ -0,0 +1,107 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Hammerspace, Inc.  All Rights Reserved.
+#
+# FS QA Test No. 002
+#
+# Server-assisted variant of generic/816: confirm on the server that
+# an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754) delegation has
+# actually been granted before running the explicit utimensat
+# scenarios, and _notrun when the server cannot be inspected or
+# grants no delegation.  A granted delegation turns the
+# lost-timestamp failure of generic/816 into a deterministic one:
+# while the delegation is held the client caches explicit times
+# locally and flushes them at delegation return via TIME_DELEG_*,
+# where knfsd ignores values that predate the original time and
+# clamps future values to the current server time.
+#
+. ./common/preamble
+_begin_fstest auto quick bigtime
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	rm -f $delegts_files
+}
+
+_require_test
+_require_negative_timestamps
+# The grant assertion is the point of this test, so require an
+# inspectable knfsd server on an NFSv4.2 mount.
+_require_test_nfs_version 4.2
+_require_nfs_server_delegation
+
+testfile=$TEST_DIR/timestamps-deleg-$seq
+delegts_files=$testfile.*
+
+# Epoch values, timezone-independent.  The future time is computed
+# dynamically so the test never ages into a past value and stops
+# exercising the clamp path.
+past_neg=$(date -d "1960-01-01 01:01:00" +%s)
+past_pos=$(date -d "2020-01-01 01:01:00" +%s)
+future=$(( $(date +%s) + 86400 * 365 ))
+
+# Clean up files from a previous aborted run, so that every file is
+# created fresh below.
+rm -f $delegts_files
+
+# 1. File with dirty data, then an explicit time: this exercises the
+#    writeback vs explicit SETATTR ordering, as flushing the data must
+#    not overwrite the explicit time afterwards.
+echo "some data" > $testfile.f1
+touch -d "@$past_neg" $testfile.f1
+
+# 2. Positive time before the original time.
+touch -d "@$past_pos" $testfile.f2
+
+# 3. Future time.  Write data first so that the open can obtain a
+#    write delegation.
+echo "some data" > $testfile.f3
+touch -d "@$future" $testfile.f3
+
+# 4. Explicit atime only.
+touch -a -d "@$past_neg" $testfile.f4
+
+# 5. UTIME_NOW must still advance the time (through the delegation
+#    return).  Give the file an old time first, then plain touch.
+touch -d "@$past_pos" $testfile.f5
+touch $testfile.f5
+
+# Client-side sanity: the touches took effect locally.
+ts1=$(stat -c %Y $testfile.f1)
+[ "$ts1" -eq "$past_neg" ] || \
+	_fail "failed to set f1 mtime locally ($ts1)"
+
+_test_cycle_mount
+
+# After the cycle mount every explicit time must have reached the
+# server unchanged, the dirty data must be there, and UTIME_NOW must
+# have advanced well past the old time.
+check_time()
+{
+	local file=$1 field=$2 expected=$3
+	local got=$(stat -c $field $file)
+
+	[ "$got" -eq "$expected" ] || \
+		_fail "$file: expected $field=$expected, got $got"
+}
+
+check_time $testfile.f1 %X $past_neg
+check_time $testfile.f1 %Y $past_neg
+[ $(stat -c %s $testfile.f1) -eq 10 ] || \
+	_fail "f1: dirty data lost across cycle mount"
+check_time $testfile.f2 %X $past_pos
+check_time $testfile.f2 %Y $past_pos
+check_time $testfile.f3 %X $future
+check_time $testfile.f3 %Y $future
+[ $(stat -c %s $testfile.f3) -eq 10 ] || \
+	_fail "f3: dirty data lost across cycle mount"
+check_time $testfile.f4 %X $past_neg
+ts5=$(stat -c %Y $testfile.f5)
+[ "$ts5" -gt "$past_pos" ] || \
+	_fail "f5: UTIME_NOW did not advance mtime ($ts5)"
+
+echo "Silence is golden"
+# success, all done
+_exit 0
diff --git a/tests/nfs/002.out b/tests/nfs/002.out
new file mode 100644
index 00000000..61705c7c
--- /dev/null
+++ b/tests/nfs/002.out
@@ -0,0 +1,2 @@
+QA output created by 002
+Silence is golden
-- 
2.56.1

