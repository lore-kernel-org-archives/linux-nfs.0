Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199693;
	b=4cBAtbbiJNSGWCy0wjEILjkUvOMy6ctoIXy979wSSkDt++46zweKGsrO/U1mx4wYWfAF
	 pN9RNULRjcJO8khlZpYG8zQBK5Jr8DDALqMa9Uxtc0gpLkVeOq4i9QVs6tMZHdJZikbhv
	 ri/1zouyU7RCeUYVDVDWaJlNczEKUOOql2yZvJBDu9vCUfv6eCPgGSRfhxSOcJgI+yboC
	 wVs4vq5SQHGRRGNk/FyABkUcFRzPRuD8xVN/pHRSWrtdCC5MlaUq/6WlcH9gmLiTwHJH0
	 n001wQDqT3IzAI46rZJ5UwvqeMOMhiOhlj/7T+XRm5M/WBXxJspxqioliua0gle+Ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fEVLHD5x8fXhLtrv/X7hVpqb101awlZnHWCwbcN0+g4=;
	b=J7lm4LpqiyzdJtUOVTqh2xqr2Kpy1HxPYtsBIXeUrT8Km5y90oE112nUuSGVnn7ycCK/
	 WqD4Khxkt2sfRvowC65h17m0tIbibhG6sD+5UScZvR9w8NStk5CQKWxZGl48AKsBqk1nk
	 TRQ3tlDqMlZXJl/XLF0ybId+e8ErGN4zDGIwXcvatULZXPeldC6c1fv3PhIsmK8TmKe0U
	 j4En+utlmVjJCpXGj7jyn5Hy+IJv9/bwXGRAF1sGzSHsdokNVY+N4ChBlAq83b9O5x4Iz
	 hQyOWxDdTNCmoQkDbwICO3WdBnrAi9FpiymeiR++tJE7UCMrmeRViLwL7fydw24AhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESdTU8Tu;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275D9606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESdTU8Tu
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1091973eec.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199692; x=1797804492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEVLHD5x8fXhLtrv/X7hVpqb101awlZnHWCwbcN0+g4=;
        b=ESdTU8Tuvtb9iEzUwX9kIKcGHzY4xbK1N3aN809jZZ/61sd0GaJR4Fn5r0UWaWFt+y
         +dQy3o06bEUSpqUqNaXccu8IaGAGRlzU1IhRRCmcQRnE8KXoEtERyEoONDemdJsHeAIm
         vdJWr1bZ98NRxiVoxnlP/YAK4tOrdA/zVOz4m7aRQObNRUfXVb6nWg03hMRn1dLfyF/o
         FMEf+9AdO9Zsek5GOIWmpt1BQT60O5H0azLWwuTwA+mLoPz4QCBkJ29crctPbqcUxUA1
         iUgUtW3qR8Uriq3V7uV3R2n6SPR3vzJNu/KxZXCU4BzmL31yut6cwtOLYv9C0/EsrcVs
         QcwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199692; x=1797804492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fEVLHD5x8fXhLtrv/X7hVpqb101awlZnHWCwbcN0+g4=;
        b=xq93ysw6239udAv/S0pYxoxsk9bQaYH3n8VBZqeb3ZolAOSWlzientXNzd++BCT6Zq
         rKMAGKFFNsjXSQnAsQORGR7ibI2zH5h2mrqUi66GihknecvoxbqlGiWOoyPF3B6Dw9yY
         l5WjUgEwlCYJ9IxTg2Xra6Nb5J8EJMSCtRt9yp9GkUN01xkISyXKFVIRH8sasAruaMqa
         XISXL2cs9RyX9kemfE2K2walw0yi+59XBCRGykWfs9/Cn9mowQzd4yhWAJCVQfaKc8ka
         xBed8qtYD13Dyl/AF+08w2E71eIHv7uxn3LPQ+sqPbTwB5OGccpapjTpgZ74xjx5RET5
         Y8Lg==
X-Gm-Message-State: APuU4Z/wPE5EzTcOJCDnfrw+8IIe+9YAUA/Za46JHaMaWAFIDGe12scL
	8aQog/gWHNDAy6NurvqCorQcZtrYrAIuUIVZCYaCjsNloQz76jTQEj4sYEUm83Od
X-Gm-Gg: AZFdTZdbwzLQKv1jSDAGLxL1ei8HhqwUT7wkrxHOfEMs3Sh1rak1T3eJOkuFlYfWKIJ
	lrGgcZTWVT3wlS3V63XkX1rOMzmm0nbQyrF10QiIDgu7hOc10ZQoplMOJm8gGzfSKgGNphi2a6d
	LPOCucIns3hyq9RJ31kEr/NzZspRmYLthayb3E4erjSfpb2VsSqzwx4MkSF8YFZ1E0BkoNxZaDT
	iZGOgdeoQc3D8h3zZxccuGvMH8/2FXzhjp7VutR1M/teWH34+EgKn7rSGc7U3cUDRbrFKtLbQrP
	z5388JY9jh9AtKduNNIhjotE6nH/TwR6BjiGZ8cbfjAkAP9HMfkqfgMH1djfQ4rbdppWm2HB/Tu
	ZZHZzNizcEyg4qTF1PDQ6EQ4iqxy3xyMfXFPnNoIiCJ9krEchHxLhbUTykp/i5ufHVFHixH0zOb
	KISuum8viD+LkB2DiE+nyg4auEycoRMe+13mg6xeKYwkqZp/RXS2SaXrNvIaDDkZnsoeBEexzNE
	e3KywEsImC8GOyvN/3m+Duk9HHk5nLaBhsZnvcqh2GhNVDc1pVEsxhYBSdmi5bHcyOwEISUkti1
	A5WVorwR82u9jKtpBewbpvUGCmbUNW/El8m95jMvZ1Yh7rpoFY5yIEbaGILqDLhFGy1c3Es9GIe
	2ThWXvejP6PB5SqllKCXw4ZJ5rdgxlA5slNaDHVFtYvF+iJr1aPlRcRkN1C80e6M4oyUSefPz7e
	0IdskN9ZWIWmZAJQ==
X-Received: by 2002:a05:7023:cde:10b0:1b3:afa2:2d7e with SMTP id a92af1059eb24-1b62516257cmr2998901c88.1.1797199692101;
        Sun, 13 Dec 2026 14:08:12 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:11 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 04/12] server41tests: port the filehandle operation tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:29 +0800
Message-ID: <20261213220737.5175-5-evan.champion31@gmail.com>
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

Ports GETFH, PUTFH, PUTPUBFH, PUTROOTFH, SAVEFH and RESTOREFH tests.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py     |   5 ++
 nfs4.1/server41tests/st_getfh.py     |  91 +++++++++++++++++++++
 nfs4.1/server41tests/st_putfh.py     |  32 ++++++++
 nfs4.1/server41tests/st_putpubfh.py  |  49 +++++++++++
 nfs4.1/server41tests/st_putrootfh.py |  20 +++++
 nfs4.1/server41tests/st_restorefh.py | 118 +++++++++++++++++++++++++++
 nfs4.1/server41tests/st_savefh.py    |  20 +++++
 7 files changed, 335 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_getfh.py
 create mode 100644 nfs4.1/server41tests/st_putpubfh.py
 create mode 100644 nfs4.1/server41tests/st_putrootfh.py
 create mode 100644 nfs4.1/server41tests/st_restorefh.py
 create mode 100644 nfs4.1/server41tests/st_savefh.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index e96297f..db094d5 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -17,6 +17,11 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_setattr.py",
            "st_acl.py",
            "st_access.py",
+           "st_restorefh.py",
+           "st_savefh.py",
+           "st_putrootfh.py",
+           "st_putpubfh.py",
+           "st_getfh.py",
            "st_getattr.py",
            "st_getdevicelist.py",
            "st_lookupp.py",
diff --git a/nfs4.1/server41tests/st_getfh.py b/nfs4.1/server41tests/st_getfh.py
new file mode 100644
index 0000000..69efa82
--- /dev/null
+++ b/nfs4.1/server41tests/st_getfh.py
@@ -0,0 +1,91 @@
+# Tests ported from nfs4.0/servertests/st_getfh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+@ported40
+def testFile(t, env):
+    """GETFH on testtree file
+
+    FLAGS: getfh file all ported40
+    XDEPEND: LOOKFILE
+    CODE: GF1r
+    """
+    env.c1.do_getfh(env.opts.usefile)
+
+@ported40
+def testDir(t, env):
+    """GETFH on testtree dir
+
+    FLAGS: getfh dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: GF1d
+    """
+    env.c1.do_getfh(env.opts.usedir)
+
+@ported40
+def testLink(t, env):
+    """GETFH on testtree symlink
+
+    FLAGS: getfh symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: GF1a
+    """
+    env.c1.do_getfh(env.opts.uselink)
+
+@ported40
+def testSocket(t, env):
+    """GETFH on testtree socket
+
+    FLAGS: getfh socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: GF1s
+    """
+    env.c1.do_getfh(env.opts.usesocket)
+
+@ported40
+def testFifo(t, env):
+    """GETFH on testtree fifo
+
+    FLAGS: getfh fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: GF1f
+    """
+    env.c1.do_getfh(env.opts.usefifo)
+
+@ported40
+def testBlock(t, env):
+    """GETFH on testtree block device
+
+    FLAGS: getfh block all ported40
+    XDEPEND: LOOKBLK
+    CODE: GF1b
+    """
+    env.c1.do_getfh(env.opts.useblock)
+
+@ported40
+def testChar(t, env):
+    """GETFH on testtree character device
+
+    FLAGS: getfh char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: GF1c
+    """
+    env.c1.do_getfh(env.opts.usechar)
+
+@ported40
+def testNoFh(t, env):
+    """GETFH should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: getfh emptyfh all ported40
+    XDEPEND:
+    CODE: GF9
+    """
+    c = env.c1
+    ops = [op.getfh()]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOFILEHANDLE, "GETFH with no <cfh>")
diff --git a/nfs4.1/server41tests/st_putfh.py b/nfs4.1/server41tests/st_putfh.py
index dc55d13..6509ef5 100644
--- a/nfs4.1/server41tests/st_putfh.py
+++ b/nfs4.1/server41tests/st_putfh.py
@@ -1,6 +1,7 @@
 from xdrdef.nfs4_const import *
 from .environment import check, fail, use_obj, create_confirm, close_file
 import nfs_ops
+from .compat40 import ported40
 op = nfs_ops.NFS4ops()
 
 def _try_put(t, sess, path):
@@ -95,3 +96,34 @@ def testBadHandle(t, env):
     sess = c.create_session()
     res = sess.compound([op.putfh(b'abc')])
     check(res, NFS4ERR_BADHANDLE, "PUTFH with bad filehandle='abc'")
+
+# Tests ported from nfs4.0/servertests/st_putfh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+
+@ported40
+def testStaleHandle(t, env):
+    """PUTFH which nolonger exists should return NFS4ERR_STALE
+
+    FLAGS: putfh ganesha ported40
+    XDEPEND: MKFILE
+    CODE: PUTFH3
+    """
+    c = env.c1
+    c.init_connection()
+    # Create a stale fh
+    stale_fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), stale_fh, stateid)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res)
+    # Now try to use it; but note a server may still allow use and
+    # that's not necessarily a protocol violation; disabling this test
+    # by default until we think of something better.
+    # RFC 8881 section 4.2.2 says a persistent filehandle MUST give STALE
+    # once the object is removed.  Section 4.2.3 lets a volatile one
+    # differ.  pynfs takes the strictest reading and expects STALE.  The
+    # ganesha flag is the pin for a server that behaves this way.
+    res = c.compound([op.putfh(stale_fh)])
+    check(res, NFS4ERR_STALE, "Using a stale fh")
diff --git a/nfs4.1/server41tests/st_putpubfh.py b/nfs4.1/server41tests/st_putpubfh.py
new file mode 100644
index 0000000..bc38c6b
--- /dev/null
+++ b/nfs4.1/server41tests/st_putpubfh.py
@@ -0,0 +1,49 @@
+# Tests ported from nfs4.0/servertests/st_putpubfh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+@ported40
+def testSupported(t, env):
+    """Do a simple PUTPUBFH
+
+    FLAGS: putpubfh all ported40
+    CODE: PUB1
+    """
+
+    c = env.c1
+    ops = [op.putpubfh()]
+    res = c.compound(ops)
+    check(res)
+
+@ported40
+def testSameAsRoot(t, env):
+    """PUTPUBFH should return same as PUTROOTFH
+
+    Per RFC 2530:
+    The public filehandle and the root filehandle (represented by the
+    PUTROOTFH operation) should be equivalent
+
+    FLAGS: putpubfh all ported40
+    XDEPEND: PUB1
+    CODE: PUB2
+    """
+
+    c = env.c1
+    ops = [op.putpubfh(), op.getfh()]
+    res = c.compound(ops)
+    check(res)
+    pubfh = res.resarray[-1].switch.switch.object
+
+    ops = [op.putrootfh(), op.getfh()]
+    res = c.compound(ops)
+    check(res)
+    rootfh = res.resarray[-1].switch.switch.object
+
+    if rootfh != pubfh:
+        # This is not a failure, since is merely a "should", but will warn about
+        t.pass_warn('Spec says rootfh "should" equal pubfh')
diff --git a/nfs4.1/server41tests/st_putrootfh.py b/nfs4.1/server41tests/st_putrootfh.py
new file mode 100644
index 0000000..deadae3
--- /dev/null
+++ b/nfs4.1/server41tests/st_putrootfh.py
@@ -0,0 +1,20 @@
+# Tests ported from nfs4.0/servertests/st_putrootfh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+@ported40
+def testSupported(t, env):
+    """Do a simple PUTROOTFH
+
+    FLAGS: putrootfh all ported40
+    CODE: ROOT1
+    """
+    c = env.c1
+    ops = [op.putrootfh()]
+    res = c.compound(ops)
+    check(res)
diff --git a/nfs4.1/server41tests/st_restorefh.py b/nfs4.1/server41tests/st_restorefh.py
new file mode 100644
index 0000000..8e0facc
--- /dev/null
+++ b/nfs4.1/server41tests/st_restorefh.py
@@ -0,0 +1,118 @@
+# Tests ported from nfs4.0/servertests/st_restorefh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+def _try_sequence(t, c, path):
+    """Try saving path, looking elsewhere, then restoring path"""
+    ops = c.use_obj(path) + [op.getfh(), op.savefh()]
+    ops += [op.putrootfh()]
+    ops += [op.restorefh(), op.getfh()]
+    res = c.compound(ops)
+    check(res)
+
+    fh1 = res.resarray[-5].switch.switch.object
+    fh2 = res.resarray[-1].switch.switch.object
+    if fh1 != fh2:
+        t.fail("restored FH does not match saved FH")
+
+@ported40
+def testValidFile(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh file all ported40
+    XDEPEND: LOOKFILE
+    CODE: SVFH2r
+    """
+    _try_sequence(t, env.c1, env.opts.usefile)
+
+@ported40
+def testValidDir(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: SVFH2d
+    """
+    _try_sequence(t, env.c1, env.opts.usedir)
+
+@ported40
+def testValidFifo(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: SVFH2f
+    """
+    _try_sequence(t, env.c1, env.opts.usefifo)
+
+@ported40
+def testValidLink(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: SVFH2a
+    """
+    _try_sequence(t, env.c1, env.opts.uselink)
+
+@ported40
+def testValidBlock(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh block all ported40
+    XDEPEND: LOOKBLK
+    CODE: SVFH2b
+    """
+    _try_sequence(t, env.c1, env.opts.useblock)
+
+@ported40
+def testValidChar(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: SVFH2c
+    """
+    _try_sequence(t, env.c1, env.opts.usechar)
+
+@ported40
+def testValidSocket(t, env):
+    """RESTOREFH simple save and restore
+
+    FLAGS: savefh restorefh socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: SVFH2s
+    """
+    _try_sequence(t, env.c1, env.opts.usesocket)
+
+@ported40
+def testNoFh1(t, env):
+    """RESTOREFH without (sfh) or (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: restorefh emptyfh all ported40
+    CODE: RSFH1
+    """
+    c = env.c1
+    res = c.compound([op.restorefh()])
+    # RFC 8881 section 18.27.3: "If there is no saved filehandle, then the
+    # server will return the error NFS4ERR_NOFILEHANDLE."  Section
+    # 15.1.16.4: NFS4ERR_RESTOREFH "has been superseded by
+    # NFS4ERR_NOFILEHANDLE".
+    check(res, NFS4ERR_NOFILEHANDLE, "RESTOREFH with no <cfh>")
+
+@ported40
+def testNoFh2(t, env):
+    """RESTOREFH without (sfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: restorefh emptyfh all ported40
+    CODE: RSFH2
+    """
+    c = env.c1
+    res = c.compound([op.putrootfh(), op.restorefh()])
+    # RFC 8881 section 18.27.3, as in RSFH1
+    check(res, NFS4ERR_NOFILEHANDLE, "RESTOREFH with no <sfh>")
diff --git a/nfs4.1/server41tests/st_savefh.py b/nfs4.1/server41tests/st_savefh.py
new file mode 100644
index 0000000..cf6b288
--- /dev/null
+++ b/nfs4.1/server41tests/st_savefh.py
@@ -0,0 +1,20 @@
+# Tests ported from nfs4.0/servertests/st_savefh.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+# NOTE other tests in restorefh.py
+@ported40
+def testNoFh(t, env):
+    """SAVEFH should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: savefh emptyfh all ported40
+    CODE: SVFH1
+    """
+    c = env.c1
+    res = c.compound([op.savefh()])
+    check(res, NFS4ERR_NOFILEHANDLE, "SAVEFH with no <cfh>")
-- 
2.54.0 (Apple Git-157)

