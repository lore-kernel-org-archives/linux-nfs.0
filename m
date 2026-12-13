Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199713;
	b=IKU6Jwbn4Sd8EMRnXDsgkAgNdNjrZaEzg/yqwdTnMFzI97860NOeT61D7ubl7P/kw3jr
	 CuIMVTIskqtTKJoj8dJksUP/VTA4IOaEhe0lAsgVEYYaS326U7giYdlbzOyiF12IdLPlg
	 b+lsjpo5mcaKzlkbPUQglDtvbJIMvzjklUViQrL5g1iRntad6p0foBLhrqj1Mo57QzWMm
	 u1zEAFDd6Kk1pPVd7NxgWjhrNxz+LvItuniHzxmCPvIyuZWhkWJAsoV1X9/0KvcK5qw1s
	 +10Vyj0bZh1uVVAHr4lzWOWWPeGqh2Kz0vBsZyPlYZhyPd1ZoeH0Mg0SSaQsOgQehrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xk6sOQO+FSjVr+C098zlfm3bkwKFAM7i2vM1fzINH5s=;
	b=h9uloiQrBstrqeTnd+Fr6JX3gCPNIhjv35uugVufRHQwaqiPyP8yeKPmczsDmqWxNXxp
	 9n51qSJX28NXuiidi5NjlY7ddJdM8e8L6bslm0LaLJJg6AQiXPFVIw62FxSBjhqLYTz9W
	 QbXS0gjsFq/9IjJGOfI8dntGLAB6T2bdd/+u81M/DfJiKRcH5pVfiVKE6+epalkc9IB39
	 c5Xe8clxofqQji4zSdVHmqUgii4NHy3A6K47hJ31+VE1UuH6ul5mExN7KSXzl7ZIo4xo7
	 dTB3fka7h1Daxjfm7NWhAjhKEQ3nG2VDHKm4EsUJ61x97D2fIUcrN02U4MlR9/1La6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmVk0dyR;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69526606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmVk0dyR
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso1128510eec.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199713; x=1797804513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xk6sOQO+FSjVr+C098zlfm3bkwKFAM7i2vM1fzINH5s=;
        b=NmVk0dyRoEibGhgaVWm1nLbcvpH+GDXG3uI7699MoM0dmBz8qKDeG/4/rF23wvCxTJ
         y4HpO3ys4hBEE3bMHz4UOmoVPGfRsWVH/xlkO9QZYaef9bqL5szFP9ndC0lO5Prwd+Jy
         2MgRklJqSaRyIp/NsfiLNZqk2qjN2OfqtJb4VwMwEd4oeORf98PBbFcL85Ja8tDZezdv
         T3OtFZEZ3Src/4uJ+U4bD4INlxu3Wm1fo1jx9mOrenEAKJ1uFP8tsDxqW8jGUpwUlvSz
         ftP+fcbYXxJlcJwc6kV1cU9ndsKIDmBHCrtE9rEI9e9xc0tM8gK+NnZl1iOp8gdytU7Q
         6QeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199713; x=1797804513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xk6sOQO+FSjVr+C098zlfm3bkwKFAM7i2vM1fzINH5s=;
        b=srpNfVQPvDczWwcpkzT7jHk4xdVpfQr8D4dOZj5W6Jh6S/SrAEtIUNrb+NcQ93zuRQ
         Hd+/w+z0/mACw2SfNV8zWg8d8+5kMC9XNvKbp9dNK+3sTckOQ4hi26Knhbr/wQ/cCUzE
         3nonuM/b3GczbxAlpcGosu6Ac5GT2SpEe7mganbuxQuj5a+Cdz2iyOFw0tMon9rMzDLE
         vs5cH57D02nWeN9lMEIY3/KK3WjQh/9xwHAvyV4zMMv6k7jHQwxmf0L9C6ffQ7n3xMLh
         bGxJGkmjDFAH6ZDFb2dVltzL7GjTky4GMeRMYXtaEkplqJM3WIgX3+PJrJQGPyRMIKQ1
         mXOw==
X-Gm-Message-State: APuU4Z8Kznzp4pr5PFJxhoiaeHmulluR8NF77pXckGqbI9vFVHnQGcfx
	NC7JA0btKU3dX/QWTj+CBHRaquSGv5OuA4fOPk8N6i3Q2V6TR53jeXY3
X-Gm-Gg: AZFdTZfGyqiSqgtNXQMN1gq4er7rL4K6sXx3oWZ/tO/zalJK1aVPe4uaXKO+SeO9X6O
	FYUyOkDOkXuVSIoMxrxiYCE8jhztHIqIIJst3g6buhp2nciG2a1bHqEgoaTcJl9EsGLpfP/EX2A
	wToMyC7mMgrybe0TkhsnccEGj9svnaCW5/XnVRvTKlQgEVc/kXTa6R7UnRu1ZkLwEOr1E3/q6QP
	FpJN/JmfiFg73rYehiL1I9mHb2UGoAFhbhh8nPGYqfOKwkJKrdowK/RX20Ym3wvRqSPMJkvpFeE
	eqKlVQKpzDIVWs+8Xk142c/ZsYjwBfz6kutpM8Muppes1JibWxsGYicJMDIOEx18WDHLqPBr5r1
	RSYqmU4IBbX4P3YAxvK/wFsuTlVD6rRhQlYMdD0t/buZusJ3BpxlgkgPjKx7h0sIgeTfk6dgtoj
	sHUeKwjeQ/nMZP2VxVXljHEw1k30JsJ4Kv4amgrKzTLjKgeUer/D6R42DWlNa9ViD4USTXKSNHt
	l6vnnvUZklx/CVKNzK2sQaQ2y7z8O9dVy0SbTHgTay7qkLGXIsBlmgALMR+5cWQG8aHx0B+DN8j
	6m0pQ2UhiSiIjZVNxaKaEp5mlOcoMfTXNyPyFhL3xt5g/l8j4Wo3rNVKyVN2dSFNqBdjuBH6Tsi
	mM3r7iNGBVpfFAxEhDkCQ5qvu8FNw4Os5NHNBW1iQoBIUCs8KdzIqzydQZpbO/NsnfgWu2jaqIK
	BvYsHP5W4Kx6ot3Q==
X-Received: by 2002:a05:701b:428b:20b0:1b5:9f79:cbf5 with SMTP id a92af1059eb24-1b6253732bbmr3270557c88.35.1797199712326;
        Sun, 13 Dec 2026 14:08:32 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:32 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 10/12] server41tests: port the reboot tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:35 +0800
Message-ID: <20261213220737.5175-11-evan.champion31@gmail.com>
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

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/st_reboot.py | 312 ++++++++++++++++++++++++++++++
 1 file changed, 312 insertions(+)

diff --git a/nfs4.1/server41tests/st_reboot.py b/nfs4.1/server41tests/st_reboot.py
index 722f05e..cab9260 100644
--- a/nfs4.1/server41tests/st_reboot.py
+++ b/nfs4.1/server41tests/st_reboot.py
@@ -8,6 +8,7 @@ import logging
 import nfs_ops
 op = nfs_ops.NFS4ops()
 from rpc.rpc import RPCTimeout
+from .compat40 import ported40
 
 # NOTE - reboot tests are NOT part of the standard test suite
 
@@ -325,3 +326,314 @@ def testRebootWithLateReclaim(t, env):
             close_file(sess, fh[i], stateid[i])
     finally:
         env.sleep(lease_time + 5, "Waiting for grace period to end")
+
+# Tests ported from nfs4.0/servertests/st_reboot.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+#
+# Changes for NFSv4.1 (RFC 8881):
+# - A restarted server has no sessions, so a request on a session from
+#   before the restart gets NFS4ERR_BADSESSION from SEQUENCE, where 4.0
+#   got NFS4ERR_STALE_CLIENTID (section 8.4.2).  The 4.0 RENEW checks
+#   become a bare SEQUENCE, because RENEW MUST NOT be implemented
+#   (section 8.8).  A server may also return NFS4ERR_DEADSESSION for such
+#   a session (section 8.4.2), so the tests accept both errors.
+# - compat40's init_connection() sends RECLAIM_COMPLETE, after which the
+#   server returns NFS4ERR_NO_GRACE to reclaims (section 18.51.3).  A
+#   client that reclaims after the restart uses _reclaim_connection()
+#   instead, with the client owner it had before the restart.
+# - _waitForReboot40() reconnects after the restart, as _waitForReboot()
+#   does, and reads the new lease time over a new session.
+
+def _waitForReboot40(c, env):
+    """Wait for server to reboot.
+
+    Returns an estimate of how long grace period will last.
+    """
+    oldleasetime = c.getLeaseTime()
+    env.serverhelper(b"reboot")
+    # Wait until the server is back up.  connect() blocks until the
+    # server answers.  Drop the cached sessions and client IDs, which the
+    # restart destroyed.
+    nc = c.c # the NFSv4.1 client under compat40
+    nc.c1 = nc.connect(nc.server_address)
+    nc.sessions = {}
+    nc.clients = {}
+    sess = nc.new_client_session(c.id + b"_lease")
+    newleasetime = _getleasetime(sess)
+    return 5 + max(oldleasetime, newleasetime)
+
+def _reclaim_connection(c, id=None):
+    """compat40's init_connection() without RECLAIM_COMPLETE, so the client
+    can reclaim (RFC 8881 section 18.51.3)"""
+    if id is None:
+        id = c.id
+    client = c.c.new_client(id, verf=c.verifier, cred=c.cred)
+    c.sess = client.create_session()
+    c.clientid = client.clientid
+    return c.clientid, None
+
+def _get_deleg(t, c, path, funct=None, response=NFS4_OK, write=False,
+               deny=OPEN4_SHARE_DENY_NONE):
+    """_get_deleg() from nfs4.0/servertests/st_delegation.py, without the
+    4.0 callback server: NFSv4.1 delegations use the session back channel"""
+    time.sleep(0.5) # Give server time to check callback path
+    # Unlike the 4.0 original, ask for delegations.  compat40 adds
+    # OPEN4_SHARE_ACCESS_WANT_NO_DELEG to every OPEN unless want_deleg is
+    # set (RFC 8881 section 18.16.3).  The flag stays off for the later
+    # CLAIM_PREVIOUS reclaim OPEN on the same client.
+    c.want_deleg = True
+    if write:
+        access = OPEN4_SHARE_ACCESS_WRITE
+        deleg = OPEN_DELEGATE_WRITE
+        name = "write delegation"
+    else:
+        access = OPEN4_SHARE_ACCESS_READ
+        deleg = OPEN_DELEGATE_READ
+        name = "read delegation"
+    # Create the file
+    res = c.create_file(t.word(), path, access=access, deny=deny,
+                        attrs={FATTR4_MODE: 0o666})
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    # Check for delegation
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    if deleg_info.delegation_type == deleg:
+        return deleg_info, fh, stateid
+
+    # Try opening the file again
+    res = c.open_file(t.word(), path, access=access, deny=deny)
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    if deleg_info.delegation_type != deleg:
+        t.pass_warn("Could not get %s" % name)
+    return deleg_info, fh, stateid
+
+@ported40
+def testManyClaims(t, env):
+    """REBOOT test
+
+    FLAGS: reboot ported40
+    XDEPEND: MKDIR MKFILE
+    CODE: REBT2
+    """
+    c = env.c1
+    clientcount = 5
+    pid = str(os.getpid()).encode()
+    basedir = c.homedir + [t.word()]
+    res = c.create_obj(basedir)
+    check(res, msg="Creating test directory %s" % t.word())
+    # Make lots of client ids
+    fhdict = {}
+    idlist = [b'pynfs%s%06i' % (pid, x) for x in range(clientcount)]
+    badids = [b'badpynfs%s%06i' % (pid, x) for x in range(clientcount)]
+    for id in idlist:
+        c.init_connection(id)
+        fh, stateid = c.create_confirm(t.word(), basedir + [id])
+        fhdict[id] = fh
+    sleeptime = _waitForReboot40(c, env)
+    try:
+        # Lots of reclaims
+        badfh = fhdict[idlist[-1]]
+        for goodid, badid in zip(idlist, badids):
+            _reclaim_connection(c, goodid)
+            res = c.open_file(t.word(), fhdict[goodid],
+                              claim_type=CLAIM_PREVIOUS,
+                              deleg_type=OPEN_DELEGATE_NONE)
+            check(res, msg="Reclaim with valid clientid %s" % goodid)
+            _reclaim_connection(c, badid)
+            res = c.open_file(t.word(), badfh, claim_type=CLAIM_PREVIOUS,
+                              deleg_type=OPEN_DELEGATE_NONE)
+            check(res, [NFS4ERR_NO_GRACE, NFS4ERR_RECLAIM_BAD],
+                      "Reclaim with bad clientid %s" % badid)
+    finally:
+        env.sleep(sleeptime, "Waiting for grace period to end")
+
+@ported40
+def testRebootWait(t, env):
+    """REBOOT with late CLAIM_PREVIOUS should return NFS4ERR_NO_GRACE
+
+    FLAGS: reboot ported40
+    XDEPEND: MKFILE
+    CODE: REBT3
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    sleeptime = _waitForReboot40(c, env)
+    try:
+        env.sleep(sleeptime/2, "Waiting till halfway through grace period")
+        res = c.open_file(t.word(), fh, claim_type=CLAIM_PREVIOUS,
+                       deleg_type=OPEN_DELEGATE_NONE)
+        check(res, [NFS4ERR_BADSESSION, NFS4ERR_DEADSESSION],
+              "Reclaim using old session")
+        _reclaim_connection(c)
+    finally:
+        env.sleep(sleeptime/2 + 1, "Waiting for grace period to end")
+    res = c.open_file(t.word(), fh, claim_type=CLAIM_PREVIOUS,
+                      deleg_type=OPEN_DELEGATE_NONE)
+    check(res, NFS4ERR_NO_GRACE, "Reclaim after grace period has expired")
+
+@ported40
+def testEdge1(t, env):
+    """REBOOT with first edge condition from RFC 3530
+
+    FLAGS: reboot ported40
+    XDEPEND: MKFILE
+    CODE: REBT5-40
+    """
+    c1 = env.c1
+    c1.init_connection()
+    # Client 1: lock file
+    fh1, stateid1 = c1.create_confirm(t.word(), attrs={FATTR4_MODE:0o666},
+                                      access=OPEN4_SHARE_ACCESS_BOTH,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c1.lock_file(t.word(), fh1, stateid1)
+    check(res1, msg="Client 1 locking file")
+    # Let lease expire
+    sleeptime = c1.getLeaseTime() * 3 // 2
+    env.sleep(sleeptime, "Waiting for lock lease to expire")
+    # Client 2: come in and grab lock
+    c2 = env.c2
+    c2.init_connection()
+    fh2, stateid2 = c2.open_confirm(t.word(),
+                                    access=OPEN4_SHARE_ACCESS_BOTH,
+                                    deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c2.lock_file(t.word(), fh2, stateid2)
+    check(res2, msg="Client 2 grabbing lock from expired client 1")
+    # Client2: now unlock and release the file
+    res2 = c2.unlock_file(1, fh2, res2.lockid)
+    check(res2, msg="Client 2 releasing lock")
+    res2 = c2.close_file(t.word(), fh2, stateid2)
+    check(res2, msg="Client 2 closing file")
+    # Server reboots
+    sleeptime = _waitForReboot40(c2, env)
+    try:
+        # Client 1: Reclaim lock (should not work, since #2 has interfered)
+        res1 = c1.compound([])
+        check(res1, [NFS4ERR_BADSESSION, NFS4ERR_DEADSESSION],
+              "SEQUENCE after reboot")
+        _reclaim_connection(c1)
+        res1 = c1.open_file(t.word(), fh1, claim_type=CLAIM_PREVIOUS,
+                            deleg_type=OPEN_DELEGATE_NONE)
+        check(res1, [NFS4ERR_NO_GRACE, NFS4ERR_RECLAIM_BAD],
+              "Reclaim lock that has been interfered with")
+    finally:
+        env.sleep(sleeptime, "Waiting for grace period to end")
+
+@ported40
+def testEdge2(t, env):
+    """REBOOT with second edge condition from RFC 3530
+
+    FLAGS: reboot ported40
+    XDEPEND: MKFILE
+    CODE: REBT6
+    """
+    c1 = env.c1
+    c1.init_connection()
+    # Client 1: lock file
+    fh1, stateid1 = c1.create_confirm(t.word(), attrs={FATTR4_MODE:0o666},
+                                      access=OPEN4_SHARE_ACCESS_BOTH,
+                                      deny=OPEN4_SHARE_DENY_NONE)
+    res1 = c1.lock_file(t.word(), fh1, stateid1)
+    check(res1, msg="Client 1 locking file")
+    # Server reboots
+    sleeptime = _waitForReboot40(c1, env)
+    # Let grace period expire
+    env.sleep(sleeptime, "Waiting for grace period to end")
+    # Client 2: come in and grab lock
+    c2 = env.c2
+    c2.init_connection()
+    fh2, stateid2 = c2.open_confirm(t.word(),
+                                    access=OPEN4_SHARE_ACCESS_BOTH,
+                                    deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c2.lock_file(t.word(), fh2, stateid2)
+    check(res2, msg="Client 2 grabbing lock from expired client 1")
+    # Client2: now unlock and release the file
+    res2 = c2.unlock_file(1, fh2, res2.lockid)
+    check(res2, msg="Client 2 releasing lock")
+    res2 = c2.close_file(t.word(), fh2, stateid2)
+    check(res2, msg="Client 2 closing file")
+    # Server reboots
+    sleeptime = _waitForReboot40(c2, env)
+    try:
+        # Client 1: Reclaim lock (should not work, since #2 has interfered)
+        res1 = c1.compound([])
+        check(res1, [NFS4ERR_BADSESSION, NFS4ERR_DEADSESSION],
+              "SEQUENCE after reboot")
+        _reclaim_connection(c1)
+        res1 = c1.open_file(t.word(), fh1, claim_type=CLAIM_PREVIOUS,
+                            deleg_type=OPEN_DELEGATE_NONE)
+        check(res1, [NFS4ERR_NO_GRACE, NFS4ERR_RECLAIM_BAD],
+              "Reclaim lock that has been interfered with")
+    finally:
+        env.sleep(sleeptime, "Waiting for grace period to end")
+
+@ported40
+def testRootSquash(t, env):
+    """REBOOT root squash does not work after grace ends?
+
+    FLAGS: reboot ported40
+    XDEPEND: MKFILE MKDIR
+    CODE: REBT7
+    """
+    # Note this assumes we can legally use uid 0...either we are using
+    # a secure port or an insecure server
+    if env.opts.security != 'sys' or env.opts.uid != 0:
+        t.fail_support("Test only works run as root with AUTH_SYS")
+    c = env.c1
+    c.init_connection()
+    c.maketree([t.word()])
+
+    # See if we are using root squashing
+    oldowner = c.do_getattr(FATTR4_OWNER, c.homedir + [t.word()])
+    oldname = oldowner.split(b'@')[0]
+    if oldname == b'root':
+        t.fail_support("No root squashing detected")
+    print("Detected root squashing: root -> %s" % oldname)
+
+    # Wait for grace period to have *just* expired
+    _waitForReboot40(c, env)
+    c.init_connection()
+    while 1:
+        res = c.create_file(t.word(), c.homedir + [t.word(), b'file'])
+        check(res, [NFS4_OK, NFS4ERR_GRACE], "Creating file")
+        if res.status == NFS4ERR_GRACE:
+            env.sleep(1, "Waiting for grace period to *just* finish")
+        else:
+            break
+    fh, stateid = c.confirm(t.word(), res)
+    newowner = c.do_getattr(FATTR4_OWNER, fh)
+    if newowner != oldowner:
+        t.fail("Before reboot, root->%s.  After reboot, root->%s." %
+               (oldowner, newowner))
+
+@ported40
+def testValidDeleg(t, env):
+    """REBOOT with read delegation and reclaim it
+
+    FLAGS: reboot delegations ported40
+    XDEPEND: MKFILE
+    CODE: REBT8
+    """
+    c = env.c1
+    id = b'pynfs%i_%s' % (os.getpid(), t.word())
+    c.init_connection(id, cb_ident=0)
+    deleg_info, fh, stateid =_get_deleg(t, c, c.homedir + [t.word()],
+                                        None, NFS4_OK)
+    sleeptime = _waitForReboot40(c, env)
+    try:
+        res = c.open_file(t.word(), fh, claim_type=CLAIM_PREVIOUS,
+                          deleg_type=OPEN_DELEGATE_NONE)
+        check(res, [NFS4ERR_BADSESSION, NFS4ERR_DEADSESSION],
+              "Reclaim using old session")
+        _reclaim_connection(c, id)
+        res = c.open_file(t.word(), fh, claim_type=CLAIM_PREVIOUS,
+                       deleg_type=OPEN_DELEGATE_READ)
+        check(res, msg="Reclaim using newly created clientid")
+        deleg_info = res.resarray[-2].switch.switch.delegation
+        if deleg_info.delegation_type != OPEN_DELEGATE_READ:
+            t.fail("Could not reclaim read delegation")
+    finally:
+        env.sleep(sleeptime, "Waiting for grace period to end")
-- 
2.54.0 (Apple Git-157)

