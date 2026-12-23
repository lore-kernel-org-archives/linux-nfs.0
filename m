Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.23.38.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010559;
	b=Nadbk8WRxO69lWQQ6l/eUej1t5FU8uCgEmazbo+RiNQN6rt+OSpvcIHx9Mm7sFbKbaQt
	 rT/iIxL0kqvHq6aycposeP6YKRlutdZ8SoAoE1nxBUGW/FUfwiKqYAm9jxZGzXSrndDfF
	 l0DHaQ3RMfrgfumJk/qWsi8szi2nXsL1XLE0vBpHXopreeYdc7nFcAk0VGOxdplP4lU1q
	 5QEH3rO8H7h86bVYi4crNlkT+o0FKtVYfg5EAyyaLVOXFX+qL72fDFx9NHyd4C/tL0JuG
	 AzwXEy5ioqzuXmq7uG8P/Dn6ZBTCJU50Rh4AoHmUrYDzzRanJIBJ6ngqljsSU6IeTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010559;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Synology-Spam-Status:X-Synology-Spam-Flag:X-Synology-Virus-Status:
	 X-Synology-MCP-Status:X-Synology-Auth:Content-Type;
	bh=ofSal4FF+i6us7pI1/8OJr2SgOV4bATncXAczYIA1UI=;
	b=mOKCicIi+566yWLAQIH/Yh2N/hXPOpILDfogYvLo1BW85HHKHlm2Sdlb+o6aLVF8QUEA
	 4tA823C5j4khRQyhZL5+0c0jGbD1cl74ey9WVvuHe8r6QF+G2PLYt96tu2Ki2JQwgeVPn
	 DjmK5wOwgONmM7nVsw/A/rlqLKqQv9NKXYYKJeEAZkFIlS42r8F8joNWt/lcla46BcJQe
	 mEoVGJ2obCgF//onncBYgDMs5CFohxXqDWNb5ooiiDilc2TrTef93+qcJt7FRsrAtm/Bb
	 Hjx4HhlEF+oeA1AB3CQuH+7sdD0iSS8uxHhkI0oV5HM41CzaP8+UUA5spiV6z3zAibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synology.com;
	spf=pass smtp.mailfrom=synology.com;
	dkim=pass header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b=jGNIu5DC;
	arc=none smtp.remote-ip=211.23.38.101
Received: from mail.synology.com (mail.synology.com [211.23.38.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15061606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 07:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15061606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synology.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b=jGNIu5DC
Received: from vbm-oscarou.test.local (unknown [10.17.211.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.synology.com (Postfix) with ESMTPSA id 4jvNjy30phzMtq6Gg;
	Wed, 23 Dec 2026 15:22:30 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synology.com;
	s=123; t=1798010550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ofSal4FF+i6us7pI1/8OJr2SgOV4bATncXAczYIA1UI=;
	b=jGNIu5DCieXRxGwEPwWtnWsUUo0ZHXuFprshovPsIvu5k+keJo44rzCP3KITqftaivWQeS
	bzdkVa9SYCEbMTqAaF3BAlFQ1kLm5A4a1Yo+VxIs3hKrq5JOKrAzFBHLlrx9LjucK4E3xe
	o5RVJl2WIi39qFNrqBYzrNDY+D9c2Ew=
From: oscarou <oscarou@synology.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Oscar Ou <oscarou@synology.com>
Subject: [PATCH 1/3] server41tests: add SEEK tests
Date: Wed, 23 Dec 2026 15:21:07 +0800
Message-ID: <20261223072109.3464636-1-oscarou@synology.com>
X-Mailer: git-send-email 2.56.1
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
X-Synology-Spam-Status: score=0, required 6, WHITELIST_FROM_ADDRESS 0
X-Synology-Spam-Flag: no
X-Synology-Virus-Status: no
X-Synology-MCP-Status: no
X-Synology-Auth: pass
Content-Type: text/plain

From: Oscar Ou <oscarou@synology.com>

Add tests for the NFSv4.2 SEEK operation (RFC 7862 section 15.11):

SEEK1  SEEK for data from the start of a hole returns the start of the
       data that follows it
SEEK2  SEEK for a hole from the start of data returns the start of the
       hole that follows it
SEEK3  SEEK for a hole in a file without holes returns the virtual hole
       at EOF, with eof set
SEEK4  SEEK from beyond EOF fails with NFS4ERR_NXIO
SEEK5  SEEK on a directory fails with NFS4ERR_ISDIR

SEEK1 and SEEK2 report unsupported if the file system does not report
holes.

SEEK4 expects NFS4ERR_NXIO, which section 15.11.3 requires for an
offset beyond EOF, although the section 11.2 table does not list it
for SEEK.

Signed-off-by: Oscar Ou <oscarou@synology.com>
---
 nfs4.1/server41tests/st_sparse.py | 121 ++++++++++++++++++++++++++++++
 1 file changed, 121 insertions(+)

diff --git a/nfs4.1/server41tests/st_sparse.py b/nfs4.1/server41tests/st_sparse.py
index ca2a610..f8b2b48 100644
--- a/nfs4.1/server41tests/st_sparse.py
+++ b/nfs4.1/server41tests/st_sparse.py
@@ -1,6 +1,7 @@
 from .st_create_session import create_session
 from xdrdef.nfs4_const import *
 from .environment import check, fail, create_confirm, close_file
+from .environment import create_obj, use_obj, write_file
 import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
@@ -56,3 +57,123 @@ def testAllocateStateidOne(t, env):
 
     res = close_file(sess, fh, stateid=stateid)
     check(res)
+
+def _fail_support(t, msg, sess, fh=None, stateid=None):
+    """Report the test as unsupported, closing fh first so that the
+       client can be destroyed"""
+    if fh is not None:
+        check(close_file(sess, fh, stateid=stateid))
+    t.fail_support(msg)
+
+def _check_supported(t, res, name, sess, fh=None, stateid=None):
+    """Report the test as unsupported if the server does not support name"""
+    if res.status == NFS4ERR_NOTSUPP:
+        _fail_support(t, "%s is not supported" % name, sess, fh, stateid)
+
+def _create_test_file(t, env, data_start, data_end, size):
+    """Create a size-byte file whose only data is [data_start, data_end);
+       return the session, filehandle, stateid and expected contents"""
+    sess = env.c1.new_client_session(env.testname(t))
+    fh, stateid = create_confirm(sess, env.testname(t))
+    data = b'\xaa' * (data_end - data_start)
+    done = 0
+    while done < len(data):
+        res = write_file(sess, fh, data[done:], data_start + done, stateid)
+        check(res)
+        if res.count == 0:
+            fail("WRITE made no progress at offset %d" % (data_start + done))
+        done += res.count
+    if size > data_end:
+        res = sess.compound([op.putfh(fh),
+                             op.setattr(stateid, {FATTR4_SIZE: size})])
+        check(res)
+    contents = b'\0' * data_start + data + b'\0' * (size - data_end)
+    return sess, fh, stateid, contents
+
+def _testDirOp(t, env, dirop, name, stat=NFS4ERR_ISDIR):
+    """Send dirop on a new directory; it must fail with stat"""
+    sess = env.c1.new_client_session(env.testname(t))
+    path = sess.c.homedir + [env.testname(t)]
+    check(create_obj(sess, path))
+
+    res = sess.compound(use_obj(path) + [dirop])
+    _check_supported(t, res, name, sess)
+    check(res, stat, "%s on a directory" % name)
+
+def _seek(t, sess, fh, stateid, offset, what):
+    res = sess.compound([op.putfh(fh), op.seek(stateid, offset, what)])
+    _check_supported(t, res, "SEEK", sess, fh, stateid)
+    check(res)
+    return res.resarray[-1].sr_offset, res.resarray[-1].sr_eof
+
+def testSeekData(t, env):
+    """SEEK for data from the start of a hole must return the start of
+       the data that follows it
+
+    FLAGS: all sparse
+    CODE: SEEK1
+    VERS: 2-
+    """
+    sess, fh, stateid, _ = _create_test_file(t, env, 4096, 6144, 6144)
+    offset, _ = _seek(t, sess, fh, stateid, 0, NFS4_CONTENT_DATA)
+    if offset == 0:
+        _fail_support(t, "the file system does not report holes",
+                      sess, fh, stateid)
+    if offset != 4096:
+        fail("SEEK for data returned offset %d, expected 4096" % offset)
+    check(close_file(sess, fh, stateid=stateid))
+
+def testSeekHole(t, env):
+    """SEEK for a hole from the start of data must return the start of
+       the hole that follows it
+
+    FLAGS: all sparse
+    CODE: SEEK2
+    VERS: 2-
+    """
+    sess, fh, stateid, _ = _create_test_file(t, env, 0, 4096, 6144)
+    offset, _ = _seek(t, sess, fh, stateid, 0, NFS4_CONTENT_HOLE)
+    if offset == 6144:
+        _fail_support(t, "the file system does not report holes",
+                      sess, fh, stateid)
+    if offset != 4096:
+        fail("SEEK for a hole returned offset %d, expected 4096" % offset)
+    check(close_file(sess, fh, stateid=stateid))
+
+def testSeekHoleAtEOF(t, env):
+    """SEEK for a hole in a file without holes must return the virtual
+       hole at EOF
+
+    FLAGS: all sparse
+    CODE: SEEK3
+    VERS: 2-
+    """
+    sess, fh, stateid, _ = _create_test_file(t, env, 0, 6144, 6144)
+    offset, eof = _seek(t, sess, fh, stateid, 0, NFS4_CONTENT_HOLE)
+    if offset != 6144 or not eof:
+        fail("SEEK for a hole returned offset %d eof %s, "
+             "expected offset 6144 eof True" % (offset, eof))
+    check(close_file(sess, fh, stateid=stateid))
+
+def testSeekPastEOF(t, env):
+    """SEEK from beyond EOF must return NFS4ERR_NXIO
+
+    FLAGS: all sparse
+    CODE: SEEK4
+    VERS: 2-
+    """
+    sess, fh, stateid, _ = _create_test_file(t, env, 0, 6144, 6144)
+    res = sess.compound([op.putfh(fh),
+                         op.seek(stateid, 8192, NFS4_CONTENT_DATA)])
+    _check_supported(t, res, "SEEK", sess, fh, stateid)
+    check(res, NFS4ERR_NXIO, "SEEK from beyond EOF")
+    check(close_file(sess, fh, stateid=stateid))
+
+def testSeekDir(t, env):
+    """SEEK on a directory must return NFS4ERR_ISDIR
+
+    FLAGS: all sparse
+    CODE: SEEK5
+    VERS: 2-
+    """
+    _testDirOp(t, env, op.seek(env.stateid0, 0, NFS4_CONTENT_DATA), "SEEK")
-- 
2.56.1


Disclaimer: The contents of this e-mail message and any attachments are confidential and are intended solely for addressee. The information may also be legally privileged. This transmission is sent in trust, for the sole purpose of delivery to the intended recipient. If you have received this transmission in error, any use, reproduction or dissemination of this transmission is strictly prohibited. If you are not the intended recipient, please immediately notify the sender by reply e-mail or phone and delete this message and its attachments, if any.
