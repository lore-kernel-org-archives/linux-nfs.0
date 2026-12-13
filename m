Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198790;
	b=0hXZ6mmwU32YtEqC8Faz9A4xND+qEu3ucIiU1Ox45oLlt9vokW6VJuHUZj8WiRkzyhha
	 2sgP6HdgSr31TbcbfpNiXlHLc243Zu8hHCCNYF+IJe+6ViKAEHexy8nt4HAbJhnRg7OSQ
	 4eYXvzTJ/FZo82wcAXvoTwPr+oSU00pyColseh5A641e2ksyvzLNKnTxaXjS3btvF+4x2
	 5OH8wY/lkpCs25xUtNWtMGw7rvuseuc1nCj8sjy5yw+cn0Wciq0pCoIkjC80xhVDYnY57
	 KgYdpWRu1IC4VQCZO0ajJ+np+qBx2mpzRyRKkNxiB4CUWyDPD2SD5/Jo5eHDUz1S3zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gLaPlSkMP24qR7RvdhLH2pkgqRqsn4XvbObtR+zdcPc=;
	b=TA/1Mq/Cm2RXzOlfo+1OEC06+Z/YwtVHQN1qDP5jkGNVHZoSViw14Uzb0zXBECMVGWO9
	 swUZRcNiEDh3YXaeg0acmNX/mILoNThTLYq1Z/HB2JtD13uchkjM1ypoP1iLblRR8ODMw
	 ypRaUllJ2THYaRNPh5MHETe7+PCIhbgBueV1sh2B8hB6eM1D3hQJLH9Hv0Bv93eE3LCvQ
	 N7TjnYJ74Jb9hhUblQozy3yYcZCvagPV9o8CrJTT6ye8qi6NZYWdFfieUYSJ+NrA63OXY
	 1Dmr5eLreUVeKM0hs2yYJV2KvwEQP8oQQrkZ9rSNO79LqZIfC0w1e7xd7Y/qsAHwgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8OpzWT4;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8196606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 21:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8196606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8OpzWT4
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1afb6473195so219944c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198789; x=1797803589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLaPlSkMP24qR7RvdhLH2pkgqRqsn4XvbObtR+zdcPc=;
        b=D8OpzWT4Ki+bEkpxkDCoXemoKGOlgAul1xwLgAHe34rqqE6tap0ObPgo/f/2tfAIPY
         q+l/Jx6uVoac0axx0O0aUYOY4s/ykobHHtvEg3lOob01Z5OLC5gpX0SpvO5/vvL4AU3Q
         +c4pfI1gsAdkCVv9VknwAhDdhKlOWgcxZAx6oPbqdDrFKpdfC96hwYQFHt2zyxTxcbwS
         oUtr/Pz2X2hUWqYlcbqAxRC1it5uDN27LuQ97x9kCL6cb7aedf2Jlyk15x1jxGPaXpOA
         TVdlmJXe0t+sb6HrTfkqR4dYhT5wsSkX5FaNKsDOWGeHvL54u1Zl8CbMkbSo07pEo5C8
         pVqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198789; x=1797803589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gLaPlSkMP24qR7RvdhLH2pkgqRqsn4XvbObtR+zdcPc=;
        b=mnU0VjYIu1QxKkAy1Z3JpzMgigi9ivSJ1CYS0yjYJ2ygffUsMN3qrfYEtQ23NOog5X
         G0OUSKjkJrw1Hh26zGIZ/ek5DDuBQ18BUhokyKx22hAC1OR7LQGVq32GVCeOozmbX+UR
         7TwpEDHCxf/ERE6g9O7nfp2wZFCZpIWu5Shehbd4o5tUJ8Ryc2OsJMHt/EKB4CTI9VF/
         YZ5LP+IMUPIqkA/0gaBkUWooAmC8GipPopIKOcRn9fZ7NT5rEBiwR0uPlBVAFPOeZVpB
         E7zlFuUqas2LY4BIShzG6+KE3sl9jFr9V1yx3F3A4gFxH5xgfX4GHrsGapmz3Bg74Evu
         VRkA==
X-Gm-Message-State: APuU4Z+/GYC/iJyiXvv1UxnDELLJXCrO/ezTNsKfhZ5zhu4wEox8W1mx
	HaJzX5uYVigHuufOPPDIAqm1EA7K25hmtbPmEGw3czft0eIApGH0CV3N
X-Gm-Gg: AZFdTZcBKh02t3xSEwwwdB9DvTsclxQLhQalR7wsjpe7sEDg1P7OAW9VmyeEcRDw4Ol
	MnR28AdOXLQ+xnKUahn20FMIsOt/t71epQGiKPLEsDmB+SEzo1IZccBBr+m70z/2Kh1Ys+TTh6/
	S0qwfygsEGGX4fztZTma2gG9TbII6AzxzAnMQXuZ1wwn5hXdnnQKeXdQGO//I6IA91Luh5iCZyJ
	DvfD3M904KjOcJ6cBsvjrmiG4d+P9GwVLa/4hF2O8ZP+07RP2Ujt6MWi1ugnqGurkSTay93DuCO
	A7u4TS4HJ60Tf56FZEFheAcaMqD2ippSKyU1uBk3i4UaX+JpdoFKQLfKTeKi4R5w9mTp/qKDj9k
	jo/1DWoyXZ4sRzqfMr3Q83c4yi3sQeeNJlTmwl70EXIX7epllfFxlnBZkq6Z8NStnZVVlAb0zNN
	FwRM1MjhXGmBnUchCnDMwhkRebXktblihrdifxtveXWPL4oE6nxtbzk1KLyTJAhbmaRyeAqohv5
	c+JNtbGh/mPvtxra+PHPYGkOWfRru4vELZ3xj5LZr5M3+LPS8J0BfaVT6QqKdqpEqU71yKTidOw
	e+R/wvux3fQHEXLAcbffUP19+4he1uHFkNeVXkH/ytKzpWX12RFhqUQGn+KakIJr2W1qxA0tTVB
	3gVpHyRw42SAupIk7zYFmePtjyAAqAjb5GpfOYeV/PAvujRQ3cUQbrB1RjKOrm1PCEiYO4gjsR3
	vZmpwSt7ldluFksU1r
X-Received: by 2002:a05:701a:ccd4:10b0:1b6:23e5:c997 with SMTP id a92af1059eb24-1b62530b115mr2884369c88.6.1797198788837;
        Sun, 13 Dec 2026 13:53:08 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm16978366c88.0.2026.12.13.13.53.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:53:08 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 3/3] server41tests: add tests for NFSv4.1 defects found in NFS-Ganesha
Date: Mon, 14 Dec 2026 05:52:25 +0800
Message-ID: <20261213215225.4148-3-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213215225.4148-1-evan.champion31@gmail.com>
References: <20261213215225.4148-1-evan.champion31@gmail.com>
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

Adds stateid, current stateid, DESTROY_CLIENTID and RECLAIM_COMPLETE tests.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py            |   1 +
 nfs4.1/server41tests/st_current_stateid.py  |  54 ++++
 nfs4.1/server41tests/st_destroy_clientid.py |  83 ++++++-
 nfs4.1/server41tests/st_reclaim_complete.py |  63 ++++-
 nfs4.1/server41tests/st_stateid.py          | 259 ++++++++++++++++++++
 5 files changed, 458 insertions(+), 2 deletions(-)
 create mode 100644 nfs4.1/server41tests/st_stateid.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index c654212..f9756b5 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -12,6 +12,7 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_open.py",
            "st_delegation.py",
            "st_verify.py",
+           "st_stateid.py",
            "st_getdevicelist.py",
            "st_lookupp.py",
            "st_rename.py",
diff --git a/nfs4.1/server41tests/st_current_stateid.py b/nfs4.1/server41tests/st_current_stateid.py
index 6480ae9..b450297 100644
--- a/nfs4.1/server41tests/st_current_stateid.py
+++ b/nfs4.1/server41tests/st_current_stateid.py
@@ -212,3 +212,57 @@ def testOpenSaveFHLookupRestoreFHClose(t, env):
     fh = res.resarray[-1].object
     res = sess1.compound(open_op + [op.savefh(), op.putfh(fh), op.restorefh(), op.close(0, current_stateid)])
     check(res)
+
+def testLockReadAnonLocku(t, env):
+    """test current state id processing by having LOCK, READ with the
+       anonymous stateid and LOCKU in a single compound
+
+    READ takes a stateid but returns none, so it must not change the
+    current stateid, and LOCKU gets the lock stateid that LOCK returned.
+
+    RFC 8881 section 16.2.3.1.2: "If an operation uses a stateid as an
+    argument but does not return a stateid, the current stateid MUST NOT
+    be changed."
+
+    FLAGS: currentstateid all
+    CODE: CSID11
+    """
+    sess1 = env.c1.new_client_session(env.testname(t))
+
+    res = create_file(sess1, env.testname(t))
+    check(res)
+    fh = res.resarray[-1].object
+    stateid = res.resarray[-2].stateid
+
+    open_to_lock_owner = open_to_lock_owner4(0, stateid, 0, lock_owner4(0, b"lock1"))
+    lock_owner = locker4(open_owner=open_to_lock_owner, new_lock_owner=True)
+    ops = [op.putfh(fh),
+           op.lock(READ_LT, False, 0, NFS4_UINT64_MAX, lock_owner),
+           op.read(env.stateid0, 0, 10),
+           op.locku(READ_LT, 0, current_stateid, 0, NFS4_UINT64_MAX)]
+    res = sess1.compound(ops)
+    check(res, NFS4_OK)
+    res = close_file(sess1, fh, stateid=stateid)
+    check(res)
+
+def testOpenSetattrAnonClose(t, env):
+    """test current state id processing by having OPEN, SETATTR with the
+       anonymous stateid and CLOSE in a single compound
+
+    SETATTR takes a stateid but returns none, so it must not change the
+    current stateid, and CLOSE gets the open stateid that OPEN returned.
+
+    RFC 8881 section 16.2.3.1.2: "If an operation uses a stateid as an
+    argument but does not return a stateid, the current stateid MUST NOT
+    be changed."
+
+    FLAGS: currentstateid all
+    CODE: CSID12
+    """
+    sess1 = env.c1.new_client_session(env.testname(t))
+
+    open_op = open_create_file_op(sess1, env.testname(t), open_create=OPEN4_CREATE)
+    res = sess1.compound(open_op +
+                         [op.setattr(env.stateid0, {FATTR4_SIZE: 0}),
+                          op.close(0, current_stateid)])
+    check(res, NFS4_OK)
diff --git a/nfs4.1/server41tests/st_destroy_clientid.py b/nfs4.1/server41tests/st_destroy_clientid.py
index b63352d..6380d01 100644
--- a/nfs4.1/server41tests/st_destroy_clientid.py
+++ b/nfs4.1/server41tests/st_destroy_clientid.py
@@ -1,6 +1,6 @@
 from .st_create_session import create_session
 from xdrdef.nfs4_const import *
-from .environment import check, fail
+from .environment import check, fail, create_file, open_file, close_file
 import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
@@ -97,3 +97,84 @@ def testDestroyCIDTwice(t, env):
 
     res = env.c1.compound([op.destroy_clientid(c.clientid)])
     check(res, NFS4ERR_STALE_CLIENTID)
+
+def _destroy_session_and_clientid(env, c, sess):
+    """Destroy the client's only session, then send DESTROY_CLIENTID alone"""
+    res = env.c1.compound([op.destroy_session(sess.sessionid)])
+    check(res)
+    del env.c1.sessions[sess.sessionid]
+    return env.c1.compound([op.destroy_clientid(c.clientid)])
+
+def testDestroyCIDWithOpen(t, env):
+    """ destroy a clientid that has no session but holds an open
+
+    RFC 8881 section 18.50.3: "If there are sessions (both idle and
+    non-idle), opens, locks, delegations, layouts, and/or wants
+    (Section 18.49) associated with the unexpired lease of the client
+    ID, the server MUST return NFS4ERR_CLIENTID_BUSY."
+
+    FLAGS: destroy_clientid all
+    CODE: DESCID9
+    """
+    c = env.c1.new_client(env.testname(t))
+    sess = c.create_session()
+    res = sess.compound([op.reclaim_complete(FALSE)])
+    check(res)
+    res = create_file(sess, env.testname(t))
+    check(res)
+    fh = res.resarray[-1].object
+    stateid = res.resarray[-2].stateid
+
+    res = _destroy_session_and_clientid(env, c, sess)
+    check(res, NFS4ERR_CLIENTID_BUSY,
+          "DESTROY_CLIENTID of a client ID that holds an open")
+
+    # Cleanup: close the file from a new session
+    sess = c.create_session()
+    res = close_file(sess, fh, stateid=stateid)
+    check(res)
+
+def testDestroyCIDWithDeleg(t, env):
+    """ destroy a clientid that has no session but holds a delegation
+
+    The client closes the file first, so it holds only the delegation.
+
+    RFC 8881 section 18.50.3: "If there are sessions (both idle and
+    non-idle), opens, locks, delegations, layouts, and/or wants
+    (Section 18.49) associated with the unexpired lease of the client
+    ID, the server MUST return NFS4ERR_CLIENTID_BUSY."
+
+    FLAGS: destroy_clientid deleg all
+    CODE: DESCID10
+    """
+    c = env.c1.new_client(env.testname(t))
+    sess = c.create_session()
+    res = sess.compound([op.reclaim_complete(FALSE)])
+    check(res)
+    access = OPEN4_SHARE_ACCESS_READ | OPEN4_SHARE_ACCESS_WANT_READ_DELEG
+    res = create_file(sess, env.testname(t), access=access)
+    check(res)
+    fh = res.resarray[-1].object
+    stateid = res.resarray[-2].stateid
+    deleg = res.resarray[-2].delegation
+    if deleg.delegation_type != OPEN_DELEGATE_READ:
+        res = close_file(sess, fh, stateid=stateid)
+        check(res)
+        res = open_file(sess, env.testname(t), access=access)
+        check(res)
+        stateid = res.resarray[-2].stateid
+        deleg = res.resarray[-2].delegation
+        if deleg.delegation_type != OPEN_DELEGATE_READ:
+            fail("Could not get a read delegation")
+    delegstateid = deleg.read.stateid
+    res = close_file(sess, fh, stateid=stateid)
+    check(res)
+
+    res = _destroy_session_and_clientid(env, c, sess)
+    check(res, NFS4ERR_CLIENTID_BUSY,
+          "DESTROY_CLIENTID of a client ID that holds a delegation")
+
+    # Cleanup: return the delegation from a new session
+    sess = c.create_session()
+    res = sess.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+    check(res)
diff --git a/nfs4.1/server41tests/st_reclaim_complete.py b/nfs4.1/server41tests/st_reclaim_complete.py
index 82f7a83..344537a 100644
--- a/nfs4.1/server41tests/st_reclaim_complete.py
+++ b/nfs4.1/server41tests/st_reclaim_complete.py
@@ -1,6 +1,9 @@
 from .st_create_session import create_session
 from xdrdef.nfs4_const import *
-from .environment import check, fail, open_file, create_file, create_confirm
+from .environment import check, fail, open_file, create_file, create_confirm, \
+    create_close
+from xdrdef.nfs4_type import locker4, lock_owner4, open_to_lock_owner4, \
+    open_owner4, openflag4, open_claim4
 import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
@@ -86,3 +89,61 @@ def testDoubleRECC(t, env):
     # RECLAIM_COMPLETE again
     res = sess.compound([op.reclaim_complete(FALSE)])
     check(res, NFS4ERR_COMPLETE_ALREADY)
+
+def testLockReclaimAfterRECC(t, env):
+    """A LOCK reclaim after RECLAIM_COMPLETE returns NFS4ERR_NO_GRACE
+
+    RFC 8881 section 18.51.3: "Once the client sends RECLAIM_COMPLETE,
+    the server will not allow the client to do subsequent reclaims of
+    locking state for that scope and, if these are attempted, will
+    return NFS4ERR_NO_GRACE."
+
+    FLAGS: reclaim_complete all
+    CODE: RECC5
+    """
+    name = env.testname(t)
+    c = env.c1.new_client(name)
+    sess = c.create_session()
+
+    res = sess.compound([op.reclaim_complete(FALSE)])
+    check(res)
+
+    fh, stateid = create_confirm(sess, b"owner_%s" % name)
+
+    otlo = open_to_lock_owner4(0, stateid, 0, lock_owner4(0, b"lock1"))
+    locker = locker4(open_owner=otlo, new_lock_owner=True)
+    res = sess.compound([op.putfh(fh),
+                         op.lock(WRITE_LT, True, 0, NFS4_UINT64_MAX, locker)])
+    check(res, NFS4ERR_NO_GRACE, "LOCK reclaim after RECLAIM_COMPLETE")
+
+    # Cleanup
+    res = sess.compound([op.putfh(fh), op.close(0, stateid)])
+    check(res)
+
+def testOpenClaimFHBeforeRECC(t, env):
+    """An OPEN with CLAIM_FH before RECLAIM_COMPLETE returns NFS4ERR_GRACE
+
+    RFC 8881 section 18.51.3: "If non-reclaim locking operations are
+    done before the RECLAIM_COMPLETE, an NFS4ERR_GRACE error will be
+    returned."
+
+    FLAGS: reclaim_complete all
+    CODE: RECC6
+    """
+    name = env.testname(t)
+    sess1 = env.c1.new_client_session(b"%s_1" % name)
+    fh = create_close(sess1, b"owner_%s" % name)
+
+    c2 = env.c1.new_client(b"%s_2" % name)
+    sess2 = c2.create_session()
+    open_op = op.open(0, OPEN4_SHARE_ACCESS_READ |
+                      OPEN4_SHARE_ACCESS_WANT_NO_DELEG,
+                      OPEN4_SHARE_DENY_NONE, open_owner4(0, b"owner2"),
+                      openflag4(OPEN4_NOCREATE), open_claim4(CLAIM_FH))
+    # pynfs takes the strictest reading.  RFC 8881 section 8.4.2.1 says
+    # "NFS4ERR_GRACE must always be returned to clients attempting a
+    # non-reclaim lock request before doing their own global
+    # RECLAIM_COMPLETE", but a server with no grace period is not clearly
+    # covered.  RECC3 makes the same assumption.
+    res = sess2.compound([op.putfh(fh), open_op])
+    check(res, NFS4ERR_GRACE, "OPEN with CLAIM_FH before RECLAIM_COMPLETE")
diff --git a/nfs4.1/server41tests/st_stateid.py b/nfs4.1/server41tests/st_stateid.py
new file mode 100644
index 0000000..2d4a561
--- /dev/null
+++ b/nfs4.1/server41tests/st_stateid.py
@@ -0,0 +1,259 @@
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import locker4, lock_owner4, open_to_lock_owner4
+from .environment import check, fail, create_file, open_file, close_file
+import nfs_ops
+op = nfs_ops.NFS4ops()
+
+# RFC 8881 section 8.2.4 lists the checks a server makes on a stateid.
+# Two of them are tested here:
+#
+#   "If the client ID in the table entry does not match the client ID
+#    associated with the current session, return NFS4ERR_BAD_STATEID."
+#
+#   "... when a stateid that doesn't represent byte-range locks is
+#    passed to the non-from_open case of LOCK or to LOCKU, or when a
+#    stateid that does not represent an open is passed to CLOSE or
+#    OPEN_DOWNGRADE.  In such cases, the server MUST return
+#    NFS4ERR_BAD_STATEID."
+
+def _open(sess, name, access=OPEN4_SHARE_ACCESS_BOTH):
+    """Create a file and return its filehandle and open stateid"""
+    res = create_file(sess, name, access=access)
+    check(res)
+    return res.resarray[-1].object, res.resarray[-2].stateid
+
+def _lock(sess, fh, open_stateid, locktype=WRITE_LT, owner=b"lock1"):
+    """Take a whole-file lock with a new lock-owner, return the lock stateid"""
+    otlo = open_to_lock_owner4(0, open_stateid, 0, lock_owner4(0, owner))
+    locker = locker4(open_owner=otlo, new_lock_owner=True)
+    res = sess.compound([op.putfh(fh),
+                         op.lock(locktype, False, 0, NFS4_UINT64_MAX, locker)])
+    check(res, msg="LOCK")
+    return res.resarray[-1].lock_stateid
+
+def _unlock(sess, fh, lock_stateid, locktype=WRITE_LT):
+    res = sess.compound([op.putfh(fh),
+                         op.locku(locktype, 0, lock_stateid,
+                                  0, NFS4_UINT64_MAX)])
+    check(res, msg="LOCKU")
+    return res.resarray[-1].lock_stateid
+
+def testCloseLockStateid(t, env):
+    """CLOSE with a lock stateid returns NFS4ERR_BAD_STATEID
+
+    The open stays in place: a CLOSE with the open stateid then succeeds.
+    RFC 8881 section 8.2.4: "... when a stateid that does not represent an
+    open is passed to CLOSE or OPEN_DOWNGRADE.  In such cases, the server
+    MUST return NFS4ERR_BAD_STATEID."
+
+    FLAGS: close stateid all
+    CODE: STID1
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    fh, stateid = _open(sess, env.testname(t))
+    lock_stateid = _lock(sess, fh, stateid)
+    lock_stateid = _unlock(sess, fh, lock_stateid)
+
+    res = close_file(sess, fh, lock_stateid)
+    check(res, NFS4ERR_BAD_STATEID, "CLOSE with a lock stateid")
+
+    res = close_file(sess, fh, stateid)
+    check(res, msg="CLOSE with the open stateid after CLOSE with a lock stateid")
+
+def testCloseDelegStateid(t, env):
+    """CLOSE with a delegation stateid returns NFS4ERR_BAD_STATEID
+
+    RFC 8881 section 8.2.4: "... when a stateid that does not represent an
+    open is passed to CLOSE or OPEN_DOWNGRADE.  In such cases, the server
+    MUST return NFS4ERR_BAD_STATEID."
+
+    FLAGS: close stateid deleg all
+    CODE: STID2
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    access = OPEN4_SHARE_ACCESS_READ | OPEN4_SHARE_ACCESS_WANT_READ_DELEG
+    res = create_file(sess, env.testname(t), access=access)
+    check(res)
+    fh = res.resarray[-1].object
+    stateid = res.resarray[-2].stateid
+    deleg = res.resarray[-2].delegation
+    if deleg.delegation_type != OPEN_DELEGATE_READ:
+        res = open_file(sess, env.testname(t), access=access)
+        check(res)
+        stateid = res.resarray[-2].stateid
+        deleg = res.resarray[-2].delegation
+        if deleg.delegation_type != OPEN_DELEGATE_READ:
+            fail("Could not get a read delegation")
+    delegstateid = deleg.read.stateid
+
+    res = close_file(sess, fh, delegstateid)
+    check(res, NFS4ERR_BAD_STATEID, "CLOSE with a delegation stateid")
+
+    res = close_file(sess, fh, stateid)
+    check(res)
+    res = sess.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+    check(res)
+
+def testOpenDowngradeLockStateid(t, env):
+    """OPEN_DOWNGRADE with a lock stateid returns NFS4ERR_BAD_STATEID
+
+    RFC 8881 section 8.2.4: "... when a stateid that does not represent an
+    open is passed to CLOSE or OPEN_DOWNGRADE.  In such cases, the server
+    MUST return NFS4ERR_BAD_STATEID."
+
+    FLAGS: opendowngrade stateid all
+    CODE: STID3
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    fh, stateid = _open(sess, env.testname(t))
+    lock_stateid = _lock(sess, fh, stateid)
+    lock_stateid = _unlock(sess, fh, lock_stateid)
+
+    res = sess.compound([op.putfh(fh),
+                         op.open_downgrade(lock_stateid, 0,
+                                           OPEN4_SHARE_ACCESS_READ,
+                                           OPEN4_SHARE_DENY_NONE)])
+    check(res, NFS4ERR_BAD_STATEID, "OPEN_DOWNGRADE with a lock stateid")
+
+    res = close_file(sess, fh, stateid)
+    check(res)
+
+def testLockuOpenStateid(t, env):
+    """LOCKU with an open stateid returns NFS4ERR_BAD_STATEID
+
+    The lock stays held: LOCKT from another lock-owner is denied.
+    RFC 8881 section 8.2.4: "... when a stateid that doesn't represent
+    byte-range locks is passed to the non-from_open case of LOCK or to
+    LOCKU ...  In such cases, the server MUST return
+    NFS4ERR_BAD_STATEID."
+
+    FLAGS: locku stateid all
+    CODE: STID4
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    fh, stateid = _open(sess, env.testname(t))
+    lock_stateid = _lock(sess, fh, stateid)
+
+    res = sess.compound([op.putfh(fh),
+                         op.locku(WRITE_LT, 0, stateid, 0, NFS4_UINT64_MAX)])
+    check(res, NFS4ERR_BAD_STATEID, "LOCKU with an open stateid")
+
+    res = sess.compound([op.putfh(fh),
+                         op.lockt(WRITE_LT, 0, NFS4_UINT64_MAX,
+                                  lock_owner4(0, b"lock2"))])
+    check(res, NFS4ERR_DENIED, "LOCKT after LOCKU with an open stateid")
+
+    _unlock(sess, fh, lock_stateid)
+    res = close_file(sess, fh, stateid)
+    check(res)
+
+def testCloseOtherClient(t, env):
+    """CLOSE with another client's open stateid returns NFS4ERR_BAD_STATEID
+
+    The open stays in place: its owner can then close it.
+    RFC 8881 section 8.2.4: "If the client ID in the table entry does not
+    match the client ID associated with the current session, return
+    NFS4ERR_BAD_STATEID."
+
+    FLAGS: close stateid all
+    CODE: STID5
+    """
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    fh, stateid = _open(sess1, env.testname(t))
+
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 gives a
+    # way to validate a stateid ("could be used") and does not say that a
+    # stateid of another client MUST get NFS4ERR_BAD_STATEID.
+    res = close_file(sess2, fh, stateid)
+    check(res, NFS4ERR_BAD_STATEID, "CLOSE with another client's open stateid")
+
+    res = close_file(sess1, fh, stateid)
+    check(res, msg="CLOSE by the open's owner")
+
+def testLockuOtherClient(t, env):
+    """LOCKU with another client's lock stateid returns NFS4ERR_BAD_STATEID
+
+    The lock stays held: LOCKT from the second client is denied.
+    RFC 8881 section 8.2.4: "If the client ID in the table entry does not
+    match the client ID associated with the current session, return
+    NFS4ERR_BAD_STATEID."
+
+    FLAGS: locku stateid all
+    CODE: STID6
+    """
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    fh, stateid = _open(sess1, env.testname(t))
+    lock_stateid = _lock(sess1, fh, stateid)
+
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 gives a
+    # way to validate a stateid ("could be used") and does not say that a
+    # stateid of another client MUST get NFS4ERR_BAD_STATEID.
+    res = sess2.compound([op.putfh(fh),
+                          op.locku(WRITE_LT, 0, lock_stateid,
+                                   0, NFS4_UINT64_MAX)])
+    check(res, NFS4ERR_BAD_STATEID, "LOCKU with another client's lock stateid")
+
+    res = sess2.compound([op.putfh(fh),
+                          op.lockt(WRITE_LT, 0, NFS4_UINT64_MAX,
+                                   lock_owner4(0, b"lock2"))])
+    check(res, NFS4ERR_DENIED, "LOCKT after another client's LOCKU")
+
+    _unlock(sess1, fh, lock_stateid)
+    res = close_file(sess1, fh, stateid)
+    check(res)
+
+def testFreeStateidOtherClient(t, env):
+    """FREE_STATEID of another client's lock stateid returns NFS4ERR_BAD_STATEID
+
+    RFC 8881 section 8.2.4: "If the client ID in the table entry does not
+    match the client ID associated with the current session, return
+    NFS4ERR_BAD_STATEID."
+
+    FLAGS: free_stateid stateid all
+    CODE: STID7
+    """
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    fh, stateid = _open(sess1, env.testname(t))
+    lock_stateid = _lock(sess1, fh, stateid)
+    lock_stateid = _unlock(sess1, fh, lock_stateid)
+
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 gives a
+    # way to validate a stateid ("could be used") and does not say that a
+    # stateid of another client MUST get NFS4ERR_BAD_STATEID.
+    res = sess2.compound([op.free_stateid(lock_stateid)])
+    check(res, NFS4ERR_BAD_STATEID,
+          "FREE_STATEID of another client's lock stateid")
+
+    res = sess1.compound([op.free_stateid(lock_stateid)])
+    check(res, msg="FREE_STATEID by the lock stateid's owner")
+    res = close_file(sess1, fh, stateid)
+    check(res)
+
+def testTestStateidOtherClient(t, env):
+    """TEST_STATEID of another client's open stateid reports NFS4ERR_BAD_STATEID
+
+    RFC 8881 section 18.48.3: "All stateids are interpreted as being
+    associated with the client for the current session."
+
+    FLAGS: test_stateid stateid all
+    CODE: STID8
+    """
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    fh, stateid = _open(sess1, env.testname(t))
+
+    res = sess2.compound([op.test_stateid([stateid])])
+    check(res)
+    stat = res.resarray[-1].tsr_status_codes[0]
+    # pynfs takes the strictest reading.  Section 18.48.3 ties a stateid
+    # to the client of the session, but section 8.2.4 only says a server
+    # "could" validate that, so NFS4ERR_BAD_STATEID is not stated.
+    if stat != NFS4ERR_BAD_STATEID:
+        fail("TEST_STATEID of another client's open stateid returned %s, "
+             "expected NFS4ERR_BAD_STATEID" % nfsstat4[stat])
+
+    res = close_file(sess1, fh, stateid)
+    check(res)
-- 
2.54.0 (Apple Git-157)

