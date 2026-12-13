Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199691;
	b=Fu4KUz6KQstftIiqhfRGKRhejXD+QIfZ3Vxy+wbmkdmu43rxG2YhwBMdNYqahU2Ysnz2
	 teqnlJbE7ojQYk/mElEKah2vJIBJg82Z+KMEBzvLtEI+V6Ser7D0jIp5p8YzHyhDv6+lG
	 LZ0ykUwfcT5HBBnOlH5GLCK5CpKCw7uNYaMiC30WXs5TXJMeG3zkVQNP7UpzoAmO6JfBo
	 YAOT3TwWnMAG95CdPqIJfusKsbKw5lbCYT7YbPArSD8fLt9hze08wKZ44ljqYBXKKYlVY
	 CQ31EA7CqAEDPxNRaRUhn9TE7qNBAxoubISrEfOt6h2RYTpPbS/TsuIlWgr2Mjh/hZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IG3FVQg7idU75K0smPuAZYlu5H58r7UdkIaqhveVPgY=;
	b=fNU6dC8hilo2fj8Uml7atquNu6N+8NUpXGnlj+usSrxA8lNhVVXihjbpjbhE0ShOzLz+
	 iGm87G4UsU+f7cS8uT5XY0TifFF2aVl29DWUTLmTpFL9Di4g4CxgLHfQ44Zmbrdvjsd98
	 a8zzW5XjVAmpRO0LXvcizgdq37nq239K7lRtCvgs6L1Fcr/fgiDpHg2yRe+kIHRNTYujc
	 J/ZyPjTCUiLahVt4GfsUwJINOF9tT5frp6V/D3yq2VochO+BHITxt8sFzI9hx8MknDohJ
	 CkxmIDXb6fcJGesGfUjOLSYe8tNBLNiudpJrwPf6w9zFQ7Jz4q55foa/FWQifqyzV6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUaMq+dV;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E06D606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E06D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUaMq+dV
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso595623c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199689; x=1797804489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG3FVQg7idU75K0smPuAZYlu5H58r7UdkIaqhveVPgY=;
        b=HUaMq+dV77rGSaodLlZcl3vmCH9TQUOjxe6h6q8t3WwDPfCClCyfMpkAoi6PRnlEnK
         wr3UbWJ5+0k+HSTGr0oSdg26foY3Z6Bk5HhsfHJwBp18eSJPe46uShGHEJMEVkAtc9lB
         6BnBxTtersPyEqJe5ErdiKF1gTe48S6x8wcDhIjiiosRxXPYpp1Quzfs6Eeb0tEu7QyB
         wWpRoI0NLH9m4fCbbfM0FdV0uaPDRP6NNonURriiwcQXMOqH7HXxOGsf3WBt2AcKPK/i
         Tle7gFVl+SocFEKS4Xl4HoDRiMn9iZEtymUx9sZtR1RwWc5t8gX4VU9pQVVnaXKmBI2d
         52bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199689; x=1797804489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IG3FVQg7idU75K0smPuAZYlu5H58r7UdkIaqhveVPgY=;
        b=CtKjw7uFmIdwLGcDuC3i7cXWhwCwJ986TtyBCAoD8pOL8txNCo6l1Gtp6q7SmmH2n9
         CNK8F2/6/OqgMgDn408Z7z+cVr0WPf52GIMYQPO+uPqNTxemnoSz8h5raGOlCgrQO63g
         Ra7p8TpCuKPqpppjoIUqXuLpff/8F9bYpoaxXhY74zOVk3fq3w6CA7lHRw0N4J6DIqUN
         hfApKaYeXdshFzjQjLZKcc3zihtU8qujuw/eUfIA6Ar6ISkV0esjSZvQ5aswtoBRviMz
         WA9H8cI5KAqHmbkt1Z+e8luk6TXw4Jj50t3MKrYrLhiDelGcF0Etm3ZlSaPLeo3C/Bng
         DYSw==
X-Gm-Message-State: APuU4Z9XcguMaKk4VmDMYB28ywhoz7tNj+nlu8cV6Wc4tkVhzGhoySTW
	DIPsLba6PViVHFUSWOqWGLhKc+tmR2Ndp7YEiBESz//aPa0VTSYFA69i
X-Gm-Gg: AZFdTZfLT6YomVDzA0Hz9qfaQBHgvgf6wneAO1f8zOIYaFYsZ9BvSTPzFwvYXPvtdg2
	7vUHrAlctrQN2eDmfO2Qejy3hRoagJDtBA/j3M1Wq5YPRXwM/SbjUkd//sQlK8b3c8mxgDoT1Uq
	IF28gBc9vcOJvplNRxc2zFwu5EJNCPtanwS5wYwusRNs0gq2Bq34Pme7ySVogqM0K/KmN5Kv/U4
	uGN4ETAfbTGR8AmRQFVBGuQ7eoSRPy8XTrEUbrYvWNaYCtfTpSZP9dc5BIlmoxKoR+US1/ZnHf5
	53QWzrhcbqZmP38BtpakWtke3ujL41SJNZXGv//bNFONg6D87zkQDKmgeKfcquuwS6a5p5HVLuc
	7c19RMpWHq6B/OHk1QvPB5LbaYxw1B4leW6AW0IhMBSEdkNCnTSM6kSs49Z3k3cdKoGWtkkSm7d
	yBvx4wvaNCII4Lu5fuPRlk4ikge+6/ic7nrh1gVlfjl0SnEw7hEHaJRHjH+ZfdUMRNBfodcIb0t
	7vG80zcZx8AFPgTf51pH1nd/t0lIbee5CQGo58IBuQewi2y7k2dzrAqAjcjL01pJpLoDFE34RhN
	RqDHFDHXLtn8AniUncUxbNqDrDKCTjL5y32g3ymf5Dkg1VmYZfFkuc3xlGAHqoWCvlgSsK2WfCY
	gU01wOJqNYd+9OS7xJKBk/k2qqH4DOMuJXCq8ivNrmK+euVt1mf5rokAG9zD1xp5AvCBZmQR/z2
	aRWDZuPc1whD7UfQ==
X-Received: by 2002:a05:7022:b15f:20b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1b621a3958bmr3738615c88.1.1797199688736;
        Sun, 13 Dec 2026 14:08:08 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:08 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 03/12] server41tests: port the attribute tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:28 +0800
Message-ID: <20261213220737.5175-4-evan.champion31@gmail.com>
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

Ports st_getattr.py, st_setattr.py, st_acl.py and st_access.py. Where the
4.1 error list differs from 4.0 (WRONG_TYPE for SETATTR of a size on a
non-regular object, the delegated time attributes) a comment says so.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py   |    4 +
 nfs4.1/server41tests/st_access.py  |  293 +++++
 nfs4.1/server41tests/st_acl.py     |   74 ++
 nfs4.1/server41tests/st_getattr.py |  802 ++++++++++++++
 nfs4.1/server41tests/st_setattr.py | 1615 ++++++++++++++++++++++++++++
 5 files changed, 2788 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_access.py
 create mode 100644 nfs4.1/server41tests/st_acl.py
 create mode 100644 nfs4.1/server41tests/st_getattr.py
 create mode 100644 nfs4.1/server41tests/st_setattr.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 98e35b5..e96297f 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -14,6 +14,10 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_verify.py",
            "st_nverify.py",
            "st_stateid.py",
+           "st_setattr.py",
+           "st_acl.py",
+           "st_access.py",
+           "st_getattr.py",
            "st_getdevicelist.py",
            "st_lookupp.py",
            "st_rename.py",
diff --git a/nfs4.1/server41tests/st_access.py b/nfs4.1/server41tests/st_access.py
new file mode 100644
index 0000000..42a5636
--- /dev/null
+++ b/nfs4.1/server41tests/st_access.py
@@ -0,0 +1,293 @@
+# Tests ported from nfs4.0/servertests/st_access.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+_maxval = ACCESS4_DELETE | ACCESS4_EXECUTE | ACCESS4_EXTEND | \
+          ACCESS4_LOOKUP | ACCESS4_MODIFY | ACCESS4_READ
+_valid_access_ops   = [x for x in range(_maxval + 1) if (x & _maxval)==x]
+_invalid_access_ops = [64, 65, 66, 127, 128, 129]
+
+def _try_all_combos(t, c, path, forbid=0):
+    baseops = c.use_obj(path)
+    for i in _valid_access_ops:
+        res = c.compound(baseops + [op.access(i)])
+        check(res)
+        supported = res.resarray[-1].switch.switch.supported
+        access = res.resarray[-1].switch.switch.access
+        # Must have "access" subset of "supported" subset of "i"
+        if supported & ~i:
+            t.fail("ACCESS4resok.supported = 0x%x "
+                   "is not a subset of requested 0x%x" % (supported, i))
+        if access & ~supported:
+            t.fail("ACCESS4resok.acces = 0x%x is not a subset of "
+                   "ACCESS4resok.supported = 0x%x" % (access, supported))
+        if supported & forbid:
+            t.fail("ACCESS4resok.supported = 0x%x "
+                   "contains not meaningful bits 0x%x" %
+                   (supported, supported & forbid))
+        if access & forbid:
+            t.fail("ACCESS4resok.access = 0x%x "
+                   "contains not meaningful bits 0x%x" %
+                   (access, forbid & access))
+
+def _try_read(c, path):
+    ops = c.use_obj(path)
+    ops += [op.access(ACCESS4_READ)]
+    res = c.compound(ops)
+    check(res)
+
+# RFC 8276 section 8.6 defines ACCESS4_XAREAD (0x40), ACCESS4_XAWRITE
+# (0x80) and ACCESS4_XALIST (0x100) for NFSv4.2, so with minor version 2
+# the first undefined bit is 0x200, and the invalid values move up to
+# match.
+_known_access_42 = 0x1ff
+_invalid_access_ops_42 = [0x200, 0x201, 0x202, 0x3ff, 0x400, 0x401]
+
+def _try_invalid(t, c, path):
+    known, invalid = 0x3f, _invalid_access_ops
+    if c.env.opts.minorversion >= 2:
+        known, invalid = _known_access_42, _invalid_access_ops_42
+    baseops = c.use_obj(path)
+    for i in invalid:
+        res = c.compound(baseops + [op.access(i)])
+        if res.status == NFS4_OK:
+            supported = res.resarray[-1].switch.switch.supported
+            access = res.resarray[-1].switch.switch.access
+            if supported & ~known or access & ~known:
+                t.fail("ACCESS with invalid argument 0x%x returned "
+                       "supported=0x%x, access=0x%x." %
+                       (i, supported, access))
+        else:
+            check(res, NFS4ERR_INVAL, "ACCESS with invalid argument 0x%x" % i)
+
+@ported40
+def testReadFile(t, env):
+    """ACCESS with read permission of testtree file
+
+    FLAGS: access file all ported40
+    XDEPEND: LOOKFILE
+    CODE: ACC1r
+    """
+    _try_read(env.c1, env.opts.usefile)
+
+@ported40
+def testReadDir(t, env):
+    """ACCESS with read permission of testtree dir
+
+    FLAGS: access dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: ACC1d
+    """
+    _try_read(env.c1, env.opts.usedir)
+
+@ported40
+def testReadLink(t, env):
+    """ACCESS with read permission of testtree symlink
+
+    FLAGS: access symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: ACC1a
+    """
+    _try_read(env.c1, env.opts.uselink)
+
+@ported40
+def testReadFifo(t, env):
+    """ACCESS with read permission of testtree fifo
+
+    FLAGS: access fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: ACC1f
+    """
+    _try_read(env.c1, env.opts.usefifo)
+
+@ported40
+def testReadSocket(t, env):
+    """ACCESS with read permission of testtree socket
+
+    FLAGS: access socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: ACC1s
+    """
+    _try_read(env.c1, env.opts.usesocket)
+
+@ported40
+def testReadChar(t, env):
+    """ACCESS with read permission of testtree character device
+
+    FLAGS: access char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: ACC1c
+    """
+    _try_read(env.c1, env.opts.usechar)
+
+@ported40
+def testReadBlock(t, env):
+    """ACCESS with read permission of testtree block device
+
+    FLAGS: access block all ported40
+    XDEPEND: LOOKBLK
+    CODE: ACC1b
+    """
+    _try_read(env.c1, env.opts.useblock)
+
+@ported40
+def testAllDir(t, env):
+    """ACCESS All valid combinations of arguments on directory
+
+    FLAGS: access dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: ACC2d
+    """
+    _try_all_combos(t, env.c1, env.opts.usedir, ACCESS4_EXECUTE)
+
+@ported40
+def testAllFile(t, env):
+    """ACCESS All valid combinations of arguments on file
+
+    FLAGS: access file all ported40
+    XDEPEND: LOOKFILE
+    CODE: ACC2r
+    """
+    _try_all_combos(t, env.c1, env.opts.usefile,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testAllFifo(t, env):
+    """ACCESS All valid combinations of arguments on fifo
+
+    FLAGS: access fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: ACC2f
+    """
+    _try_all_combos(t, env.c1, env.opts.usefifo,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testAllLink(t, env):
+    """ACCESS All valid combinations of arguments on link
+
+    FLAGS: access symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: ACC2a
+    """
+    _try_all_combos(t, env.c1, env.opts.uselink,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testAllSocket(t, env):
+    """ACCESS All valid combinations of arguments on socket
+
+    FLAGS: access socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: ACC2s
+    """
+    _try_all_combos(t, env.c1, env.opts.usesocket,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testAllChar(t, env):
+    """ACCESS All valid combinations of arguments on character device
+
+    FLAGS: access char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: ACC2c
+    """
+    _try_all_combos(t, env.c1, env.opts.usechar,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testAllBlock(t, env):
+    """ACCESS All valid combinations of arguments on block device
+
+    FLAGS: access block all ported40
+    XDEPEND: LOOKBLK
+    CODE: ACC2b
+    """
+    _try_all_combos(t, env.c1, env.opts.useblock,
+                    ACCESS4_LOOKUP | ACCESS4_DELETE)
+
+@ported40
+def testNoFh(t, env):
+    """ACCESS should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: access emptyfh all ported40
+    CODE: ACC3
+    """
+    c = env.c1
+    res = c.compound([op.access(ACCESS4_READ)])
+    check(res, NFS4ERR_NOFILEHANDLE, "ACCESS with no <cfh>")
+
+@ported40
+def testInvalidsFile(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access file all ported40
+    XDEPEND: LOOKFILE
+    CODE: ACC4r
+    """
+    _try_invalid(t, env.c1, env.opts.usefile)
+
+@ported40
+def testInvalidsDir(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: ACC4d
+    """
+    _try_invalid(t, env.c1, env.opts.usedir)
+
+@ported40
+def testInvalidsFifo(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: ACC4f
+    """
+    _try_invalid(t, env.c1, env.opts.usefifo)
+
+@ported40
+def testInvalidsLink(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: ACC4a
+    """
+    _try_invalid(t, env.c1, env.opts.uselink)
+
+@ported40
+def testInvalidsSocket(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: ACC4s
+    """
+    _try_invalid(t, env.c1, env.opts.usesocket)
+
+@ported40
+def testInvalidsChar(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: ACC4c
+    """
+    _try_invalid(t, env.c1, env.opts.usechar)
+
+@ported40
+def testInvalidsBlock(t, env):
+    """ACCESS should fail with NFS4ERR_INVAL on invalid arguments
+
+    FLAGS: access block all ported40
+    XDEPEND: LOOKBLK
+    CODE: ACC4b
+    """
+    _try_invalid(t, env.c1, env.opts.useblock)
diff --git a/nfs4.1/server41tests/st_acl.py b/nfs4.1/server41tests/st_acl.py
new file mode 100644
index 0000000..677db4b
--- /dev/null
+++ b/nfs4.1/server41tests/st_acl.py
@@ -0,0 +1,74 @@
+# Tests ported from nfs4.0/servertests/st_acl.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+from xdrdef.nfs4_type import nfsace4
+from nfs4lib import list2bitmap
+from .compat40 import ported40
+
+# assuming server will accept any small positive integer as an owner
+# name.  In particular, these tests probably won't work over krb5,
+# when string names are expected.
+
+@ported40
+def testACLsupport(t, env):
+    """SETATTR/GETATTR of a simple ACL
+
+    FLAGS: acl all ported40
+    XDEPEND: LOOKFILE
+    CODE: ACL0
+    """
+    c = env.c1
+    c.init_connection()
+
+    supported = c.supportedAttrs(env.opts.usefile)
+    if not (supported & list2bitmap([FATTR4_ACL])):
+        t.fail_support("FATTR4_ACL not supported")
+
+@ported40
+def testACL(t, env):
+    """SETATTR/GETATTR of a simple ACL
+
+    FLAGS: acl all ported40
+    XDEPEND: LOOKFILE ACL0
+    CODE: ACL5
+    """
+    c = env.c1
+    c.init_connection()
+
+    fh, stateid = c.create_confirm(t.word())
+    ops = c.use_obj(fh)
+    acl = [nfsace4(0, 0, 0, b"123")]
+    ops += [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res)
+    ops = c.use_obj(fh)
+    ops += [c.getattr([FATTR4_ACL])]
+    res = c.compound(ops)
+    check(res)
+
+@ported40
+def testLargeACL(t, env):
+    """SETATTR/GETATTR of a large ACL
+
+    FLAGS: acl all ported40
+    XDEPEND: LOOKFILE ACL0
+    CODE: ACL10
+    """
+    c = env.c1
+    c.init_connection()
+
+    fh, stateid = c.create_confirm(t.word())
+    ops = c.use_obj(fh)
+    acl = []
+    # using larger id's just to try for a larger reply:
+    for i in range(20):
+        acl += [nfsace4(0, 0, 0, b"%d" % (i + 10000))]
+    ops += [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res)
+    ops = c.use_obj(fh)
+    ops += [c.getattr([FATTR4_ACL])]
+    res = c.compound(ops)
+    check(res)
diff --git a/nfs4.1/server41tests/st_getattr.py b/nfs4.1/server41tests/st_getattr.py
new file mode 100644
index 0000000..d3770ab
--- /dev/null
+++ b/nfs4.1/server41tests/st_getattr.py
@@ -0,0 +1,802 @@
+# Tests ported from nfs4.0/servertests/st_getattr.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+# The 4.1 nfs4lib names these helpers attr_name and attr2bitnum
+from nfs4lib import attr_name as get_attr_name, attr2bitnum, bitnum2attr
+get_attrbitnum_dict = lambda: attr2bitnum
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+def _try_mandatory(t, env, path):
+    c = env.c1
+    mandatory = [attr.bitnum for attr in env.attr_info if attr.mandatory]
+    # don't expect rdattr_error to be a part of returned attributes
+    mandatory.remove(get_attrbitnum_dict()['rdattr_error'])
+    ops = c.use_obj(path)
+    ops += [c.getattr(mandatory)]
+    res = c.compound(ops)
+    check(res)
+    attrs = res.resarray[-1].obj_attributes
+    unsupp = [get_attr_name(a) for a in mandatory if a not in attrs]
+    if unsupp:
+        t.fail("Mandatory attribute(s) %s not supported" % 'and'.join(unsupp))
+
+def _try_write_only(env, path):
+    c = env.c1
+    baseops = c.use_obj(path)
+    wo = [attr for attr in env.attr_info if attr.writeonly]
+    for attr in wo:
+        ops = baseops + [c.getattr([FATTR4_SIZE, attr.bitnum])]
+        res = c.compound(ops)
+        check(res, NFS4ERR_INVAL,
+              "GETATTR with write-only attr %s" % attr.name)
+
+def _try_unknown(t, c, path):
+    ops = c.use_obj(path) + [c.getattr([1000])]
+    res = c.compound(ops)
+    # RFC 8178 section 8.2: "When an attribute is used that is not known
+    # in the specified minor version, NFS4ERR_INVAL (as opposed to
+    # NFS4ERR_ATTRNOTSUPP) should be returned."
+    check(res, [NFS4_OK, NFS4ERR_INVAL], msg="GETTATTR with unknown attr")
+    if res.status == NFS4ERR_INVAL:
+        return
+    attrs = res.resarray[-1].obj_attributes
+    if attrs:
+        t.fail("GETTATTR with unknown attr returned %s" % str(attrs))
+
+def _try_empty(t, c, path):
+    ops = c.use_obj(path) + [c.getattr([])]
+    res = c.compound(ops)
+    check(res, msg="GETTATTR with empty attr list")
+    attrs = res.resarray[-1].obj_attributes
+    if attrs:
+        t.fail("GETTATTR with empty attr list returned %s" % str(attrs))
+
+def _try_supported(t, env, path):
+    c = env.c1
+    mandatory = sum([attr.mask for attr in env.attr_info if attr.mandatory])
+    # env.attr_info lacks most attributes NFSv4.1 adds (RFC 8881 section
+    # 5.7, up to fs_charset_cap, 76).  Take the protocol's attributes
+    # from the XDR instead, without the NFSv4.2 ones at minor version 1
+    # (RFC 8178 section 8.2).
+    all = sum([1 << b for b in bitnum2attr if env.opts.minorversion >= 2
+               or b <= FATTR4_FS_CHARSET_CAP])
+    supported = c.supportedAttrs(path)
+    if mandatory & supported != mandatory:
+        t.fail("GETATTR(FATTR4_SUPPORTED_ATTRS) did not return "
+               "all mandatory attributes")
+    if supported > all:
+        t.fail("GETATTR(FATTR4_SUPPORTED_ATTRS) returned more than expected "
+               "supported attributes for the protocol")
+
+def _try_long(env, path):
+    c = env.c1
+    all = [attr.bitnum for attr in env.attr_info if not attr.writeonly]
+    if env.opts.minorversion < 2:
+        # NFSv4.2 attributes are not legal with minor version 1: RFC 8178
+        # section 8.2 says the server should return NFS4ERR_INVAL for an
+        # attribute not known in the minor version.
+        all = [a for a in all if a <= FATTR4_FS_CHARSET_CAP]
+    # RFC 9754 section 5 says the delegated time attributes are invalid
+    # with GETATTR, so leave them out.  4.0 has no such attributes.
+    all = [a for a in all if a not in (FATTR4_TIME_DELEG_ACCESS,
+                                       FATTR4_TIME_DELEG_MODIFY)]
+    ops = c.use_obj(path) + [c.getattr(all)]
+    res = c.compound(ops)
+    # Note attrs are unpacked which helps check for corruption
+    check(res, msg="Asking for all legal attributes")
+
+
+@ported40
+def testMandFile(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT1r
+    """
+    _try_mandatory(t, env, env.opts.usefile)
+
+@ported40
+def testMandDir(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT1d
+    """
+    _try_mandatory(t, env, env.opts.usedir)
+
+@ported40
+def testMandFifo(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT1f
+    """
+    _try_mandatory(t, env, env.opts.usefifo)
+
+@ported40
+def testMandLink(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT1a
+    """
+    _try_mandatory(t, env, env.opts.uselink)
+
+@ported40
+def testMandSocket(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT1s
+    """
+    _try_mandatory(t, env, env.opts.usesocket)
+
+@ported40
+def testMandChar(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT1c
+    """
+    _try_mandatory(t, env, env.opts.usechar)
+
+@ported40
+def testMandBlock(t, env):
+    """GETATTR should return all mandatory attributes
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT1b
+    """
+    _try_mandatory(t, env, env.opts.useblock)
+
+@ported40
+def testNoFh(t, env):
+     """GETATTR should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+     FLAGS: getattr emptyfh all ported40
+     CODE: GATT2
+     """
+     c = env.c1
+     res = c.compound([c.getattr([FATTR4_SIZE])])
+     check(res, NFS4ERR_NOFILEHANDLE, "GETATTR with no <cfh>")
+
+@ported40
+def testWriteOnlyFile(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT3r
+    """
+    _try_write_only(env, env.opts.usefile)
+
+@ported40
+def testWriteOnlyDir(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT3d
+    """
+    _try_write_only(env, env.opts.usedir)
+
+@ported40
+def testWriteOnlyFifo(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT3f
+    """
+    _try_write_only(env, env.opts.usefifo)
+
+@ported40
+def testWriteOnlyLink(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT3a
+    """
+    _try_write_only(env, env.opts.uselink)
+
+@ported40
+def testWriteOnlySocket(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT3s
+    """
+    _try_write_only(env, env.opts.usesocket)
+
+@ported40
+def testWriteOnlyChar(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT3c
+    """
+    _try_write_only(env, env.opts.usechar)
+
+@ported40
+def testWriteOnlyBlock(t, env):
+    """GETATTR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT3b
+    """
+    _try_write_only(env, env.opts.useblock)
+
+@ported40
+def testUnknownAttrFile(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT4r
+    """
+    _try_unknown(t, env.c1, env.opts.usefile)
+
+@ported40
+def testUnknownAttrDir(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT4d
+    """
+    _try_unknown(t, env.c1, env.opts.usedir)
+
+@ported40
+def testUnknownAttrFifo(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT4f
+    """
+    _try_unknown(t, env.c1, env.opts.usefifo)
+
+@ported40
+def testUnknownAttrLink(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT4a
+    """
+    _try_unknown(t, env.c1, env.opts.uselink)
+
+@ported40
+def testUnknownAttrSocket(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT4s
+    """
+    _try_unknown(t, env.c1, env.opts.usesocket)
+
+@ported40
+def testUnknownAttrChar(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT4c
+    """
+    _try_unknown(t, env.c1, env.opts.usechar)
+
+@ported40
+def testUnknownAttrBlock(t, env):
+    """GETATTR should not fail on unknown attributes
+
+    Comments: This test calls GETATTR with request for attribute
+    number 1000.  Servers should not fail on unknown attributes.
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT4b
+    """
+    _try_unknown(t, env.c1, env.opts.useblock)
+
+@ported40
+def testEmptyFile(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT5r
+    """
+    _try_empty(t, env.c1, env.opts.usefile)
+
+@ported40
+def testEmptyDir(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT5d
+    """
+    _try_empty(t, env.c1, env.opts.usedir)
+
+@ported40
+def testEmptyFifo(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT5f
+    """
+    _try_empty(t, env.c1, env.opts.usefifo)
+
+@ported40
+def testEmptyLink(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT5a
+    """
+    _try_empty(t, env.c1, env.opts.uselink)
+
+@ported40
+def testEmptySocket(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT5s
+    """
+    _try_empty(t, env.c1, env.opts.usesocket)
+
+@ported40
+def testEmptyChar(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT5c
+    """
+    _try_empty(t, env.c1, env.opts.usechar)
+
+@ported40
+def testEmptyBlock(t, env):
+    """GETATTR should accept empty request
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT5b
+    """
+    _try_empty(t, env.c1, env.opts.useblock)
+
+@ported40
+def testSupportedFile(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT6r
+    """
+    _try_supported(t, env, env.opts.usefile)
+
+@ported40
+def testSupportedDir(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT6d
+    """
+    _try_supported(t, env, env.opts.usedir)
+
+@ported40
+def testSupportedFifo(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT6f
+    """
+    _try_supported(t, env, env.opts.usefifo)
+
+@ported40
+def testSupportedLink(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT6a
+    """
+    _try_supported(t, env, env.opts.uselink)
+
+@ported40
+def testSupportedSocket(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT6s
+    """
+    _try_supported(t, env, env.opts.usesocket)
+
+@ported40
+def testSupportedChar(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT6c
+    """
+    _try_supported(t, env, env.opts.usechar)
+
+@ported40
+def testSupportedBlock(t, env):
+    """GETATTR(FATTR4_SUPPORTED_ATTRS) should return all mandatory attrs
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT6b
+    """
+    _try_supported(t, env, env.opts.useblock)
+
+@ported40
+def testLongFile(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT7r
+    """
+    _try_long(env, env.opts.usefile)
+
+@ported40
+def testLongDir(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GATT7d
+    """
+    _try_long(env, env.opts.usedir)
+
+@ported40
+def testLongFifo(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GATT7f
+    """
+    _try_long(env, env.opts.usefifo)
+
+@ported40
+def testLongLink(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GATT7a
+    """
+    _try_long(env, env.opts.uselink)
+
+@ported40
+def testLongSocket(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GATT7s
+    """
+    _try_long(env, env.opts.usesocket)
+
+@ported40
+def testLongChar(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GATT7c
+    """
+    _try_long(env, env.opts.usechar)
+
+@ported40
+def testLongBlock(t, env):
+    """GETATTR should not fail when ask for all legal attributes
+
+    FLAGS: getattr block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GATT7b
+    """
+    _try_long(env, env.opts.useblock)
+
+@ported40
+def testFSLocations(t, env):
+    """GETATTR on FSLocations
+
+    FLAGS: getattr fslocations all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT8
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_FS_LOCATIONS])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(fs_locations)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("fs_locations not a supported attribute")
+    # print(res.resarray[-1].obj_attributes)
+
+@ported40
+def testLotsofGetattrsFile(t, env):
+    """Send lots of getattrs
+
+    FLAGS: getattr file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT9
+    """
+    c = env.c1
+    mandatory = [attr.bitnum for attr in env.attr_info if attr.mandatory]
+    ops = c.use_obj(env.opts.usefile)
+    for i in range(90):
+        ops += [c.getattr(mandatory)]
+    res = c.compound(ops)
+    # RFC 8881 has no NFS4ERR_RESOURCE.  A COMPOUND too long for the
+    # session gets NFS4ERR_TOO_MANY_OPS (section 15.1.3.11), and a reply
+    # too large gets NFS4ERR_REP_TOO_BIG (section 15.1.3.6).
+    # The GETATTR row of section 15.2 also allows REQ_TOO_BIG and
+    # REP_TOO_BIG_TO_CACHE.
+    check(res, [NFS4_OK, NFS4ERR_TOO_MANY_OPS, NFS4ERR_REQ_TOO_BIG,
+                NFS4ERR_REP_TOO_BIG, NFS4ERR_REP_TOO_BIG_TO_CACHE])
+
+@ported40
+def testOwnerName(t, env):
+    """GETATTR on owner
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT10
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_OWNER])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(owner)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("owner not a supported attribute")
+    # print(res.resarray[-1].obj_attributes)
+
+@ported40
+def testArchive(t, env):
+    """GETATTR on "archive" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11a
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_ARCHIVE])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(archive)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("archive not a supported attribute")
+
+@ported40
+def testHidden(t, env):
+    """GETATTR on "hidden" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11b
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_HIDDEN])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(hidden)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("hidden not a supported attribute")
+
+@ported40
+def testMimetype(t, env):
+    """GETATTR on "mimetype" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11c
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_MIMETYPE])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(mimetype)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("mimetype not a supported attribute")
+
+@ported40
+def testQuotaAvailHard(t, env):
+    """GETATTR on "quota avail hard" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11d
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_QUOTA_AVAIL_HARD])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(quota_avail_hard)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("quota_avail_hard not a supported attribute")
+
+@ported40
+def testQuotaAvailSoft(t, env):
+    """GETATTR on "quota avail soft" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11e
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_QUOTA_AVAIL_SOFT])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(quota_avail_soft)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("quota_avail_soft not a supported attribute")
+
+@ported40
+def testQuotaUsed(t, env):
+    """GETATTR on "quota used" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11f
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_QUOTA_USED])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(quota_used)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("quota_used not a supported attribute")
+
+@ported40
+def testSystem(t, env):
+    """GETATTR on "system" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11g
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_SYSTEM])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(system)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("system not a supported attribute")
+
+@ported40
+def testTimeBackup(t, env):
+    """GETATTR on "time backup" attribute
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11h
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_TIME_BACKUP])]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_ATTRNOTSUPP], "GETATTR(time_backup)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("time_backup not a supported attribute")
+
+@ported40
+def testTimeAccessSet(t, env):
+    """GETATTR on "time access set" attribute (write-only)
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11i
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_TIME_ACCESS_SET])]
+    res = c.compound(ops)
+    check(res, [NFS4ERR_INVAL, NFS4ERR_ATTRNOTSUPP], "GETATTR(time_access_set)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("time_access_set not a supported attribute")
+
+@ported40
+def testTimeModifySet(t, env):
+    """GETATTR on "time modify set" attribute (write-only)
+
+    FLAGS: getattr all ported40
+    XDEPEND: LOOKFILE
+    CODE: GATT11j
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [c.getattr([FATTR4_TIME_MODIFY_SET])]
+    res = c.compound(ops)
+    check(res, [NFS4ERR_INVAL, NFS4ERR_ATTRNOTSUPP], "GETATTR(time_modify_set)")
+    if res.status == NFS4ERR_ATTRNOTSUPP:
+        t.fail_support("time_modify_set not a supported attribute")
+
+####################################################
+
+    def xxxtestMountedOnFileid(self):
+        """GETATTR(FATTR4_MOUNTED_ON_FILEID)
+
+        This DOES NOT work on standard test tree.  It assumes that pseudofs
+        root / and pseudo fs node /unix exist, and that /unix is a mountpoint
+        of an exported file system. The fsid of "/" should differ from the
+        fsid of "/unix", and the mounted_on_fileid should != the filed with
+        both the Getattr of "/unix" and the Readdir of "/".
+        """
+
+        request = [FATTR4_MOUNTED_ON_FILEID, FATTR4_FILEID, FATTR4_FSID]
+        lookupops = [op.lookup("unix")]
+        ops = [op.putrootfh()]
+        ops.append(self.ncl.getattr(request))
+        ops += lookupops
+        ops.append(self.ncl.getattr(request))
+        res = self.ncl.do_ops(ops)
+        self.assert_OK(res)
+        print
+        print("From Getattr / - ", res.resarray[-3].obj_attributes)
+        print
+        print("From Getattr /unix - ", res.resarray[-1].obj_attributes)
+
+        ops = [op.putrootfh()]
+        attrmask = nfs4lib.list2bitmap(request)
+        ops.append(self.ncl.readdir(attr_request=attrmask))
+        res = self.ncl.do_ops(ops)
+        self.assert_OK(res)
+
+        # Find 'user' (note this assumes dir listing is small enough that
+        # the whole listing was returned)
+        reply = res.resarray[-1].switch.switch.reply
+        entry = reply.entries[0]
+        while 1:
+            if entry.name=="unix":
+                break
+            if not entry.nextentry:
+                self.fail("Could not find mountpoint /unix")
+            entry = entry.nextentry[0]
+        print("From Readdir / - ", entry.attrs)
diff --git a/nfs4.1/server41tests/st_setattr.py b/nfs4.1/server41tests/st_setattr.py
new file mode 100644
index 0000000..2ea5838
--- /dev/null
+++ b/nfs4.1/server41tests/st_setattr.py
@@ -0,0 +1,1615 @@
+# Tests ported from nfs4.0/servertests/st_setattr.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, get_invalid_utf8strings
+from nfs4lib import bitmap2list, dict2fattr
+from xdrdef.nfs4_type import nfstime4, settime4, nfsace4
+import nfs_ops
+op = nfs_ops.NFS4ops()
+import nfs4acl
+from .compat40 import ported40
+
+def _set_mode(t, c, file, stateid=None, msg=" using stateid=0",
+              warnlist=[]):
+    mode = 0o740
+    dict = {FATTR4_MODE: mode}
+    ops = c.use_obj(file) + [c.setattr(dict, stateid)]
+    res = c.compound(ops)
+    check(res, msg="Setting mode to 0%o%s" % (mode, msg), warnlist=warnlist)
+    check_res(t, c, res, file, dict)
+
+def _set_size(t, c, file, stateid=None, msg=" using stateid=0"):
+    startsize = c.do_getattr(FATTR4_SIZE, file)
+    newsize = startsize + 10
+    dict = {FATTR4_SIZE: newsize}
+    ops = c.use_obj(file) + [c.setattr(dict, stateid)]
+    res = c.compound(ops)
+    check(res, msg="Changing size from %i to %i%s" % (startsize, newsize, msg),
+          warnlist=[NFS4ERR_BAD_STATEID])
+    check_res(t, c, res, file, dict)
+    dict = {FATTR4_SIZE: 0}
+    ops = c.use_obj(file) + [c.setattr(dict, stateid)]
+    res = c.compound(ops)
+    check(res, msg="Changing size from %i to 0" % newsize)
+    check_res(t, c, res, file, dict)
+
+#
+# Mix size and non-size attributes in a single SETATTR.  Some Linux file
+# systems aren't happy with this mix, and a server passing this on 1:1
+# will trigger warnings or incorrect results.
+#
+def _set_mixed(t, c, file, stateid=None, msg=" using stateid=0"):
+    startsize = c.do_getattr(FATTR4_SIZE, file)
+    newsize = startsize + 10
+    owner = b"65534" # nobody
+
+    dict = {FATTR4_SIZE: newsize, FATTR4_OWNER: owner}
+    ops = c.use_obj(file) + [c.setattr(dict, stateid)]
+    res = c.compound(ops)
+    check(res, msg="Changing size from %i to %i and owner to %s%s" %
+          (startsize, newsize, owner, msg), warnlist=[NFS4ERR_BAD_STATEID])
+    check_res(t, c, res, file, dict)
+
+def _try_readonly(t, env, path):
+    c = env.c1
+    baseops = c.use_obj(path)
+    supported = c.supportedAttrs(path)
+    attrlist = [attr for attr in env.attr_info if attr.readonly]
+    for attr in attrlist:
+        if env.opts.minorversion >= 2 and \
+           attr.bitnum in [FATTR4_TIME_DELEG_ACCESS, FATTR4_TIME_DELEG_MODIFY]:
+            # RFC 9754 section 5: a client holding a delegation sets
+            # these with SETATTR, so they are not read-only.
+            continue
+        ops = baseops + [c.setattr({attr.bitnum: attr.sample})]
+        res = c.compound(ops)
+        if env.opts.minorversion < 2 and attr.bitnum > FATTR4_FS_CHARSET_CAP:
+            # An NFSv4.2 attribute sent with minor version 1.  RFC 8178
+            # section 8.2: "When an attribute is used that is not known
+            # in the specified minor version, NFS4ERR_INVAL (as opposed
+            # to NFS4ERR_ATTRNOTSUPP) should be returned."
+            check(res, NFS4ERR_INVAL, warnlist=[NFS4ERR_ATTRNOTSUPP],
+                  msg="SETATTR of attr %s, which minor version 1 does not "
+                  "define" % attr.name)
+        elif supported & attr.mask:
+            check(res, NFS4ERR_INVAL,
+                  "SETATTR the supported read-only attribute %s" % attr.name)
+        else:
+            check(res, [NFS4ERR_INVAL, NFS4ERR_ATTRNOTSUPP],
+                  "SETATTR the unsupported read-only attribute %s" % attr.name)
+
+def _try_unsupported(t, env, path):
+    c = env.c1
+    baseops = c.use_obj(path)
+    supported = c.supportedAttrs(path)
+    attrlist = [ attr for attr in env.attr_info
+                 if attr.writable and not supported & attr.mask ]
+    for attr in attrlist:
+        ops = baseops + [c.setattr({attr.bitnum: attr.sample})]
+        res = c.compound(ops)
+        check(res, NFS4ERR_ATTRNOTSUPP,
+              "SETATTR with unsupported attr %s" % attr.name)
+
+def check_res(t, c, res, file, dict):
+    modified = bitmap2list(res.resarray[-1].attrsset)
+    for attr in modified:
+        if attr not in dict:
+            t.fail("attrsset contained %s, which was not requested" %
+                   get_bitnumattr_dict()[attr])
+    newdict = c.do_getattrdict(file, dict.keys())
+    if newdict != dict:
+        t.fail("Set attrs %s not equal to got attrs %s" % (dict, newdict))
+
+########################################
+
+@ported40
+def testMode(t, env):
+    """See if FATTR4_MODE is supported
+
+    FLAGS: all ported40
+    CODE: MODE
+    """
+    if not FATTR4_MODE & env.c1.supportedAttrs():
+        t.fail_support("Server does not support FATTR4_MODE")
+
+
+@ported40
+def testFile(t, env):
+    """SETATTR(FATTR4_MODE) on regular file
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MODE MKFILE
+    CODE: SATT1r
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    _set_mode(t, c, fh)
+
+@ported40
+def testDir(t, env):
+    """SETATTR(FATTR4_MODE) on directory
+
+    FLAGS: setattr dir all ported40
+    XDEPEND: MODE MKDIR
+    CODE: SATT1d
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    _set_mode(t, c, path)
+
+@ported40
+def testLink(t, env):
+    """SETATTR(FATTR4_MODE) on symlink
+
+    FLAGS: ported40
+    XDEPEND: MODE MKLINK
+    CODE: SATT1a
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4LNK)
+    _set_mode(t, c, path)
+
+@ported40
+def testBlock(t, env):
+    """SETATTR(FATTR4_MODE) on block device
+
+    FLAGS: setattr block all ported40
+    XDEPEND: MODE MKBLK
+    CODE: SATT1b
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4BLK)
+    _set_mode(t, c, path)
+
+@ported40
+def testChar(t, env):
+    """SETATTR(FATTR4_MODE) on character device
+
+    FLAGS: setattr char all ported40
+    XDEPEND: MODE MKCHAR
+    CODE: SATT1c
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4CHR)
+    _set_mode(t, c, path)
+
+@ported40
+def testFifo(t, env):
+    """SETATTR(FATTR4_MODE) on fifo
+
+    FLAGS: setattr fifo all ported40
+    XDEPEND: MODE MKFIFO
+    CODE: SATT1f
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4FIFO)
+    _set_mode(t, c, path)
+
+@ported40
+def testSocket(t, env):
+    """SETATTR(FATTR4_MODE) on socket
+
+    FLAGS: setattr socketall ganesha ported40
+    XDEPEND: MODE MKSOCK
+    CODE: SATT1s
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    _set_mode(t, c, path)
+
+@ported40
+def testUselessStateid1(t, env):
+    """SETATTR(FATTR4_MODE) on file with stateid = ones
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MODE MKFILE
+    CODE: SATT2a
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    _set_mode(t, c, fh, env.stateid1, " using stateid=1")
+
+@ported40
+def testUselessStateid2(t, env):
+    """SETATTR(FATTR4_MODE) on file with openstateid
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MODE MKFILE
+    CODE: SATT2b
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    _set_mode(t, c, fh, stateid, " using openstateid")
+
+@ported40
+def testUselessStateid3(t, env):
+    """SETATTR(FATTR4_MODE) on file with different file's openstateid
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MODE MKFILE MKDIR
+    CODE: SATT2c
+    """
+    c = env.c1
+    c.init_connection()
+    c.maketree([t.word(), b'file'])
+    path = c.homedir + [t.word(), t.word()]
+    fh, stateid = c.create_confirm(t.word(), path)
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 only says a
+    # stateid of another open "could be used", so BAD_STATEID is not required.
+    _set_mode(t, c, c.homedir + [t.word(), b'file'], stateid,
+              " using bad openstateid", [NFS4ERR_BAD_STATEID])
+
+# FRED - redo first 2 tests with _DENY_WRITE
+@ported40
+def testResizeFile0(t, env):
+    """SETATTR(FATTR4_SIZE) on file with stateid = 0
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT3a
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    _set_size(t, c, fh)
+
+@ported40
+def testResizeFile1(t, env):
+    """SETATTR(FATTR4_SIZE) on file with stateid = 1
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT3b
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    _set_size(t, c, fh, env.stateid1, " using stateid=1")
+
+@ported40
+def testResizeFile2(t, env):
+    """SETATTR(FATTR4_SIZE) on file with openstateid
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT3c
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    _set_size(t, c, fh, stateid, " using openstateid")
+
+@ported40
+def testResizeFile3(t, env):
+    """SETATTR(FATTR4_SIZE) with wrong openstateid should return _BAD_STATEID
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE MKDIR
+    CODE: SATT3d
+    """
+    c = env.c1
+    c.init_connection()
+    c.maketree([t.word(), b'file'])
+    path = c.homedir + [t.word(), t.word()]
+    fh, stateid = c.create_confirm(t.word(), path)
+    ops = c.use_obj(c.homedir + [t.word(), b'file'])
+    ops += [c.setattr({FATTR4_SIZE: 10}, stateid)]
+    res = c.compound(ops)
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 only says a
+    # stateid of another open "could be used", so BAD_STATEID is not required.
+    check(res, NFS4ERR_BAD_STATEID, "SETATTR(_SIZE) with wrong openstateid")
+
+@ported40
+def testOpenModeResize(t, env):
+    """SETATTR(_SIZE) on file with _ACCESS_READ should return NFS4ERR_OPENMODE
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ)
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_SIZE: 10}, stateid)]
+    res = c.compound(ops)
+    check(res, NFS4ERR_OPENMODE, "SETATTR(_SIZE) on file with _ACCESS_READ")
+
+@ported40
+def testNoFh(t, env):
+    """SETATTR with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: setattr emptyfh all ported40
+    CODE: SATT5
+    """
+    c = env.c1
+    res = c.compound([c.setattr({FATTR4_SIZE:0})])
+    check(res, NFS4ERR_NOFILEHANDLE, "SETATTR with no <cfh>")
+
+@ported40
+def testReadonlyFile(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT6r
+    """
+    c = env.c1
+    c.init_connection()
+    c.create_confirm(t.word())
+    _try_readonly(t, env, c.homedir + [t.word()])
+
+@ported40
+def testReadonlyDir(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr dir all ported40
+    XDEPEND: MKDIR
+    CODE: SATT6d
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testReadonlyLink(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr symlink all ported40
+    XDEPEND: MKLINK SATT6d
+    CODE: SATT6a
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4LNK)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testReadonlyBlock(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr block all ported40
+    XDEPEND: MKBLK SATT6d
+    CODE: SATT6b
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4BLK)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testReadonlyChar(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr char all ported40
+    XDEPEND: MKCHAR SATT6d
+    CODE: SATT6c
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4CHR)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testReadonlyFifo(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr fifo all ported40
+    XDEPEND: MKFIFO SATT6d
+    CODE: SATT6f
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4FIFO)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testReadonlySocket(t, env):
+    """SETATTR on read-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: setattr socket all ported40
+    XDEPEND: MKSOCK SATT6d
+    CODE: SATT6s
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    _try_readonly(t, env, path)
+
+@ported40
+def testInvalidAttr1(t, env):
+    """SETATTR with invalid attribute data should return NFS4ERR_BADXDR
+
+    This testcase try to set FATTR4_MODE but does not send any mode data.
+
+    FLAGS: setattr all ported40
+    XDEPEND: MODE MKDIR
+    CODE: SATT7
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    badattr = dict2fattr({FATTR4_MODE: 0o644})
+    badattr.attr_vals = b''
+    res = c.compound(c.use_obj(path) + [op.setattr(env.stateid0, badattr)])
+    check(res, NFS4ERR_BADXDR, "SETATTR(FATTR4_MODE) with no data")
+
+@ported40
+def testInvalidAttr2(t, env):
+    """SETATTR with extraneous attribute data should return NFS4ERR_BADXDR
+
+    This testcase try to set FATTR4_MODE with extraneous attribute data
+    appended
+
+    FLAGS: setattr all ported40
+    XDEPEND: MODE MKDIR
+    CODE: SATT8
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    badattr = dict2fattr({FATTR4_MODE: 0o644})
+    badattr.attr_vals += b'Garbage data'
+    res = c.compound(c.use_obj(path) + [op.setattr(env.stateid0, badattr)])
+    check(res, NFS4ERR_BADXDR,
+          "SETATTR(FATTR4_MODE) with extraneous attribute data appended")
+
+@ported40
+def testNonUTF8(t, env):
+    """SETATTR(_MIMETYPE) with non-utf8 string should return NFS4ERR_INVAL
+
+    The only attributes that use utf8 are MIMETYPE, OWNER, GROUP, and ACL.
+    OWNER and GROUP are subject to too many restrictions to use.
+    Similarly for ACL.
+
+    FLAGS: setattr utf8 ganesha ported40
+    XDEPEND: MKFILE
+    CODE: SATT9
+    """
+    c = env.c1
+    c.create_confirm(t.word())
+    supported = c.supportedAttrs()
+    if not (supported & 2**FATTR4_MIMETYPE):
+        t.fail_support("FATTR4_MIMETYPE not supported")
+    baseops = c.use_obj(c.homedir + [t.word()])
+    for name in get_invalid_utf8strings():
+        ops = baseops + [c.setattr({FATTR4_MIMETYPE: name})]
+        res = c.compound(ops)
+        check(res, NFS4ERR_INVAL,
+              "SETATTR(_MIMETYPE) with non-utf8 string %s" % repr(name))
+
+@ported40
+def testInvalidTime(t, env):
+    """SETATTR(FATTR4_TIME_MODIFY_SET) with invalid nseconds
+
+    nseconds larger than 999999999 are considered invalid.
+    SETATTR(FATTR4_TIME_MODIFY_SET) should return NFS4ERR_INVAL on
+    such values.
+
+    FLAGS: setattr all ported40
+    XDEPEND: MKDIR
+    CODE: SATT10
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    supported = c.supportedAttrs()
+    if not (supported & 2**FATTR4_TIME_MODIFY_SET):
+        t.fail_support("FATTR4_TIME_MODIFY_SET not supported")
+    time = nfstime4(seconds=500000000, nseconds=int(1E9))
+    settime = settime4(set_it=SET_TO_CLIENT_TIME4, time=time)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_TIME_MODIFY_SET: settime})]
+    res = c.compound(ops)
+    check(res, NFS4ERR_INVAL,
+          "SETATTR(FATTR4_TIME_MODIFY_SET) with nseconds=1E9")
+
+@ported40
+def testUnsupportedFile(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT11r
+    """
+    c = env.c1
+    c.init_connection()
+    c.create_confirm(t.word())
+    _try_unsupported(t, env, c.homedir + [t.word()])
+
+@ported40
+def testUnsupportedDir(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr dir all ported40
+    XDEPEND: MKDIR
+    CODE: SATT11d
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testUnsupportedLink(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr symlink all ported40
+    XDEPEND: MKLINK
+    CODE: SATT11a
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4LNK)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testUnsupportedBlock(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr block all ported40
+    XDEPEND: MKBLK
+    CODE: SATT11b
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4BLK)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testUnsupportedChar(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr char all ported40
+    XDEPEND: MKCHAR
+    CODE: SATT11c
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4CHR)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testUnsupportedFifo(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr fifo all ported40
+    XDEPEND: MKFIFO
+    CODE: SATT11f
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4FIFO)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testUnsupportedSocket(t, env):
+    """SETATTR with unsupported attr should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: setattr socket all ported40
+    XDEPEND: MKSOCK
+    CODE: SATT11s
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    _try_unsupported(t, env, path)
+
+@ported40
+def testMaxSizeFile(t, env):
+    """SETATTR(U64_MAX) of a file should return NFS4_OK or NFS4ERR_FBIG
+
+    FLAGS: setattr all ported40
+    XDEPEND: INIT
+    CODE: SATT12x
+    """
+    maxsize = 0xffffffffffffffff
+    c = env.c1
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    dict = {FATTR4_SIZE: maxsize}
+    ops = c.use_obj(fh) + [c.setattr(dict, stateid)]
+    res = c.compound(ops)
+    check(res, [NFS4_OK, NFS4ERR_FBIG], "SETATTR(U64_MAX) of a file")
+    newsize = c.do_getattr(FATTR4_SIZE, fh)
+    if newsize != maxsize:
+        check(res, [NFS4ERR_INVAL, NFS4ERR_FBIG],
+                "File size is %i; SETATTR" % newsize)
+
+@ported40
+def testSizeDir(t, env):
+    """SETATTR(_SIZE) of a directory should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr dir all ported40
+    XDEPEND: MKDIR
+    CODE: SATT12d
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 allows ISDIR/SYMLINK here.  RFC 8881 section 15.2 gives SETATTR
+    # neither, and section 15.1.2.9 says WRONG_TYPE is returned for a type
+    # that is invalid for the operation.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(_SIZE) of a directory")
+
+@ported40
+def testSizeLink(t, env):
+    """SETATTR(FATTR4_SIZE) of a non-file object should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr symlink all ported40
+    XDEPEND: MKLINK
+    CODE: SATT12a
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4LNK)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 allows ISDIR/SYMLINK here.  RFC 8881 section 15.2 gives SETATTR
+    # neither, and section 15.1.2.9 says WRONG_TYPE is returned for a type
+    # that is invalid for the operation.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(FATTR4_SIZE) of a symlink")
+
+@ported40
+def testSizeBlock(t, env):
+    """SETATTR(FATTR4_SIZE) of a non-file object should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr block all ported40
+    XDEPEND: MKBLK
+    CODE: SATT12b
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4BLK)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 has no WRONG_TYPE.  RFC 8881 section 15.1.2.9 says it replaces
+    # the NFSv4.0 INVAL for an invalid object type.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(FATTR4_SIZE) of a block device")
+
+@ported40
+def testSizeChar(t, env):
+    """SETATTR(FATTR4_SIZE) of a non-file object should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr char all ported40
+    XDEPEND: MKCHAR
+    CODE: SATT12c
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4CHR)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 has no WRONG_TYPE.  RFC 8881 section 15.1.2.9 says it replaces
+    # the NFSv4.0 INVAL for an invalid object type.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(FATTR4_SIZE) of a character device")
+
+@ported40
+def testSizeFifo(t, env):
+    """SETATTR(FATTR4_SIZE) of a non-file object should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr fifo all ported40
+    XDEPEND: MKFIFO
+    CODE: SATT12f
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4FIFO)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 has no WRONG_TYPE.  RFC 8881 section 15.1.2.9 says it replaces
+    # the NFSv4.0 INVAL for an invalid object type.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(FATTR4_SIZE) of a fifo")
+
+@ported40
+def testSizeSocket(t, env):
+    """SETATTR(FATTR4_SIZE) of a non-file object should return NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL or NFS4ERR_BAD_STATEID
+
+    FLAGS: setattr socket all ported40
+    XDEPEND: MKSOCK
+    CODE: SATT12s
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_SIZE: 0})]
+    res = c.compound(ops)
+    # 4.0 has no WRONG_TYPE.  RFC 8881 section 15.1.2.9 says it replaces
+    # the NFSv4.0 INVAL for an invalid object type.
+    check(res, [NFS4ERR_WRONG_TYPE, NFS4ERR_INVAL, NFS4ERR_BAD_STATEID],
+          "SETATTR(FATTR4_SIZE) of a socket")
+
+@ported40
+def testInodeLocking(t, env):
+    """SETATTR: This causes printk message due to inode locking bug
+
+    log shows - nfsd: inode locked twice during operation.
+    Sporadic system crashes can occur after running this test
+
+    FLAGS: setattr all ported40
+    XDEPEND: MODE MKDIR MKFILE
+    CODE: SATT13
+    """
+    #t.fail("Test set to fail without running.  Currently causes "
+    #       "inode corruption leading to sporadic system crashes.")
+    c = env.c1
+    c.init_connection()
+    basedir = c.homedir + [t.word()]
+    res = c.create_obj(basedir)
+    check(res)
+    fh, stateid = c.create_confirm(t.word(), basedir + [b'file'])
+
+    # In a single compound statement, setattr on dir and then
+    # do a state operation on a file in dir (like write or remove)
+    ops = c.use_obj(basedir) + [c.setattr({FATTR4_MODE:0o754})]
+    ops += [op.lookup(b'file'), op.write(stateid, 0, 0, b'blahblah')]
+    res = c.compound(ops)
+    check(res, msg="SETATTR on dir and state operation on file in dir")
+
+@ported40
+def testChange(t, env):
+    """SETATTR(MODE) should change changeattr
+
+    FLAGS: setattr all ported40
+    XDEPEND: MODE MKFILE
+    CODE: SATT14
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    change = c.do_getattr(FATTR4_CHANGE, fh)
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_MODE: 0o740})]
+    res = c.compound(ops)
+    check(res)
+    change2 = c.do_getattr(FATTR4_CHANGE, fh)
+    if change == change2:
+        t.fail("change attribute not affected by SETATTR(mode)")
+
+@ported40
+def testChangeGranularity(t, env):
+    """Rapidly repeated SETATTR(MODE) should change changeattr
+
+    FLAGS: setattr all ported40
+    XDEPEND: MODE MKFILE
+    CODE: SATT15
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    ops = c.use_obj(fh) + [c.getattr([FATTR4_CHANGE])] \
+        + [c.setattr({FATTR4_MODE: 0o740})] + [c.getattr([FATTR4_CHANGE])] \
+        + [c.setattr({FATTR4_MODE: 0o741})] + [c.getattr([FATTR4_CHANGE])] \
+        + [c.setattr({FATTR4_MODE: 0o742})] + [c.getattr([FATTR4_CHANGE])] \
+        + [c.setattr({FATTR4_MODE: 0o743})] + [c.getattr([FATTR4_CHANGE])]
+    res = c.compound(ops)
+    check(res)
+    chattr1 = res.resarray[1].obj_attributes
+    chattr2 = res.resarray[3].obj_attributes
+    chattr3 = res.resarray[5].obj_attributes
+    chattr4 = res.resarray[7].obj_attributes
+    if chattr1 == chattr2 or chattr2 == chattr3 or chattr3 == chattr4:
+        t.fail("consecutive SETATTR(mode)'s don't all change change attribute")
+
+@ported40
+def testEmptyPrincipal(t, env):
+    """Setting owner with zero length principal must fail
+
+    FLAGS: setattr all ported40
+    XDEPEND: MKFILE
+    CODE: SATT16
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_OWNER: b''})]
+    res = c.compound(ops)
+    # pynfs takes the strictest reading.  RFC 8881 section 5.9 does not say
+    # what an empty principal gives, so BADOWNER is also plausible.
+    check(res, NFS4ERR_INVAL, "Setting empty owner")
+
+
+@ported40
+def testEmptyGroupPrincipal(t, env):
+    """Setting owner group with zero length principal must fail
+
+    FLAGS: setattr all ported40
+    XDEPEND: MKFILE
+    CODE: SATT17
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    ops = c.use_obj(path) + [c.setattr({FATTR4_OWNER_GROUP: b''})]
+    res = c.compound(ops)
+    # pynfs takes the strictest reading.  RFC 8881 section 5.9 does not say
+    # what an empty principal gives, so BADOWNER is also plausible.
+    check(res, NFS4ERR_INVAL, "Setting empty owner_group")
+
+
+@ported40
+def testMixed(t, env):
+    """SETATTR(FATTR4_SIZE + FATTR4_OWNER) on file with stateid = 0
+
+    FLAGS: setattr file all ported40
+    XDEPEND: MKFILE
+    CODE: SATT18
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    _set_mixed(t, c, fh)
+
+@ported40
+def testSetattrModeWithACL(t, env):
+    """SETATTR with both MODE and ACL attributes
+
+    Per RFC 8881 Section 6.4.1.3, when both MODE and ACL are set together,
+    both are processed, but the final mode is derived from the ACL and may
+    differ from the requested MODE. The requested MODE is varied from one
+    that the ACL widens to one more restrictive than the ACL grants.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT19
+    """
+    c = env.c1
+    c.init_connection()
+    acl = nfs4acl.make_test_acl()
+
+    for mode in (0o640, 0o600, 0o400):
+        fh, stateid = c.create_confirm(t.word() + (b"_%o" % mode))
+
+        # Set both MODE and ACL in a single SETATTR
+        attrs = {FATTR4_MODE: mode, FATTR4_ACL: acl}
+        ops = c.use_obj(fh) + [c.setattr(attrs)]
+        res = c.compound(ops)
+        check(res, msg="SETATTR with MODE 0%o and ACL" % mode)
+
+        # Check which attributes were actually set by examining the reply bitmask
+        attrsset = bitmap2list(res.resarray[-1].attrsset)
+
+        # Verify both MODE and ACL were set (processed)
+        if FATTR4_MODE not in attrsset:
+            t.fail("MODE not in attrsset, but MODE 0%o was requested" % mode)
+        if FATTR4_ACL not in attrsset:
+            t.fail("ACL not in attrsset, but ACL was requested with MODE 0%o"
+                   % mode)
+
+        # Verify ACL was set correctly and the mode derived from it
+        attrs_dict = c.do_getattrdict(fh, [FATTR4_ACL, FATTR4_MODE])
+        try:
+            nfs4acl.verify_mode_and_acl(attrs_dict, acl,
+                                        "SETATTR with MODE 0%o" % mode)
+        except AssertionError as e:
+            t.fail(str(e))
+
+@ported40
+def testSetattrACLThenMode(t, env):
+    """SETATTR MODE+ACL together vs ACL then MODE separately
+
+    Per RFC 8881 sections 6.4.1.1-6.4.1.3, when MODE and ACL are set
+    together in a single SETATTR, the server computes the final mode
+    from the ACL (the MODE attribute is effectively ignored). When
+    ACL is set first and MODE is set in a separate operation, the
+    final mode is the explicitly-set MODE value.
+
+    This test verifies this difference by using a MODE (0o755) that
+    differs from the ACL-derived mode (0o644).
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT22
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Create two test files
+    fh1, stateid1 = c.create_confirm(t.word() + b"_1")
+    fh2, stateid2 = c.create_confirm(t.word() + b"_2")
+
+    # make_test_acl() derives to mode 0o644 (rw-r--r--)
+    acl = nfs4acl.make_test_acl()
+    acl_derived_mode = acl2mode_rfc8881(acl)
+
+    # Use a different mode to demonstrate the RFC-defined difference
+    explicit_mode = 0o755
+
+    # File 1: Set MODE and ACL together
+    # Per RFC 8881 Section 6.4.1.2, mode is derived from ACL (MODE ignored)
+    attrs = {FATTR4_MODE: explicit_mode, FATTR4_ACL: acl}
+    ops = c.use_obj(fh1) + [c.setattr(attrs)]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with MODE and ACL together")
+
+    # File 2: Set ACL first, then MODE separately
+    # Per RFC 8881 Section 6.4.1.1, final mode is the explicit MODE value
+    ops = c.use_obj(fh2) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with ACL")
+
+    ops = c.use_obj(fh2) + [c.setattr({FATTR4_MODE: explicit_mode})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with MODE after ACL")
+
+    # Verify the modes differ as expected per RFC 8881
+    attrs1 = c.do_getattrdict(fh1, [FATTR4_MODE, FATTR4_ACL])
+    attrs2 = c.do_getattrdict(fh2, [FATTR4_MODE, FATTR4_ACL])
+
+    mode1 = attrs1[FATTR4_MODE] & 0o777
+    mode2 = attrs2[FATTR4_MODE] & 0o777
+
+    # File 1 (MODE+ACL together): mode should be derived from ACL
+    if mode1 != acl_derived_mode:
+        t.fail("MODE+ACL together: expected ACL-derived mode 0%o, got 0%o"
+               % (acl_derived_mode, mode1))
+
+    # File 2 (ACL then MODE): mode should be explicit MODE value
+    if mode2 != explicit_mode:
+        t.fail("ACL then MODE: expected explicit mode 0%o, got 0%o"
+               % (explicit_mode, mode2))
+
+@ported40
+def testSetattrACLModeDeriveBasic(t, env):
+    """SETATTR(ACL) should derive mode per RFC 8881 Section 6.3.2
+
+    Test basic mode derivation from ACL when setting ACL alone.
+    The mode's permission bits should match what is computed from the ACL.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT23
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    fh, stateid = c.create_confirm(t.word())
+
+    # Create ACL: OWNER@ gets read+write+execute, others get nothing
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_DENIED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"GROUP@"),
+        nfsace4(ACE4_ACCESS_DENIED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"EVERYONE@")
+    ]
+
+    # Set ACL only (not MODE)
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with ACL only")
+
+    # Get resulting mode
+    attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+    returned_mode = attrs[FATTR4_MODE] & 0o777
+
+    # Compute expected mode from the requested ACL per RFC 8881 Section 6.3.2
+    expected_mode = acl2mode_rfc8881(acl)
+
+    if returned_mode != expected_mode:
+        t.fail("Mode (0%o) does not match RFC 8881 Section 6.3.2 derivation "
+               "from ACL (expected 0%o)" % (returned_mode, expected_mode))
+
+@ported40
+def testSetattrACLModeDeriveWriteBits(t, env):
+    """SETATTR(ACL) write bit requires BOTH WRITE_DATA and APPEND_DATA
+
+    Per RFC 8881 Section 6.3.2, the write mode bit should only be set if BOTH
+    ACE4_WRITE_DATA and ACE4_APPEND_DATA are present in the ACL.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT24
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Test 1: Only WRITE_DATA (no APPEND_DATA) - write bit should NOT be set
+    fh1, stateid1 = c.create_confirm(t.word() + b"_1")
+    acl1 = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_WRITE_DATA,  # Missing APPEND_DATA
+                b"OWNER@")
+    ]
+    ops = c.use_obj(fh1) + [c.setattr({FATTR4_ACL: acl1})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with only WRITE_DATA")
+
+    attrs1 = c.do_getattrdict(fh1, [FATTR4_MODE, FATTR4_ACL])
+    mode1 = attrs1[FATTR4_MODE] & 0o777
+    expected_mode1 = acl2mode_rfc8881(acl1)
+
+    if mode1 != expected_mode1:
+        t.fail("Mode (0%o) with only WRITE_DATA does not match expected (0%o). "
+               "Write bit should NOT be set without APPEND_DATA." %
+               (mode1, expected_mode1))
+
+    # Test 2: Only APPEND_DATA (no WRITE_DATA) - write bit should NOT be set
+    fh2, stateid2 = c.create_confirm(t.word() + b"_2")
+    acl2 = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_APPEND_DATA,  # Missing WRITE_DATA
+                b"OWNER@")
+    ]
+    ops = c.use_obj(fh2) + [c.setattr({FATTR4_ACL: acl2})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with only APPEND_DATA")
+
+    attrs2 = c.do_getattrdict(fh2, [FATTR4_MODE, FATTR4_ACL])
+    mode2 = attrs2[FATTR4_MODE] & 0o777
+    expected_mode2 = acl2mode_rfc8881(acl2)
+
+    if mode2 != expected_mode2:
+        t.fail("Mode (0%o) with only APPEND_DATA does not match expected (0%o). "
+               "Write bit should NOT be set without WRITE_DATA." %
+               (mode2, expected_mode2))
+
+    # Test 3: Both WRITE_DATA and APPEND_DATA - write bit SHOULD be set
+    fh3, stateid3 = c.create_confirm(t.word() + b"_3")
+    acl3 = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_WRITE_DATA | ACE4_APPEND_DATA,  # Both present
+                b"OWNER@")
+    ]
+    ops = c.use_obj(fh3) + [c.setattr({FATTR4_ACL: acl3})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with both WRITE_DATA and APPEND_DATA")
+
+    attrs3 = c.do_getattrdict(fh3, [FATTR4_MODE, FATTR4_ACL])
+    mode3 = attrs3[FATTR4_MODE] & 0o777
+    expected_mode3 = acl2mode_rfc8881(acl3)
+
+    if mode3 != expected_mode3:
+        t.fail("Mode (0%o) with WRITE_DATA+APPEND_DATA does not match "
+               "expected (0%o)" % (mode3, expected_mode3))
+
+@ported40
+def testSetattrACLModeDeriveAllowDeny(t, env):
+    """SETATTR(ACL) with ALLOW/DENY interaction
+
+    Test that ACL evaluation order is correct when mixing ALLOW and DENY ACEs.
+    Per RFC 8881 Section 6.3.2, evaluate ACEs in order, with earlier ACEs taking
+    precedence.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT25
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Test: ALLOW first, then DENY - the ALLOW should win
+    fh, stateid = c.create_confirm(t.word())
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_DENIED_ACE_TYPE, 0,
+                ACE4_READ_DATA,  # This should be ignored (already allowed)
+                b"OWNER@")
+    ]
+
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with ALLOW then DENY")
+
+    attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+    returned_mode = attrs[FATTR4_MODE] & 0o777
+    expected_mode = acl2mode_rfc8881(acl)
+
+    if returned_mode != expected_mode:
+        t.fail("Mode (0%o) with ALLOW/DENY does not match expected (0%o). "
+               "First ACE should take precedence." % (returned_mode, expected_mode))
+
+@ported40
+def testSetattrACLModeDeriveEveryone(t, env):
+    """SETATTR(ACL) with EVERYONE@ affecting all identifiers
+
+    Test that EVERYONE@ ACEs are considered when evaluating permissions
+    for OWNER@ and GROUP@ per RFC 8881 Section 6.3.2.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT26
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # EVERYONE@ gets read, specific OWNER@ gets nothing extra
+    # Final result: OWNER@ should have read (from EVERYONE@)
+    fh, stateid = c.create_confirm(t.word())
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"EVERYONE@")
+    ]
+
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with only EVERYONE@")
+
+    attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+    returned_mode = attrs[FATTR4_MODE] & 0o777
+    expected_mode = acl2mode_rfc8881(acl)
+
+    if returned_mode != expected_mode:
+        t.fail("Mode (0%o) does not match expected (0%o). "
+               "EVERYONE@ should affect all mode bits." %
+               (returned_mode, expected_mode))
+
+@ported40
+def testSetattrACLModeDeriveComplex(t, env):
+    """SETATTR(ACL) with complex ACL including multiple identifiers
+
+    Test mode derivation with a more realistic ACL including OWNER@,
+    GROUP@, and EVERYONE@ with various permissions.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT27
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    fh, stateid = c.create_confirm(t.word())
+
+    # Create a complex ACL:
+    # OWNER@: read + write + execute
+    # GROUP@: read + execute (no write)
+    # EVERYONE@: read only
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_EXECUTE,
+                b"GROUP@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"EVERYONE@")
+    ]
+
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with complex ACL")
+
+    attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+    returned_mode = attrs[FATTR4_MODE] & 0o777
+    expected_mode = acl2mode_rfc8881(acl)
+
+    if returned_mode != expected_mode:
+        t.fail("Mode (0%o) does not match RFC 8881 Section 6.3.2 derivation "
+               "from complex ACL (expected 0%o)" %
+               (returned_mode, expected_mode))
+
+@ported40
+def testSetattrACLIndependentOfMode(t, env):
+    """SETATTR(ACL) outcome should not depend on existing mode bits
+
+    Per RFC 8881 Section 6.4.1.2, when setting ACL without mode, the ACL should
+    be set as given. The existing mode should not affect the ACL that gets
+    stored. This test verifies that setting the same ACL on files with
+    different initial modes results in identical ACLs being stored.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT28
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Create the same ACL to use for all files
+    # OWNER@: read + write, GROUP@: read, EVERYONE@: nothing
+    test_acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"GROUP@")
+    ]
+
+    # Test with various initial mode values
+    initial_modes = [0o600, 0o644, 0o755, 0o777, 0o400, 0o000]
+    files = []
+
+    # Create files with different initial modes
+    for initial_mode in initial_modes:
+        fh, stateid = c.create_confirm(t.word() + (b"_%o" % initial_mode))
+
+        # Set initial mode
+        ops = c.use_obj(fh) + [c.setattr({FATTR4_MODE: initial_mode})]
+        res = c.compound(ops)
+        check(res, msg="Setting initial mode to 0%o" % initial_mode)
+
+        files.append((fh, initial_mode))
+
+    # Now set the same ACL on all files
+    for fh, initial_mode in files:
+        ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: test_acl})]
+        res = c.compound(ops)
+        check(res, msg="SETATTR ACL on file with initial mode 0%o" % initial_mode)
+
+    # Retrieve the ACLs that were actually stored
+    acls = []
+    for fh, initial_mode in files:
+        attrs = c.do_getattrdict(fh, [FATTR4_ACL])
+        acls.append((initial_mode, attrs[FATTR4_ACL]))
+
+    # Helper function to compare ACLs (comparing ACE lists)
+    def acl_equal(acl1, acl2):
+        """Compare two ACLs for equality"""
+        if len(acl1) != len(acl2):
+            return False
+        for ace1, ace2 in zip(acl1, acl2):
+            if (ace1.type != ace2.type or
+                ace1.flag != ace2.flag or
+                ace1.access_mask != ace2.access_mask or
+                ace1.who != ace2.who):
+                return False
+        return True
+
+    def acl_to_string(acl):
+        """Convert ACL to readable string for error messages"""
+        aces = []
+        for ace in acl:
+            type_str = "ALLOW" if ace.type == ACE4_ACCESS_ALLOWED_ACE_TYPE else "DENY"
+            aces.append("<%s:%s:0x%x:0x%x>" %
+                       (type_str, ace.who.decode(), ace.access_mask, ace.flag))
+        return "[" + ", ".join(aces) + "]"
+
+    # Compare all ACLs - they should all be identical
+    reference_mode, reference_acl = acls[0]
+    for initial_mode, acl in acls[1:]:
+        if not acl_equal(reference_acl, acl):
+            t.fail("ACLs differ based on initial mode! "
+                   "File with mode 0%o has ACL %s, "
+                   "but file with mode 0%o has ACL %s. "
+                   "RFC 8881 Section 6.4.1.2: ACL should be set as given, "
+                   "independent of existing mode." %
+                   (reference_mode, acl_to_string(reference_acl),
+                    initial_mode, acl_to_string(acl)))
+
+    # Also verify that the mode derived from the ACL is consistent
+    modes = []
+    for initial_mode, acl in acls:
+        derived_mode = acl2mode_rfc8881(acl)
+        modes.append(derived_mode)
+
+    if len(set(modes)) != 1:
+        mode_str = ", ".join("0%o (from initial 0%o)" % (m, acls[i][0])
+                             for i, m in enumerate(modes))
+        t.fail("ACLs derive to different modes: %s. "
+               "This suggests ACLs were stored differently based on initial mode." %
+               mode_str)
+
+@ported40
+def testSetattrACLIndependentModeHighBits(t, env):
+    """SETATTR(ACL) should preserve high-order mode bits (SUID/SGID/SVTX)
+
+    Per RFC 8881 Section 6.4.1.2, when setting ACL without mode, the three
+    high-order bits of mode (SUID, SGID, SVTX) SHOULD remain unchanged.
+    Only the low-order nine permission bits should be modified.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT29
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Create ACL to set
+    test_acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"GROUP@")
+    ]
+
+    # Test with different high-order bits set
+    test_cases = [
+        (0o4755, "SUID"),      # Set-user-ID
+        (0o2755, "SGID"),      # Set-group-ID
+        (0o1755, "SVTX"),      # Sticky bit
+        (0o6755, "SUID+SGID"), # Both SUID and SGID
+        (0o7755, "ALL"),       # All three bits
+    ]
+
+    # Preserving the high-order bits is a SHOULD, so collect violations
+    # and warn once the MUST checks below have run for every case
+    not_preserved = []
+    for initial_mode, description in test_cases:
+        fh, stateid = c.create_confirm(t.word() + (b"_%s" % description.encode()))
+
+        # Set initial mode with high-order bits
+        ops = c.use_obj(fh) + [c.setattr({FATTR4_MODE: initial_mode})]
+        res = c.compound(ops)
+        check(res, msg="Setting initial mode 0%o (%s)" % (initial_mode, description))
+
+        # Verify the mode was set
+        before_attrs = c.do_getattrdict(fh, [FATTR4_MODE])
+        before_mode = before_attrs[FATTR4_MODE] & 0o7777
+
+        # Set ACL only (not mode)
+        ops = c.use_obj(fh) + [c.setattr({FATTR4_ACL: test_acl})]
+        res = c.compound(ops)
+        check(res, msg="SETATTR ACL on file with %s" % description)
+
+        # Check that high-order bits are preserved
+        after_attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+        after_mode = after_attrs[FATTR4_MODE] & 0o7777
+
+        # Extract high-order bits (SUID, SGID, SVTX)
+        before_high = before_mode & 0o7000
+        after_high = after_mode & 0o7000
+
+        if before_high != after_high:
+            not_preserved.append("%s: before=0%o, after=0%o" %
+                                 (description, before_mode, after_mode))
+
+        # Verify low-order bits match ACL derivation
+        after_low = after_mode & 0o777
+        expected_low = acl2mode_rfc8881(test_acl)
+
+        if after_low != expected_low:
+            t.fail("Low-order mode bits (0%o) don't match RFC 8881 Section 6.3.2 "
+                   "derivation (expected 0%o) for %s" %
+                   (after_low, expected_low, description))
+
+    if not_preserved:
+        t.pass_warn("High-order mode bits not preserved (RFC 8881 Section "
+                    "6.4.1.2: SHOULD remain unchanged): %s" %
+                    "; ".join(not_preserved))
+
+@ported40
+def testSetattrModeACLattrsset(t, env):
+    """SETATTR(MODE+ACL) should indicate which attributes were actually set
+
+    Per RFC 8881 Section 6.4.1.3, when both MODE and ACL are set together, the
+    server processes MODE first, then ACL (which may modify the mode).
+    The attrsset bitmap indicates which attributes were actually set.
+    This test verifies the attrsset bitmap and final mode consistency.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT30
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    fh, stateid = c.create_confirm(t.word())
+
+    # Create an ACL that will derive to a specific mode (0754)
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                b"OWNER@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_EXECUTE,
+                b"GROUP@"),
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"EVERYONE@")
+    ]
+
+    # Request a different mode (0640)
+    requested_mode = 0o640
+
+    # Set both MODE and ACL together
+    attrs = {FATTR4_MODE: requested_mode, FATTR4_ACL: acl}
+    ops = c.use_obj(fh) + [c.setattr(attrs)]
+    res = c.compound(ops)
+    check(res, msg="SETATTR with MODE and ACL together")
+
+    # Check the attrsset bitmap
+    attrsset = bitmap2list(res.resarray[-1].attrsset)
+
+    # Get the final attributes
+    final_attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+    final_mode = final_attrs[FATTR4_MODE] & 0o777
+
+    # Both attributes were processed, so both must appear in attrsset
+    if FATTR4_MODE not in attrsset:
+        t.fail("MODE not in attrsset, but MODE was requested")
+    if FATTR4_ACL not in attrsset:
+        t.fail("ACL not in attrsset, but ACL was requested")
+
+    # Per RFC 8881 Section 6.4.1.3, ACL processing modifies the mode, so
+    # the final mode matches the ACL derivation, not the requested mode
+    acl_derived_mode = acl2mode_rfc8881(acl)
+    if final_mode != acl_derived_mode:
+        t.fail("Final mode (0%o) does not match ACL-derived mode (0%o)" %
+               (final_mode, acl_derived_mode))
+
+@ported40
+def testSetattrModeACLConflict(t, env):
+    """SETATTR(MODE+ACL) when MODE and ACL would produce different permissions
+
+    Test the interaction when the requested MODE differs significantly from
+    what the ACL would derive. Per RFC 8881 Section 6.4.1.3, MODE is applied first,
+    then ACL is applied (possibly changing the final mode).
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT31
+    """
+    from nfs4acl import acl2mode_rfc8881
+    c = env.c1
+    c.init_connection()
+
+    # Test multiple conflict scenarios
+    test_cases = [
+        # (requested_mode, ACL, description)
+        (0o777, [  # Request all permissions
+            nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                    ACE4_READ_DATA,  # But ACL only grants read
+                    b"OWNER@")
+        ], "MODE=0777 but ACL grants only read"),
+
+        (0o000, [  # Request no permissions
+            nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                    ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                    b"OWNER@")  # But ACL grants everything
+        ], "MODE=0000 but ACL grants rwx"),
+
+        (0o644, [  # Request read for all, write for owner
+            nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                    ACE4_EXECUTE,  # But ACL only grants execute
+                    b"OWNER@")
+        ], "MODE=0644 but ACL grants only execute"),
+    ]
+
+    for requested_mode, acl, description in test_cases:
+        fh, stateid = c.create_confirm(t.word() + ("_%o" % requested_mode).encode())
+
+        # Set both MODE and ACL together
+        attrs = {FATTR4_MODE: requested_mode, FATTR4_ACL: acl}
+        ops = c.use_obj(fh) + [c.setattr(attrs)]
+        res = c.compound(ops)
+        check(res, msg="SETATTR MODE+ACL: %s" % description)
+
+        # Get final attributes
+        final_attrs = c.do_getattrdict(fh, [FATTR4_MODE, FATTR4_ACL])
+        final_mode = final_attrs[FATTR4_MODE] & 0o777
+
+        # Verify final mode matches derivation from the requested ACL
+        expected_mode = acl2mode_rfc8881(acl)
+
+        if final_mode != expected_mode:
+            t.fail("Test case '%s': final mode (0%o) doesn't match "
+                   "ACL-derived mode (0%o). Per RFC 8881 Section 6.4.1.3, "
+                   "ACL should be set as given and mode derived from it." %
+                   (description, final_mode, expected_mode))
+
+@ported40
+def testSetattrACLNamedPrincipals(t, env):
+    """SETATTR(ACL) with named principals should preserve them
+
+    Per RFC 8881 Section 6.4.1.3: "the ACL attribute is set as given."
+    When an ACL contains named principals (not OWNER@/GROUP@/EVERYONE@),
+    the server must preserve those exact principals in the stored ACL,
+    not convert them to special identifiers. For SETATTR(ACL) alone,
+    Section 6.4.1.2 makes this a SHOULD, so that case only warns.
+
+    FLAGS: setattr acl all ported40
+    XDEPEND: MODE ACL0
+    CODE: SATT32
+    """
+    c = env.c1
+    c.init_connection()
+
+    # First create a file and get its owner and group
+    temp_fh, temp_stateid = c.create_confirm(t.word() + b"_temp")
+    attrs = c.do_getattrdict(temp_fh, [FATTR4_OWNER, FATTR4_OWNER_GROUP])
+    current_owner = attrs[FATTR4_OWNER]
+    current_group = attrs[FATTR4_OWNER_GROUP]
+
+    # Test 1: SETATTR(ACL) with named principals only
+    fh1, stateid1 = c.create_confirm(t.word() + b"_acl_only")
+
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA,
+                current_owner),  # Named principal, not OWNER@
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, ACE4_IDENTIFIER_GROUP,
+                ACE4_READ_DATA,
+                current_group)  # Named principal, not GROUP@
+    ]
+
+    ops = c.use_obj(fh1) + [c.setattr({FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR ACL with named principals")
+
+    # Verify ACL was preserved with named principals. Setting the ACL as
+    # given is a SHOULD in RFC 8881 Section 6.4.1.2, so hold the warning
+    # until test 2 has run.
+    returned_attrs = c.do_getattrdict(fh1, [FATTR4_ACL])
+    acl_only_warning = None
+    try:
+        nfs4acl.verify_acl(returned_attrs[FATTR4_ACL], acl)
+    except AssertionError as e:
+        acl_only_warning = ("%s. Server did not set the ACL as given "
+                            "(RFC 8881 Section 6.4.1.2: SHOULD)" % e)
+
+    # Test 2: SETATTR(MODE+ACL) with named principals
+    fh2, stateid2 = c.create_confirm(t.word() + b"_mode_acl")
+
+    mode = 0o755
+    acl = [
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA | ACE4_WRITE_DATA | ACE4_APPEND_DATA | ACE4_EXECUTE,
+                current_owner),  # Named principal
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, ACE4_IDENTIFIER_GROUP,
+                ACE4_READ_DATA | ACE4_EXECUTE,
+                current_group),  # Named principal
+        nfsace4(ACE4_ACCESS_ALLOWED_ACE_TYPE, 0,
+                ACE4_READ_DATA,
+                b"EVERYONE@")  # Special identifier is fine
+    ]
+
+    ops = c.use_obj(fh2) + [c.setattr({FATTR4_MODE: mode, FATTR4_ACL: acl})]
+    res = c.compound(ops)
+    check(res, msg="SETATTR MODE+ACL with named principals")
+
+    # Verify ACL was preserved
+    returned_attrs = c.do_getattrdict(fh2, [FATTR4_ACL])
+    try:
+        nfs4acl.verify_acl(returned_attrs[FATTR4_ACL], acl)
+    except AssertionError as e:
+        t.fail("%s. Server did not set the ACL as given, "
+               "violating RFC 8881 Section 6.4.1.3" % e)
+
+    if acl_only_warning:
+        t.pass_warn(acl_only_warning)
-- 
2.54.0 (Apple Git-157)

