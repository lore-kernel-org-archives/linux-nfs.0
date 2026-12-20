Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801190;
	b=wdtDXTdrJCbUzzJ+zg5xi1989V+AeVrL/7j8heOlcIP+I1YuGhsHd1b2rzv7y5QqT/kF
	 7NLBiMMc1zkYoeJI4gbsplPbzhfr/jNq4bKsdwWMCTWt5Tn8uOHR1q26KNLayn7Tu5dWi
	 RCTom+h9zxtw0+EP2BSQtOci+/cfliDkU4vlV8HcJpw/bsklXRaBiTijLlJTT2HCNYKPo
	 ZlettKKlsrW0DXBVq6ttBmKyY9g2EUW6TaCjSIbLc3YAd9TzUFbcsaK91Ejq9FuMOh+4C
	 4B8vSqUiBNY0HQ2vw8wSjAdX5dcrzaum05Cr6BbZXIX9oyrz+WqhzRTmpNdoHVVmFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m9+d4q4dBmU2tRdJfw4oznL7ZPMSQby8yAkHUMmiqiU=;
	b=LM8tym6Stw67x7M8hl5XM10GygV/e+zQDvO1T8zYsrs/NP7otmrzIlpGXh18At2erqzy
	 igX/Iz0BcQWSiSr+6Pam0TXDm1Cfg8xmBLuofhFMVwS/+FnMD0Ka48BgOeUvMJNUsjZjQ
	 3bYnNDUqEqb2+h4cePeuKCupzruDST8gxKd5Lm7xa8n566Lr7qKCnchQdd+E+ej2PA1fr
	 zGkiWJvEwBcY1kjw1eTwUgqQ/6IdrwTg+qRneCt9iZpJgnQrb19MFrpYh8QQ3/fnA3eAr
	 VWfvJz2JgmeWo11hwKm7NKLud8pId6K2HkYICoP2sCaZtTzI/ziNijrFTcoCYFg/yXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNWeKVMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93716606A31A;
	Sun, 20 Dec 2026 21:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNWeKVMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B111F000DA;
	Sun, 20 Dec 2026 21:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801190;
	bh=m9+d4q4dBmU2tRdJfw4oznL7ZPMSQby8yAkHUMmiqiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNWeKVMb6RZtlKyNYjuEm6axey4nJOzfv0tsqO8FjWDPEcFUl4+WEsEKvv0QNWLgh
	 Cx/Fp9QYH+fkdudnN9+//zLhRdleFCkyU9H3MBl2+UKqAYSRGtP3tK4PUpn0YXd1jA
	 d8x3n4vOosGSUrxMpKb24j+n4gnlc+079foCRUc6mR/4B7RPdmbfZHHA6wcyVZaLYx
	 D4c2zbdvFb0urrmGieqScQ4Mv7Ocy9X8wEmPbXMaQ6dwSFSbgfKkHVqJzOvL30vunM
	 26S8upINv0hOFnp77B2U9Jr7wu8tX4kq0BrirYZI2oT3AHK2GNR2vumr35uU5ioaI5
	 aYudyE0zpwA/Q==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 1/4] generic: verify explicit utimensat times survive a cycle mount
Date: Mon, 21 Dec 2026 05:12:55 +0800
Message-ID: <20261220211258.1701920-2-zlang@kernel.org>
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

The NFSv4.2 delegated-timestamps path (RFC 9754) used to cache
explicit-time utimensat updates locally while an
OPEN_DELEGATE_WRITE_ATTRS_DELEG delegation was held and flush them at
delegation return via the TIME_DELEG_* attributes, which only carry
I/O-driven time progression: knfsd ignored values that predated the
original time and clamped future values to the current server time,
silently losing the explicit times (generic/258 flapped on this).

Unlike generic/258, which only checks that a negative timestamp does
not wrap, this test covers every class of explicit time - a negative
past time, a positive past time, a future time, an explicit atime
only and a UTIME_NOW advance - and verifies each value exactly after
a cycle mount, plus the ordering of the writeback flush against the
explicit SETATTR.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/generic/999     | 107 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/999.out |   2 +
 2 files changed, 109 insertions(+)
 create mode 100755 tests/generic/999
 create mode 100644 tests/generic/999.out

diff --git a/tests/generic/999 b/tests/generic/999
new file mode 100755
index 00000000..6f83a29f
--- /dev/null
+++ b/tests/generic/999
@@ -0,0 +1,107 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Hammerspace, Inc.  All Rights Reserved.
+#
+# FS QA Test No. 999
+#
+# Explicit utimensat times must survive a cycle mount unchanged.  Unlike
+# generic/258, which only checks that a negative timestamp does not
+# wrap, this test checks every class of explicit time: a negative past
+# time, a positive past time, a future time, an explicit atime only,
+# and a UTIME_NOW advance.
+#
+# The motivating failure is the NFSv4.2 delegated-timestamps path
+# (RFC 9754): while an OPEN_DELEGATE_WRITE_ATTRS_DELEG delegation was
+# held, the client cached explicit-time updates locally and flushed
+# them at delegation return via the TIME_DELEG_* attributes, which only
+# carry I/O-driven time progression.  knfsd ignored values that
+# predated the original time and clamped future values to the current
+# server time, so the explicit times were silently lost.  The
+# dirty-data scenario also pins the ordering of the writeback flush
+# against the explicit SETATTR.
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
+# Import common functions.
+. ./common/filter
+
+_require_test
+_require_negative_timestamps
+
+testfile=$TEST_DIR/timestamps-$seq
+delegts_files=$testfile.*
+
+# Epoch values, timezone-independent.  The future time is computed
+# dynamically so the test never ages into a past value and stops
+# exercising the future-time path.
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
+# 3. Future time.
+touch -d "@$future" $testfile.f3
+
+# 4. Explicit atime only.
+touch -a -d "@$past_neg" $testfile.f4
+
+# 5. UTIME_NOW must still advance the time.  Give the file an old time
+#    first, then plain touch.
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
+# backing filesystem unchanged, the dirty data must be there, and
+# UTIME_NOW must have advanced well past the old time.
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
+check_time $testfile.f4 %X $past_neg
+ts5=$(stat -c %Y $testfile.f5)
+[ "$ts5" -gt "$past_pos" ] || \
+	_fail "f5: UTIME_NOW did not advance mtime ($ts5)"
+
+echo "Silence is golden"
+# success, all done
+_exit 0
diff --git a/tests/generic/999.out b/tests/generic/999.out
new file mode 100644
index 00000000..3b276ca8
--- /dev/null
+++ b/tests/generic/999.out
@@ -0,0 +1,2 @@
+QA output created by 999
+Silence is golden
-- 
2.56.1

