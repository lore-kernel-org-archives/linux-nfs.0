Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199711;
	b=U1j4/Wt/6xGHPYPxxRQA+lZtYHvJ0W87n0vCY3NrKIO7TFTS8i9S5yIh0pA2Kmjskb4e
	 S1YzRAtXoYbuLeKDzNIaWfVtDKG7OQzFLWtd715JsaozK17sV5u8+2T9azPRwHhrKJgRG
	 IWOO8jRswZ1nbTFZ08F8FsJ5MTmcgx9kN+XoBAIaDSt2GeHOXC1V6lWcx0i4cCErfeePE
	 emkqvQgQ7Kv10/xuZ8m7X6WWBUrLSnfyQd8Pgxeg1Z1dMeCrwIQ/RGgvFy5nTFB5/KMlS
	 rb9NntNdM/PEmG44WbDPrxxzPQSicdTz1Z8dd2lrDaVMRqFTVpWzOw4V0GdX9RI1dlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z2UJDTSfxshQoPUcMsMSlHKkEnZjZB21EC0CH1m+A64=;
	b=iqjrV+K5+8sWCbTR4nLT2vIa3wjDs8VzV/DGZnYOZVqhZrYCm/m6QrSP/u95ZBFVmMlM
	 k9Woakt+L6g4gq3Bx6GxZ9v7eAKAOZs76VKNz+pTFEWvHgZtO360Ymkq+DfYXGIH7YUI+
	 xZIZz9lruJudPrc5GyBEmFEwklcIKmX3TRD4pkyxLJEJAQqxUATL5ds1HvrOm5bIgnRmi
	 7D6QDS8HSs73BtO1Eh5WVhN05zkuzFX9kEh46InDAAD6HTAKim0pjAUMm9iHxg26UCveY
	 gwG1+oysK4fYyLIYTIOZi1HnZNJRhfRlfFsRptOvrR4kwQoKWK4kuBpvM4/mLTARspg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mv88g33n;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDDD606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mv88g33n
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1144534c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199709; x=1797804509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2UJDTSfxshQoPUcMsMSlHKkEnZjZB21EC0CH1m+A64=;
        b=mv88g33nDIZVIV2ILd5Vk9fvRr6VKlYgb6ccC3DLhE5/mToDlYo5ue091rFNlUa84A
         a9Qf3SaewMkZyB9b/QjFUc1V0TVSOk+2RrWGFUHmuBb0K+u8ttmFrM3DeKZJgYu0Lk9O
         hz8ivHErnzie1gJA+0M+hRBPrBxiMivuCObKyA9SjgDsJXir9CobxEMBF4A5RLqgC0IH
         FKP6XIxxT/w6sHGKcS37mLFI9fnZIiAh9NpxBoYLerIJvnVNZBZ+4QNbhWHTQGB52Ng4
         jUOEH0N0rMjqvLUi//PR+p3DXr4rxzbIOdvmm16mynd15Y/EyOVdX6crG6RQB/P18+Bg
         vWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199709; x=1797804509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z2UJDTSfxshQoPUcMsMSlHKkEnZjZB21EC0CH1m+A64=;
        b=oY1th8VZfX3Itw86pbtBPTASvBrbKa8KGIzgfu4K12VEkE6bB8+RPNLhMdu8Q7OBNx
         MEHorBJd3K33hZlWNf3sNf8K75nnwTpfb2s/b9SPsGQLBYR1nl/OlhhUJencBaVAfpWM
         lJ2YOmjrB0RBQA2cyjPJeoK/q2gqtLSaAR9veWissdvD7BjW0iPRAQUi51PSayVGzM37
         TjMOO5OW1NIvEuj28w/K6kcWgNbyafLHvLamCHwxCmTz22IV0aA6JwH+YBmqwM9X9N51
         xJ956vuJOKbe2ZoSff4bxYTtdw4xx0Tdwp1OGVsb0klqEP0V/RY9UCc5QJ4n6jOIvkcw
         RWTg==
X-Gm-Message-State: APuU4Z+qfo0HbHyCfBAB7MDXAdT7W+H/thDK8rr2NdDymfLKifsZ9eny
	mISR+vXZv3jzi4QHzBbgpTEU8jknMqO1cw2Zr0dXxOVRB8hl1SWBsXQV
X-Gm-Gg: AZFdTZfLOUni7fSXZ0K/t/1oaRBcL4Tr55cX2fwx6MuO05eXbq4qlhO59ZyTErkrGiQ
	gIUpeK85H/rHKHq9JbLJHG9azymhKot/nOR76HnmIXaIiAQWKodo4lfe7oycTWr2RrZayHf4vQ2
	bz0h2Ycf1RZaMdPxCIGuIwacYoIpgoYmqXL9HFInBrWMrjnPZLPCypSRuHzupwIc/sLZcP9pBXt
	JN9gAaizsX5PBoFY19mgqVlHjw4bXjCo8KfGj/JAeRG41KEiTbQTDSu6vIzPCT+F6SLJuUgwmQV
	AI67hpziYf4fNn/t4Hrc1HiAyb25U7T9Jw22/eNb3ECHRpLRof8AGhJ8ow37RMYNlOHUpwQbbtL
	ZRx1l+h0FjzwfcWzR6+8gP1JN0Rbxh+TlQAUz/Uj4UJQZ/ktYt/CsLnKeDXbm4V9Fpe5mJfPGHE
	SNgn3zuXxYPfbbBWGdWDJEImCAcK35VzeQQATGb3RsBzCX6/2WY/ubF3+Vqf2IunKVhikCs5wSv
	peaA0Edq1sbHk7CEnjLWNG+/zG7x53JwyL6ltvTciBZ7fHsbl+BJ/VEX2+Z0NCv/Pj/nmKiLGYX
	GCabr8voJyX1aAfbMACpVtYXCn8dSuYLZejV3NK9XpQifw+XlHg+7t0fifvyMMd6QD+dn2n7nju
	9z3cS+mQUffKPFb+DEHQLB91Kg3I1UEg7gHEbDoPVGo1JxH9svC8+/XoylcmngobaJ2V5eDeOd7
	BLEVlYz47bXisf2w==
X-Received: by 2002:a05:701b:451a:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b6251909a8mr3206342c88.6.1797199708997;
        Sun, 13 Dec 2026 14:08:28 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:28 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 09/12] server41tests: port the lock tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:34 +0800
Message-ID: <20261213220737.5175-10-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213220737.5175-1-evan.champion31@gmail.com>
References: <20261213220737.5175-1-evan.champion31@gmail.com>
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

Ports st_lock.py, st_lockt.py and st_locku.py.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py |   3 +
 nfs4.1/server41tests/st_lock.py  | 893 +++++++++++++++++++++++++++++++
 nfs4.1/server41tests/st_lockt.py | 237 ++++++++
 nfs4.1/server41tests/st_locku.py | 252 +++++++++
 4 files changed, 1385 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_lock.py
 create mode 100644 nfs4.1/server41tests/st_lockt.py
 create mode 100644 nfs4.1/server41tests/st_locku.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 8fa052b..3c48484 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -22,6 +22,9 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_close.py",
            "st_fslocations.py",
            "st_readdir.py",
+           "st_locku.py",
+           "st_lockt.py",
+           "st_lock.py",
            "st_readlink.py",
            "st_remove.py",
            "st_link.py",
diff --git a/nfs4.1/server41tests/st_lock.py b/nfs4.1/server41tests/st_lock.py
new file mode 100644
index 0000000..6a029ba
--- /dev/null
+++ b/nfs4.1/server41tests/st_lock.py
@@ -0,0 +1,893 @@
+# Tests ported from nfs4.0/servertests/st_lock.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import stateid4
+from .environment import check, get_invalid_clientid, makeStaleId, makeBadIDganesha
+import time
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+
+@ported40
+def testFile(t, env):
+    """LOCK and LOCKT a regular file
+
+    FLAGS: lock lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK1
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+
+@ported40
+def testClose(t, env):
+    """LOCK - closing should release locks or return NFS4ERR_LOCKS_HELD
+
+    FLAGS: lock close all ported40
+    XDEPEND: MKFILE LOCK1
+    CODE: LOCKHELD
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, [NFS4_OK, NFS4ERR_LOCKS_HELD],
+              "Trying to close locked file")
+    if res.status == NFS4ERR_LOCKS_HELD:
+        t.fail_support("Can not close locked files")
+    # Now make sure lock was released
+    res = c.lock_test(fh)
+    check(res, msg="Testing that close released locks on file %s" % t.word())
+
+@ported40
+def testExistingFile(t, env):
+    """LOCK a regular file that was opened w/o create
+
+    Note several servers return _ERR_OPENMODE, but this is not a legit
+    option. (FRED - why not?)
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE LOCK1
+    CODE: LOCK3
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), fh, stateid)
+    check(res)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    res = c.lock_file(t.word(), fh, stateid)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+
+@ported40
+def test32bitRange(t, env):
+    """LOCK ranges over 32 bits should work or return NFS4ERR_BAD_RANGE
+
+    FLAGS: lock locku all ported40
+    XDEPEND: MKFILE
+    CODE: LOCKRNG
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid, 0, 0xffffffffffff)
+    check(res, [NFS4_OK, NFS4ERR_BAD_RANGE], "LOCK range over 32 bits")
+    if res.status == NFS4ERR_BAD_RANGE:
+        t.fail_support("Server does not support 64 bit lock ranges")
+
+@ported40
+def testOverlap(t, env):
+    """LOCK: overlapping locks should work or return NFS4ERR_LOCK_RANGE
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE LOCK1 LKTOVER
+    CODE: LOCKMRG
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 25, 75)
+    check(res1)
+    res2 = c.relock_file(1, fh, res1.lockid, 50, 75)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_RANGE], "Overlapping locks")
+    if res2.status == NFS4ERR_LOCK_RANGE:
+        t.fail_support("Server does not support lock consolidation")
+    # Test the merged lock
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+    lock = res.resarray[-1].switch.switch
+    if (lock.offset, lock.length) != (25, 100):
+        t.fail("Merged lock had [offset,length] = [%i,%i], "
+               "expected [25,100]" % (lock.offset, lock.length))
+
+@ported40
+def testDowngrade(t, env):
+    """LOCK change from write to a read lock
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE LOCK1
+    CODE: LOCKCHGD
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 25, 75)
+    check(res1)
+    # Lock again with read lock
+    res2 = c.relock_file(1, fh, res1.lockid, 25, 75, READ_LT)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_NOTSUPP], "Lock downgrade")
+    if res2.status == NFS4ERR_LOCK_NOTSUPP:
+        t.fail_support("Server does not support atomic lock downgrades")
+    # Test the lock has changed
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+    if res.resarray[-1].switch.switch.locktype != READ_LT:
+        t.fail("Attempted lock downgrade to READ_LT, but got %s" %
+               nfs_lock_type4[res.resarray[-1].switch.switch.locktype])
+
+@ported40
+def testUpgrade(t, env):
+    """LOCK change from read to a write lock
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE LOCK1
+    CODE: LOCKCHGU
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 25, 75, READ_LT)
+    check(res1)
+    # Lock again with write lock
+    res2 = c.relock_file(1, fh, res1.lockid, 25, 75, WRITE_LT)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_NOTSUPP], "Lock upgrade")
+    if res2.status == NFS4ERR_LOCK_NOTSUPP:
+        t.fail_support("Server does not support atomic lock upgrades")
+    # Test the lock has changed
+    res = c.lock_test(fh)
+    check(res, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+    if res.resarray[-1].switch.switch.locktype != WRITE_LT:
+        t.fail("Attempted lock downgrade to WRITE_LT, but got %s" %
+               nfs_lock_type4[res.resarray[-1].switch.switch.locktype])
+
+@ported40
+def testMode(t, env):
+    """LOCK: try to write-lock a read-mode file
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ)
+    res = c.lock_file(t.word(), fh, stateid)
+    check(res, [NFS4_OK, NFS4ERR_OPENMODE],
+              "Write-locking a read-mode file")
+    if res.status == NFS4_OK:
+        t.pass_warn("Allowed write-locking a read-mode file, "
+                    "not POSIX-compliant")
+
+@ported40
+def testZeroLen(t, env):
+    """LOCK with len=0 should return NFS4ERR_INVAL
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK5
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid, 25, 0)
+    check(res, NFS4ERR_INVAL, "LOCK with len=0")
+
+@ported40
+def testLenTooLong(t, env):
+    """LOCK with offset+len overflow should return NFS4ERR_INVAL
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK6
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid, 100, 0xfffffffffffffffe)
+    check(res, NFS4ERR_INVAL, "LOCK with offset+len overflow")
+
+@ported40
+def testNoFh(t, env):
+    """LOCK with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: lock emptyfh all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK7
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), None, stateid)
+    check(res, NFS4ERR_NOFILEHANDLE, "LOCK with no <cfh>")
+
+# LOCK8a, LOCK8b and LOCK8c are not ported.  They test lock and open
+# seqids, which an NFSv4.1 server MUST ignore (RFC 8881 sections 8.8
+# and 18.10.3).
+
+@ported40
+def testOldLockStateid(t, env):
+    """LOCK with old lock stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: lock oldid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK9a
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 0, 25)
+    check(res1)
+    res2 = c.relock_file(1, fh, res1.lockid, 50, 25)
+    check(res2)
+    res3 = c.relock_file(2, fh, res1.lockid, 100, 25)
+    check(res3, NFS4ERR_OLD_STATEID, "LOCK with old lockstateid",
+          [NFS4ERR_BAD_STATEID])
+
+@ported40
+def testOldOpenStateid(t, env):
+    """LOCK with old open stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: lock oldid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK9b
+    """
+    c = env.c1
+    c.init_connection()
+    fh, oldstateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.downgrade_file(t.word(), fh, stateid,
+                           access=OPEN4_SHARE_ACCESS_READ,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    check(res)
+    stateid = res.resarray[-1].switch.switch.open_stateid
+    if oldstateid.seqid == stateid.seqid and oldstateid.other == stateid.other:
+        t.fail("Stateid did not change")
+    res2 = c.lock_file(t.word(), fh, oldstateid, type=READ_LT)
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 only
+    # describes a validation procedure that "could be used", and it
+    # returns NFS4ERR_OLD_STATEID for a lower seqid.
+    check(res2, NFS4ERR_OLD_STATEID, "LOCK with old openstateid")
+
+# FRED - see section 8.1.3
+# what is correct return?  what is a lock operation?
+@ported40
+def testOldOpenStateid2(t, env):
+    """LOCK with old open stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: lock oldid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK9c
+    """
+    c = env.c1
+    c.init_connection()
+    fh, oldstateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                 deny=OPEN4_SHARE_DENY_WRITE)
+    if oldstateid.seqid == stateid.seqid and oldstateid.other == stateid.other:
+        t.fail("Stateid did not change")
+    res2 = c.lock_file(t.word(), fh, oldstateid, type=READ_LT)
+    check(res2, NFS4ERR_OLD_STATEID, "LOCK with old openstateid",
+          [NFS4ERR_BAD_STATEID])
+
+@ported40
+def testStaleClientid(t, env):
+    """LOCK with a bad clientid in the lock_owner should work
+
+    RFC 8881 section 18.10.3: the server MUST ignore the clientid field of
+    locker.open_owner.lock_owner and derive the client ID from the session.
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK10
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    orig_clientid = c.clientid
+    try:
+        c.clientid = get_invalid_clientid()
+        res = c.lock_file(t.word(), fh, stateid, 0, 25)
+        check(res, msg="LOCK with a bad clientid, which NFSv4.1 ignores")
+    finally:
+        c.clientid = orig_clientid
+
+#FRED - do open and lock stateids
+@ported40
+def testBadStateid(t, env):
+    """LOCK should return NFS4ERR_BAD_STATEID if use a bad id
+
+    FLAGS: lock badid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK11
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid4(0, b''))
+    check(res, NFS4ERR_BAD_STATEID, "LOCK with a bad stateid")
+
+@ported40
+def testBadStateidganesha(t, env):
+    """LOCK should return NFS4ERR_BAD_STATEID if use a bad id
+
+    FLAGS: ganesha ported40
+    XDEPEND: MKFILE
+    CODE: LOCK11g
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    # makeBadIDganesha assumes the Ganesha layout of the stateid other
+    # field.  The ganesha flag pins this.
+    res = c.lock_file(t.word(), fh, makeBadIDganesha(stateid))
+    check(res, NFS4ERR_BAD_STATEID, "LOCK with a bad stateid")
+
+@ported40
+def testStaleLockStateid(t, env):
+    """LOCK with stale lockstateid should return NFS4ERR_BAD_STATEID
+
+    NFSv4.1 has no NFS4ERR_STALE_STATEID for LOCK (RFC 8881 sections
+    15.1.16.5 and 15.2).  An unknown "other" field gets
+    NFS4ERR_BAD_STATEID (section 8.2.4).
+
+    FLAGS: lock staleid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK12a
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 0, 25)
+    check(res1)
+    # makeStaleId assumes the server puts a boot epoch in the first four
+    # bytes of the stateid other field.  The staleid flag pins this.
+    res2 = c.relock_file(1, fh, makeStaleId(res1.lockid), 50, 25)
+    check(res2, NFS4ERR_BAD_STATEID, "LOCK with stale lockstateid")
+
+@ported40
+def testStaleOpenStateid(t, env):
+    """LOCK with stale openstateid should return NFS4ERR_BAD_STATEID
+
+    NFSv4.1 has no NFS4ERR_STALE_STATEID for LOCK (RFC 8881 sections
+    15.1.16.5 and 15.2).  An unknown "other" field gets
+    NFS4ERR_BAD_STATEID (section 8.2.4).
+
+    FLAGS: lock staleid all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK12b
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    # makeStaleId assumes the server puts a boot epoch in the first four
+    # bytes of the stateid other field.  The staleid flag pins this.
+    res = c.lock_file(t.word(), fh, makeStaleId(stateid))
+    check(res, NFS4ERR_BAD_STATEID, "LOCK with stale openstateid")
+
+@ported40
+def testTimedoutGrabLock(t, env):
+    """LOCK: server should release locks of timed out client
+
+    FLAGS: lock timed all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK13
+    """
+    c1 = env.c1
+    c1.init_connection()
+    # Client 1: create a file and get its fh
+    fh1, stateid1 = c1.create_confirm(t.word())
+    c2 = env.c2
+    c2.init_connection()
+    # Client 2: open the file
+    fh2, stateid2 = c2.open_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    # Client 1: lock file
+    res1 = c1.lock_file(t.word(), fh1, stateid1)
+    check(res1)
+    # Now wait, let client1 expire while client2 renews its lease.
+    # NFSv4.1 has no RENEW; a COMPOUND of just SEQUENCE renews the
+    # lease (RFC 8881 sections 8.3 and 8.8).
+    sleeptime = c2.getLeaseTime() // 2
+    for i in range(3):
+        env.sleep(sleeptime)
+        res = c2.compound([])
+        check(res)
+    # Client 2: Lock file, should work since Client 1's lock has expired
+    res2 = c2.lock_file(t.word(), fh2, stateid2, type=READ_LT)
+    check(res2, msg="Locking file after another client's lock expires")
+
+@ported40
+def testGrabLock1(t, env):
+    """MULTIPLE owners trying to get lock
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK14
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    # owner1 creates a file
+    fh1, stateid1 = c.create_confirm(b'owner1', file,
+                                     access=OPEN4_SHARE_ACCESS_BOTH,
+                                     deny=OPEN4_SHARE_DENY_WRITE)
+    # owner2 opens the file
+    fh2, stateid2 = c.open_confirm(b'owner2', file,
+                                   access=OPEN4_SHARE_ACCESS_READ,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    # owner1 locks the file
+    res1 = c.lock_file(b'owner1', fh1, stateid1, type=WRITE_LT)
+    check(res1)
+    # owner2 tries to lock the file, should fail
+    res2 = c.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2, NFS4ERR_DENIED,
+          "Getting read lock when another owner has write lock")
+    # owner1 unlocks the file
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # owner2 tries to lock the file, should work now
+    res2 = c.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2,
+          msg="Getting read lock after another owner has released write lock")
+
+@ported40
+def testGrabLock2(t, env):
+    """MULTIPLE clients trying to get lock
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK15
+    """
+    c1 = env.c1
+    c1.init_connection()
+    c2 = env.c2
+    c2.init_connection()
+    file = c1.homedir + [t.word()]
+    # Client1 creates a file
+    fh1, stateid1 = c1.create_confirm(b'owner1', file,
+                                      access=OPEN4_SHARE_ACCESS_BOTH,
+                                      deny=OPEN4_SHARE_DENY_WRITE)
+    # Client2 opens the file
+    fh2, stateid2 = c2.open_confirm(b'owner2', file,
+                                    access=OPEN4_SHARE_ACCESS_READ,
+                                    deny=OPEN4_SHARE_DENY_NONE)
+    # Client1 locks the file
+    res1 = c1.lock_file(b'owner1', fh1, stateid1, type=WRITE_LT)
+    check(res1)
+    # Client2 tries to lock the file, should fail
+    res2 = c2.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2, NFS4ERR_DENIED,
+          "Getting read lock when another owner has write lock")
+    # Client1 unlocks the file
+    res1 = c1.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # Client2 tries to lock the file, should work now
+    res2 = c2.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2,
+          msg="Getting read lock after another owner has released write lock")
+
+@ported40
+def testReadLocks1(t, env):
+    """MULTIPLE owners all trying to get read locks
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK16
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    # owner1 creates a file
+    fh1, stateid1 = c.create_confirm(b'owner1', file,
+                                     access=OPEN4_SHARE_ACCESS_BOTH,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    # owner2 opens the file
+    fh2, stateid2 = c.open_confirm(b'owner2', file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    # owner1 read locks the file
+    res1 = c.lock_file(b'owner1', fh1, stateid1, type=READ_LT)
+    check(res1)
+    # owner2 read locks the file
+    res2 = c.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2, msg="Getting read lock when another owner has read lock")
+    # owner1 write locks the file, should fail
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    res1 = c.relock_file(2, fh1, res1.lockid, type=WRITE_LT)
+    check(res1, NFS4ERR_DENIED,
+          "Getting write lock when another owner has read lock")
+
+@ported40
+def testReadLocks2(t, env):
+    """MULTIPLE clients all trying to get read locks
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK17
+    """
+    c1 = env.c1
+    c1.init_connection()
+    c2 = env.c2
+    c2.init_connection()
+    file = c1.homedir + [t.word()]
+    # Client1 creates a file
+    fh1, stateid1 = c1.create_confirm(b'owner1', file,
+                                      attrs={FATTR4_MODE: 0o666},
+                                      access=OPEN4_SHARE_ACCESS_BOTH,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    # Client2 opens the file
+    fh2, stateid2 = c2.open_confirm(b'owner2', file,
+                                    access=OPEN4_SHARE_ACCESS_BOTH,
+                                    deny=OPEN4_SHARE_DENY_NONE)
+    # Client1 read locks the file
+    res1 = c1.lock_file(b'owner1', fh1, stateid1, type=READ_LT)
+    check(res1)
+    # Client2 read locks the file
+    res2 = c2.lock_file(b'owner2', fh2, stateid2, type=READ_LT)
+    check(res2, msg="Getting read lock when another owner has read lock")
+    # Client1 write locks the file, should fail
+    res1 = c1.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    res1 = c1.relock_file(2, fh1, res1.lockid, type=WRITE_LT)
+    check(res1, NFS4ERR_DENIED,
+          "Getting write lock when another owner has read lock")
+
+##########################################
+@ported40
+def testFairness(t, env):
+    """MULTIPLE blocking locks may or may not be fair
+
+    FLAGS: fairlocks ported40
+    XDEPEND: MKFILE
+    CODE: LOCK18
+    """
+    c = env.c1
+    c.init_connection()
+    # Standard owner opens and locks a file
+    fh1, stateid1 = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c.lock_file(t.word(), fh1, stateid1, type=WRITE_LT)
+    check(res1, msg="Locking file %s" % t.word())
+    # Second owner is denied a blocking lock
+    file = c.homedir + [t.word()]
+    fh2, stateid2 = c.open_confirm(b"owner2", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK18")
+    check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+    # Standard owner releases lock
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # Third owner tries to butt in and steal lock second owner is waiting for
+    file = c.homedir + [t.word()]
+    fh3, stateid3 = c.open_confirm(b"owner3", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res3 = c.lock_file(b"owner3", fh3, stateid3,
+                       type=WRITEW_LT, lockowner=b"lockowner3_LOCK18")
+    if res3.status == NFS4_OK:
+        t.pass_warn("Locking is not fair")
+    check(res3, NFS4ERR_DENIED, msg="Tried to grab lock on %s while another is waiting" % t.word())
+    # Second owner goes back and gets his lock
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK18")
+    check(res2)
+
+@ported40
+def testBlockPoll(t, env):
+    """Can we handle blocking lock polling
+
+    FLAGS: fairlocks ported40
+    XDEPEND: MKFILE
+    CODE: LOCK19
+    """
+    c = env.c1
+    c.init_connection()
+    # Standard owner opens and locks a file
+    fh1, stateid1 = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c.lock_file(t.word(), fh1, stateid1, type=WRITE_LT)
+    check(res1, msg="Locking file %s" % t.word())
+    # Second owner is denied a blocking lock
+    file = c.homedir + [t.word()]
+    fh2, stateid2 = c.open_confirm(b"owner2", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK19")
+    check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+    sleeptime = c.getLeaseTime() // 2
+    # Poll for lock
+    for i in range(4):
+        # Note this renews for standard owner
+        env.sleep(sleeptime, "Waiting for lock release")
+        res2 = c.lock_file(b"owner2", fh2, stateid2,
+                           type=WRITEW_LT, lockowner=b"lockowner2_LOCK19")
+        check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+    # Standard owner releases lock
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # Third owner tries to butt in and steal lock second owner is waiting for
+    file = c.homedir + [t.word()]
+    fh3, stateid3 = c.open_confirm(b"owner3", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res3 = c.lock_file(b"owner3", fh3, stateid3,
+                       type=WRITEW_LT, lockowner=b"lockowner3_LOCK19")
+    if res3.status == NFS4_OK:
+        t.pass_warn("Locking is not fair")
+    check(res3, NFS4ERR_DENIED, msg="Tried to grab lock on %s while another is waiting" % t.word())
+    # Second owner goes back and gets his lock
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK19")
+    check(res2)
+
+@ported40
+def testBlockTimeout(t, env):
+    """Client is denied blocking lock, and then forgets about it
+
+    FLAGS: lock timed all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK20
+    """
+    c = env.c1
+    c.init_connection()
+    # Standard owner opens and locks a file
+    fh1, stateid1 = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c.lock_file(t.word(), fh1, stateid1, type=WRITE_LT)
+    check(res1, msg="Locking file %s" % t.word())
+    # Second owner is denied a blocking lock
+    file = c.homedir + [t.word()]
+    fh2, stateid2 = c.open_confirm(b"owner2", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK20")
+    check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+    sleeptime = c.getLeaseTime() // 2
+    # Wait for queued lock to timeout
+    # NFSv4.1 has no RENEW; a COMPOUND of just SEQUENCE renews the
+    # lease (RFC 8881 sections 8.3 and 8.8).
+    for i in range(3):
+        env.sleep(sleeptime, "Waiting for queued blocking lock to timeout")
+        res = c.compound([])
+        check(res)
+    # Standard owner releases lock
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # Third owner tries to butt in and steal lock second owner is waiting for
+    # Should work, since second owner let his turn expire
+    file = c.homedir + [t.word()]
+    fh3, stateid3 = c.open_confirm(b"owner3", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res3 = c.lock_file(b"owner3", fh3, stateid3,
+                       type=WRITEW_LT, lockowner=b"lockowner3_LOCK20")
+    # pynfs takes the strictest reading.  RFC 8881 section 9.6 says the
+    # server "may wait" up to lease_time for the waiting client, so a
+    # grant right after the unlock is not required.
+    check(res3, msg="Grabbing lock after another owner let his 'turn' expire")
+
+@ported40
+def testBlockingQueue(t, env):
+    """MULTIPLE blocking locks queued up
+
+    FLAGS: fairlocks ported40
+    XDEPEND: MKFILE
+    CODE: LOCK21
+    """
+    def geti(owner_name):
+        return int(owner_name[5:])
+    def reverse(array):
+        copy = array[:]
+        copy.reverse()
+        return copy
+    c = env.c1
+    c.init_connection()
+    num_clients = 5
+    file = c.homedir + [t.word()]
+    owner = [b"owner%i" % i for i in range(num_clients)]
+    # Create the file
+    fh = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)[0]
+    # Have each client open the file
+    stateid = [None for i in range(num_clients)]
+    res = stateid[:]
+    for i in range(num_clients):
+        stateid[i] = c.open_confirm(owner[i], file,
+                                    access=OPEN4_SHARE_ACCESS_BOTH,
+                                    deny=OPEN4_SHARE_DENY_NONE)[1]
+    seqid = 0
+    while owner:
+        # Have each client try to lock the file
+        for own in owner:
+            i = geti(own)
+            res[i] = c.lock_file(own, fh, stateid[i], lockseqid=seqid,
+                                 type=WRITEW_LT, lockowner=b"lock%s_LOCK21"%own)
+            if own == owner[0]:
+                check(res[i], msg="Locking file %s" % t.word())
+            else:
+                check(res[i], NFS4ERR_DENIED,
+                      "Conflicting lock on %s" % t.word())
+        # Release the lock
+        #seqid += 1
+        own = owner[0]
+        i = geti(own)
+        res[i] = c.unlock_file(1, fh, res[i].lockid)
+        # Have clients that are not next in line try to get lock
+        for own in reverse(owner[2:]):
+            i = geti(own)
+            res[i] = c.lock_file(own, fh, stateid[i], lockseqid=seqid,
+                                 type=WRITEW_LT, lockowner=b"lock%s_LOCK21"%own)
+            if res[i].status == NFS4_OK:
+                t.pass_warn("Locking is not fair")
+            check(res[i], NFS4ERR_DENIED,
+                  "Tried to grab lock on %s while another is waiting" % t.word())
+        #seqid += 1
+        # Remove first owner from the fray
+        del owner[0]
+
+@ported40
+def testLongPoll(t, env):
+    """Check queue not prematurely reaped
+
+    FLAGS: fairlocks ported40
+    XDEPEND: MKFILE
+    CODE: LOCK22
+    """
+    c = env.c1
+    c.init_connection()
+    # Standard owner opens and locks a file
+    fh1, stateid1 = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c.lock_file(t.word(), fh1, stateid1, type=WRITE_LT)
+    check(res1, msg="Locking file %s" % t.word())
+    file = c.homedir + [t.word()]
+    fh2, stateid2 = c.open_confirm(b"owner2", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    fh3, stateid3 = c.open_confirm(b"owner3", file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    # Second owner is denied a blocking lock
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK22")
+    check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+    sleeptime = c.getLeaseTime() - 5 # Just in time renewal
+    badpoll = 0
+    timeleft = 2 * sleeptime
+    # Poll for lock
+    while timeleft:
+        time.sleep(1)
+        if badpoll:
+            # Third owner tries to butt in and steal lock
+            res3 = c.lock_file(b"owner3", fh3, stateid3,
+                               type=WRITEW_LT, lockowner=b"lockowner3_LOCK22")
+            if res3.status == NFS4_OK:
+                t.pass_warn("Locking is not fair")
+            check(res3, NFS4ERR_DENIED,
+                  "Tried to grab lock on %s while another is waiting" % t.word())
+        if timeleft == sleeptime:
+            res2 = c.lock_file(b"owner2", fh2, stateid2,
+                               type=WRITEW_LT, lockowner=b"lockowner2_LOCK22")
+            check(res2, NFS4ERR_DENIED, msg="Conflicting lock on %s" % t.word())
+        timeleft -= 1
+        badpoll = not badpoll
+    # Standard owner releases lock
+    res1 = c.unlock_file(1, fh1, res1.lockid)
+    check(res1)
+    # Third owner tries to butt in and steal lock second owner is waiting for
+    res3 = c.lock_file(b"owner3", fh3, stateid3,
+                       type=WRITEW_LT, lockowner=b"lockowner3_LOCK22")
+    if res3.status == NFS4_OK:
+        t.pass_warn("Locking is not fair")
+    check(res3, NFS4ERR_DENIED, msg="Tried to grab lock on %s while another is waiting" % t.word())
+    # Second owner goes back and gets his lock
+    res2 = c.lock_file(b"owner2", fh2, stateid2,
+                       type=WRITEW_LT, lockowner=b"lockowner2_LOCK22")
+    check(res2)
+
+@ported40
+def testOpenDowngradeLock(t, env):
+    """OPEN a file RW, then lock R, then downgrade to R, then unlock.
+
+    FLAGS: lock all ported40
+    XDEPEND: MKFILE
+    CODE: LOCK23
+    """
+    c = env.c1
+    c.init_connection()
+    fh, oldstateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.lock_file(t.word(), fh, stateid, type=READ_LT)
+    check(res, msg="Locking file %s" % t.word())
+    lockid = res.lockid
+    # The 4.0 test passed the lock stateid to OPEN_DOWNGRADE, checked
+    # no result, and never unlocked.  OPEN_DOWNGRADE takes the open
+    # stateid (RFC 8881 section 18.18.3), so use it, then unlock as
+    # the docstring says.  The lock is READ_LT as the docstring says.
+    res = c.downgrade_file(t.word(), fh, stateid,
+                           access=OPEN4_SHARE_ACCESS_READ,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="OPENDOWNGRADE with a lock held")
+    res = c.unlock_file(1, fh, lockid)
+    check(res, msg="Unlocking file %s" % t.word())
+
+class open_sequence:
+    def __init__(self, client, owner, lockowner):
+        self.client = client
+        self.owner = owner
+        self.lockowner = lockowner
+        self.lockseqid = 0
+    def open(self, access):
+        self.fh, self.stateid = self.client.create_confirm(self.owner,
+                                                           access=access,
+                                                           deny=OPEN4_SHARE_DENY_NONE,
+                                                           mode=UNCHECKED4)
+    def downgrade(self, access):
+        res = self.client.downgrade_file(self.owner, self.fh, self.stateid,
+                                         access=access,
+                                         deny=OPEN4_SHARE_DENY_NONE)
+        check(res)
+        self.stateid = res.stateid
+    def close(self):
+        # The result is not checked.  A server may return
+        # NFS4ERR_LOCKS_HELD for a CLOSE with locks still held
+        # (RFC 8881 section 18.2.3), as the 4.0 original allows.
+        self.client.close_file(self.owner, self.fh, self.stateid)
+    def lock(self, type):
+        res = self.client.lock_file(self.owner, self.fh, self.stateid,
+                                    type=type, lockowner=self.lockowner,
+                                    lockseqid=self.lockseqid)
+        check(res)
+        self.lockstateid = res.lockid
+        self.lockseqid += 1
+    def unlock(self):
+        res = self.client.unlock_file(1, self.fh, self.lockstateid)
+        check(res)
+        self.lockstateid = res.lockid
+        self.lockseqid += 1
+
+@ported40
+def testOpenUpgradeLock(t, env):
+    """Try open, lock, open, downgrade, close
+
+    FLAGS: all lock ported40
+    CODE: LOCK24
+    """
+    c= env.c1
+    c.init_connection()
+    os = open_sequence(c, t.word(), lockowner=b"lockowner_LOCK24")
+    os.open(OPEN4_SHARE_ACCESS_READ)
+    os.lock(READ_LT)
+    os.open(OPEN4_SHARE_ACCESS_WRITE)
+    os.unlock()
+    os.downgrade(OPEN4_SHARE_ACCESS_WRITE)
+    os.lock(WRITE_LT)
+    os.close()
diff --git a/nfs4.1/server41tests/st_lockt.py b/nfs4.1/server41tests/st_lockt.py
new file mode 100644
index 0000000..0d26fb7
--- /dev/null
+++ b/nfs4.1/server41tests/st_lockt.py
@@ -0,0 +1,237 @@
+# Tests ported from nfs4.0/servertests/st_lockt.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, get_invalid_clientid
+from .compat40 import ported40
+
+@ported40
+def testUnlockedFile(t, env):
+    """LOCKT on a regular unlocked file
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT1
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_test(fh)
+    check(res, msg="LOCKT on unlocked file")
+
+@ported40
+def testDir(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: LKT2d
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.usedir)
+    check(res, NFS4ERR_ISDIR, "LOCKT on non-file object")
+
+@ported40
+def testFifo(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: LKT2f
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.usefifo)
+    # RFC 8881 section 18.11.3
+    check(res, NFS4ERR_WRONG_TYPE, "LOCKT on non-file object")
+
+@ported40
+def testLink(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: LKT2a
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.uselink)
+    # RFC 8881 section 18.11.3
+    check(res, NFS4ERR_SYMLINK, "LOCKT on non-file object")
+
+@ported40
+def testBlock(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt block all ported40
+    XDEPEND: LOOKBLK
+    CODE: LKT2b
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.useblock)
+    # RFC 8881 section 18.11.3
+    check(res, NFS4ERR_WRONG_TYPE, "LOCKT on non-file object")
+
+@ported40
+def testChar(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: LKT2c
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.usechar)
+    # RFC 8881 section 18.11.3
+    check(res, NFS4ERR_WRONG_TYPE, "LOCKT on non-file object")
+
+@ported40
+def testSocket(t, env):
+    """LOCKT on non-file objects)
+
+    FLAGS: lockt socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: LKT2s
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(env.opts.usesocket)
+    # RFC 8881 section 18.11.3
+    check(res, NFS4ERR_WRONG_TYPE, "LOCKT on non-file object")
+
+@ported40
+def testPartialLockedFile1(t, env):
+    """LOCKT on an unlocked portion of a locked file
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT3
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid, 100, 50)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh, 0, 50)
+    check(res, msg="LOCKT on an unlocked portion of a locked file")
+
+@ported40
+def testPartialLockedFile2(t,env):
+    """LOCKT on a locked portion of a locked file
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_file(t.word(), fh, stateid, 100, 50)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh, 125, 50)
+    check(res, NFS4ERR_DENIED, "LOCKT on a locked portion of a locked file")
+
+@ported40
+def test32bitRange(t, env):
+    """LOCKT range over 32 bits should work or return NFS4ERR_BAD_RANGE
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE LKT1
+    CODE: LKT5
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_test(fh, 0, 0xffffffffffff)
+    check(res, [NFS4_OK, NFS4ERR_BAD_RANGE], "LOCKT range over 32 bits")
+    if res.status == NFS4ERR_BAD_RANGE:
+        t.fail_support("Server does not support 64 bit lock ranges")
+
+@ported40
+def testOverlap(t, env):
+    """LOCKT against your own lock should return NFS4_OK or NFS4ERR_LOCK_RANGE
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKTOVER
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    lockowner = b"lockowner_LKTOVER"
+    res = c.lock_file(t.word(), fh, stateid, 100, 50, lockowner=lockowner)
+    check(res, msg="Locking file %s" % t.word())
+    res = c.lock_test(fh, 100, 50, tester=lockowner)
+    # pynfs takes the strictest reading.  RFC 8881 section 18.11.4 says
+    # the LOCKT test SHOULD exclude the current lock-owner's locks.
+    check(res, msg="LOCKT against own exactly matching lock")
+    res = c.lock_test(fh, 75, 50, tester=lockowner)
+    check(res, [NFS4_OK, NFS4ERR_LOCK_RANGE],
+              "LOCKT against own overlapping lock")
+    if res.status == NFS4ERR_LOCK_RANGE:
+        t.fail_support("Server does not support lock consolidation")
+
+@ported40
+def testZeroLen(t, env):
+    """LOCKT with len=0 should return NFS4ERR_INVAL
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT6
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_test(fh, 75, 0)
+    check(res, NFS4ERR_INVAL, "LOCKT with len=0")
+
+@ported40
+def testLenTooLong(t, env):
+    """LOCKT with offset+len overflow should return NFS4ERR_INVAL
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT7
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.lock_test(fh, 100, 0xfffffffffffffffe)
+    check(res, NFS4ERR_INVAL, "LOCKT with offset+len overflow")
+
+@ported40
+def testNoFh(t, env):
+    """LOCKT with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: lockt emptyfh all ported40
+    CODE: LKT8
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.lock_test(None)
+    check(res, NFS4ERR_NOFILEHANDLE, "LOCKT with no <cfh>")
+
+@ported40
+def testStaleClientid(t, env):
+    """LOCKT with a bad clientid in the owner should work
+
+    RFC 8881 section 18.11.3: the server MUST ignore the clientid field of
+    the owner and derive the client ID from the session.
+
+    FLAGS: lockt all ported40
+    XDEPEND: MKFILE
+    CODE: LKT9
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    orig_clientid = c.clientid
+    try:
+        c.clientid = get_invalid_clientid()
+        res = c.lock_test(fh)
+        check(res, msg="LOCKT with a bad clientid, which NFSv4.1 ignores")
+    finally:
+        c.clientid = orig_clientid
diff --git a/nfs4.1/server41tests/st_locku.py b/nfs4.1/server41tests/st_locku.py
new file mode 100644
index 0000000..3a6e3fb
--- /dev/null
+++ b/nfs4.1/server41tests/st_locku.py
@@ -0,0 +1,252 @@
+# Tests ported from nfs4.0/servertests/st_locku.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import stateid4
+from .environment import check, makeStaleId
+from .compat40 import ported40
+
+
+@ported40
+def testFile(t, env):
+    """LOCKU a regular file
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE LOCK1
+    CODE: LKU1
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1, msg="Locking file %s" % t.word())
+    res2 = c.lock_test(fh)
+    check(res2, NFS4ERR_DENIED, "Testing file %s is locked" % t.word())
+    res3 = c.unlock_file(1, fh, res1.lockid)
+    check(res3, msg="Unlocking locked file %s" % t.word())
+    res2 = c.lock_test(fh)
+    check(res2, msg="Testing file %s was unlocked" % t.word())
+
+@ported40
+def testUnlocked(t, env):
+    """LOCKU on an unlocked area should work or return NFS4ERR_LOCK_RANGE
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE
+    CODE: LKUNONE
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 100, 100)
+    check(res1, msg="Locking file %s" % t.word())
+    res2 = c.unlock_file(1, fh, res1.lockid, 0, 50)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_RANGE], "LOCKU on an unlocked area")
+    if res2.status == NFS4ERR_LOCK_RANGE:
+        t.fail_support("LOCKU on an unlocked area should return OK")
+
+@ported40
+def testSplit(t, env):
+    """LOCKU inside a locked range should work or return NFS4ERR_LOCK_RANGE
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE
+    CODE: LKUSPLIT
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 100, 100)
+    check(res1, msg="Locking file %s" % t.word())
+    res2 = c.unlock_file(1, fh, res1.lockid, 125, 50)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_RANGE], "LOCKU inside locked area")
+    if res2.status == NFS4ERR_LOCK_RANGE:
+        t.fail_support("LOCKU inside a locked area should return OK")
+
+@ported40
+def testOverlap(t, env):
+    """LOCKU on an overlapping range should work or return NFS4ERR_LOCK_RANGE
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE LKUNONE LKUSPLIT
+    CODE: LKUOVER
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid, 100, 100)
+    check(res1, msg="Locking file %s" % t.word())
+    res2 = c.unlock_file(1, fh, res1.lockid, 50, 100)
+    check(res2, [NFS4_OK, NFS4ERR_LOCK_RANGE],
+              "LOCKU overlapping a locked area")
+    if res2.status == NFS4ERR_LOCK_RANGE:
+        # The 4.0 test used t.fail.  RFC 8881 section 18.12.4 says the
+        # server "may return" NFS4ERR_LOCK_RANGE, so this is a support gap.
+        t.fail_support("LOCKU overlapping a locked area should return OK, "
+                       "given server allows other non-matching LOCKUs")
+
+@ported40
+def test32bitRange(t, env):
+    """LOCKU ranges over 32 bits should work or return NFS4ERR_BAD_RANGE
+
+    FLAGS: lock locku all ported40
+    XDEPEND: MKFILE LOCKRNG LKUSPLIT
+    CODE: LKU2
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, fh, res1.lockid, 0, 0xffffffffffff)
+    check(res2, [NFS4_OK, NFS4ERR_BAD_RANGE, NFS4ERR_LOCK_RANGE],
+              "LOCKU range over 32 bits")
+    if res2.status == NFS4ERR_BAD_RANGE:
+        t.fail("Allowed 64 bit LOCK range, but only 32 bit LOCKU range")
+    if res2.status == NFS4ERR_LOCK_RANGE:
+        # The 4.0 test used t.fail.  RFC 8881 section 18.12.4 says the
+        # server "may return" NFS4ERR_LOCK_RANGE, so this is a support gap.
+        t.fail_support("Allowed 32bit splitting of locks, but not 64bit")
+
+@ported40
+def testZeroLen(t, env):
+    """LOCKU with len=0 should return NFS4ERR_INVAL
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE
+    CODE: LKU3
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, fh, res1.lockid, 1, 0)
+    check(res2, NFS4ERR_INVAL, "LOCKU with len=0")
+
+@ported40
+def testLenTooLong(t, env):
+    """LOCKU with offset+len overflow should return NFS4ERR_INVAL
+
+    FLAGS: locku all ported40
+    XDEPEND: MKFILE
+    CODE: LKU4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, fh, res1.lockid, 100, 0xfffffffffffffffe)
+    check(res2, NFS4ERR_INVAL, "LOCKU with offset+len overflow")
+
+@ported40
+def testNoFh(t, env):
+    """LOCKU with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: locku emptyfh all ported40
+    XDEPEND: MKFILE
+    CODE: LKU5
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, None, res1.lockid)
+    check(res2, NFS4ERR_NOFILEHANDLE, "LOCKU with no <cfh>")
+
+# LKU6, LKU6b and LKU6c are not ported.  They test the LOCKU seqid,
+# which an NFSv4.1 server MUST ignore (RFC 8881 sections 8.8 and
+# 18.12.3).
+
+@ported40
+def testOldLockStateid(t, env):
+    """LOCKU with old lock stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: locku oldid all ported40
+    XDEPEND: MKFILE
+    CODE: LKU7
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, fh, res1.lockid)
+    check(res2)
+    # Try to unlock again with old stateid
+    res3 = c.unlock_file(2, fh, res1.lockid)
+    check(res3, NFS4ERR_OLD_STATEID, "LOCKU with old lockstateid",
+          [NFS4ERR_BAD_STATEID])
+
+@ported40
+def testBadLockStateid(t, env):
+    """LOCKU should return NFS4ERR_BAD_STATEID if use a bad id
+
+    FLAGS: locku badid all ported40
+    XDEPEND: MKFILE
+    CODE: LKU8
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    res2 = c.unlock_file(1, fh, stateid4(0, b''))
+    check(res2, NFS4ERR_BAD_STATEID, "LOCKU with a bad stateid")
+
+@ported40
+def testStaleLockStateid(t, env):
+    """LOCKU with stale lockstateid should return NFS4ERR_BAD_STATEID
+
+    NFSv4.1 has no NFS4ERR_STALE_STATEID for LOCKU (RFC 8881 sections
+    15.1.16.5 and 15.2).  An unknown "other" field gets
+    NFS4ERR_BAD_STATEID (section 8.2.4).
+
+    FLAGS: locku staleid all ported40
+    XDEPEND: MKFILE
+    CODE: LKU9
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    # makeStaleId assumes the server puts a boot epoch in the first four
+    # bytes of the stateid other field.  The staleid flag pins this.
+    res2 = c.unlock_file(1, fh, makeStaleId(res1.lockid))
+    check(res2, NFS4ERR_BAD_STATEID, "LOCKU with stale lockstateid")
+
+# FRED - what is correct error return?
+@ported40
+def testTimedoutUnlock(t, env):
+    """LOCKU: Try to unlock file after timed out
+
+    A revoked stateid gets NFS4ERR_EXPIRED or NFS4ERR_ADMIN_REVOKED
+    (RFC 8881 sections 8.4.3 and 8.2.4).  NFS4_OK is allowed because
+    the conflicting open does not force the server to drop a lock.
+
+    FLAGS: locku timed all ported40
+    XDEPEND: MKFILE
+    CODE: LKU10
+    """
+    c = env.c1
+    c.init_connection()
+    sleeptime = c.getLeaseTime() * 3 // 2
+    fh, stateid = c.create_confirm(t.word(), attrs={FATTR4_MODE: 0o666})
+    res1 = c.lock_file(t.word(), fh, stateid)
+    check(res1)
+    env.sleep(sleeptime)
+    # Conflicting open should force server to drop state
+    c2 = env.c2
+    c2.init_connection()
+    c2.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_WRITE)
+    res2 = c.unlock_file(1, fh, res1.lockid)
+    # RFC 8881 section 8.4.3: the server may instead invalidate the
+    # session and client ID, and SEQUENCE then gets NFS4ERR_BADSESSION.
+    # The 4.0 test did not accept NFS4ERR_ADMIN_REVOKED.  Section 8.2.4
+    # allows it for revoked state.
+    check(res2, [NFS4ERR_EXPIRED, NFS4ERR_ADMIN_REVOKED, NFS4_OK,
+                 NFS4ERR_BADSESSION],
+              "Try to unlock file after timed out")
-- 
2.54.0 (Apple Git-157)

