Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.23.38.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010566;
	b=a/uOQRphbH6ffYQ8AOaPhFwIJoFP9lybrZTALhWvEMgiIp7JDvsDbuhNm06vWmYDqYEg
	 yTU935H8Q/IuXgGm69Fg3ugMYurwAjAQFeHoTHobTDt1y7xQ0DoMlBaXWRFHKSRVdTS42
	 h6ul1LNQ3qBQdvqZr3h8fFJomPYsBob5+mvLi2146cMsYHn67KhQZUdS9XQXoH4nJTpaW
	 6CBNGWhKu/d4VEtY9kuuEFYfOYf0wsUmZUwt7fVIN8t+DarYvyZ4gZEoe98DyRtExQzM5
	 Gu/xMR65gGh/aEtabwZQgCZc6e3YvsYaeHOmVTGfUhbvgYjUfBqCQl4oLZnndK5hmcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010566;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Spam-Status:X-Synology-Spam-Flag:
	 X-Synology-Virus-Status:X-Synology-MCP-Status:X-Synology-Auth:
	 Content-Type;
	bh=APxatwHwi7s8tgoeXxeHFhewFqr/l8msZu10Ukcyp7A=;
	b=And51qpRQbOHY5AtfQbnhakIkmAbgXElI2ExQ0qRyvT0rf8EY/vqhGoh/z4368VFuUPU
	 6SoJK4xKLH22ttcQayAfI6dFUfdErgcyn8ou08LlKD0R/9G5ngoPMPoBDBf6Z9N6QrSuC
	 qcDsKfAzeCho+S3Au4nYICkw6Xv6SmAYDCIsqWH7QUriZpaimBVIxIx0pmHOBxIy2gyhL
	 WzkCR4RXhFaZ7JPHbrOGssx77m1zWvaQTU1npIIiiEXHlN6LV2H71G30Bb+EMAixkFLqg
	 iJ1Du54X9Jzhqb1m8Rou0/L5YHCspMnKRwAngj/JDlqkB6g+szH2mTTbfYYlqxvpxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synology.com;
	spf=pass smtp.mailfrom=synology.com;
	dkim=pass header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b=azlG6DEj;
	arc=none smtp.remote-ip=211.23.38.101
Received: from mail.synology.com (mail.synology.com [211.23.38.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C9C606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 07:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synology.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b=azlG6DEj
Received: from vbm-oscarou.test.local (unknown [10.17.211.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.synology.com (Postfix) with ESMTPSA id 4jvNkC3KlszMtq6LY;
	Wed, 23 Dec 2026 15:22:43 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synology.com;
	s=123; t=1798010564;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=APxatwHwi7s8tgoeXxeHFhewFqr/l8msZu10Ukcyp7A=;
	b=azlG6DEjERdibK5BTl849bQYbE0+eCQbmG+2Qweb1F/V/xfDd+zfd3HhtPGnEd5yWfNJeO
	/mY5STazm27TPk7nzBKTm13/XLfPjjv+Xbzv8FS3VFYwL8YgysCit/GEbZQQRak4QctXZH
	berT2Rek727kAjNk/SLTFmRNaTJru8g=
From: oscarou <oscarou@synology.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Oscar Ou <oscarou@synology.com>
Subject: [PATCH 2/3] server41tests: add DEALLOCATE tests
Date: Wed, 23 Dec 2026 15:21:08 +0800
Message-ID: <20261223072109.3464636-2-oscarou@synology.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223072109.3464636-1-oscarou@synology.com>
References: <20261223072109.3464636-1-oscarou@synology.com>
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

Add tests for the NFSv4.2 DEALLOCATE operation (RFC 7862 section 15.4):

DEALLOC1  a deallocated range reads back as zeros, and the rest of the
          file and its size do not change
DEALLOC2  a range not aligned to a block boundary still reads back as
          zeros
DEALLOC3  a range extending past EOF does not change the file size
DEALLOC4  DEALLOCATE on a directory fails with NFS4ERR_ISDIR or
          NFS4ERR_WRONG_TYPE
DEALLOC5  a stateid from a read-only OPEN fails with NFS4ERR_OPENMODE
DEALLOC6  after deallocating a whole block, SEEK for a hole finds it

DEALLOC6 reports unsupported if the file system does not report holes.

Signed-off-by: Oscar Ou <oscarou@synology.com>
---
 nfs4.1/server41tests/st_sparse.py | 104 ++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/nfs4.1/server41tests/st_sparse.py b/nfs4.1/server41tests/st_sparse.py
index f8b2b48..4b50526 100644
--- a/nfs4.1/server41tests/st_sparse.py
+++ b/nfs4.1/server41tests/st_sparse.py
@@ -2,6 +2,7 @@ from .st_create_session import create_session
 from xdrdef.nfs4_const import *
 from .environment import check, fail, create_confirm, close_file
 from .environment import create_obj, use_obj, write_file
+from .environment import read_file, do_getattrdict
 import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
@@ -177,3 +178,106 @@ def testSeekDir(t, env):
     VERS: 2-
     """
     _testDirOp(t, env, op.seek(env.stateid0, 0, NFS4_CONTENT_DATA), "SEEK")
+
+def _testDeallocate(t, env, offset, length):
+    sess, fh, stateid, contents = _create_test_file(t, env, 0, 6144, 6144)
+
+    res = sess.compound([op.putfh(fh), op.deallocate(stateid, offset, length)])
+    _check_supported(t, res, "DEALLOCATE", sess, fh, stateid)
+    check(res)
+
+    end = min(offset + length, len(contents))
+    expect = contents[:offset] + b'\0' * (end - offset) + contents[end:]
+    got = b''
+    while len(got) < len(contents):
+        res = read_file(sess, fh, len(got), len(contents) - len(got), stateid)
+        check(res)
+        got += res.data
+        if res.eof or not res.data:
+            break
+    if got != expect:
+        fail("READ after DEALLOCATE returned unexpected data")
+    size = do_getattrdict(sess, fh, [FATTR4_SIZE])[FATTR4_SIZE]
+    if size != len(contents):
+        fail("File size changed from %d to %d after DEALLOCATE" %
+             (len(contents), size))
+    check(close_file(sess, fh, stateid=stateid))
+
+def testDeallocateZeroes(t, env):
+    """DEALLOCATE part of a file; the range must read back as zeros
+       and the rest of the file and its size must not change
+
+    FLAGS: all sparse
+    CODE: DEALLOC1
+    VERS: 2-
+    """
+    _testDeallocate(t, env, 0, 4096)
+
+def testDeallocateUnaligned(t, env):
+    """DEALLOCATE a range not aligned to any block boundary; bytes that
+       cannot be deallocated must still read back as zeros
+
+    FLAGS: all sparse
+    CODE: DEALLOC2
+    VERS: 2-
+    """
+    _testDeallocate(t, env, 100, 1000)
+
+def testDeallocatePastEOF(t, env):
+    """DEALLOCATE a range that extends past EOF; the file size must
+       not change
+
+    FLAGS: all sparse
+    CODE: DEALLOC3
+    VERS: 2-
+    """
+    _testDeallocate(t, env, 4096, 1 << 20)
+
+def testDeallocateDir(t, env):
+    """DEALLOCATE on a directory must return NFS4ERR_ISDIR or
+       NFS4ERR_WRONG_TYPE
+
+    FLAGS: all sparse
+    CODE: DEALLOC4
+    VERS: 2-
+    """
+    _testDirOp(t, env, op.deallocate(env.stateid0, 0, 1), "DEALLOCATE",
+               [NFS4ERR_ISDIR, NFS4ERR_WRONG_TYPE])
+
+def testDeallocateReadOnlyOpen(t, env):
+    """DEALLOCATE with a stateid from a read-only OPEN must fail,
+       because the stateid is not valid for WRITE
+
+    FLAGS: all sparse
+    CODE: DEALLOC5
+    VERS: 2-
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    fh, stateid = create_confirm(sess, env.testname(t),
+                                 access=OPEN4_SHARE_ACCESS_READ)
+
+    res = sess.compound([op.putfh(fh), op.deallocate(stateid, 0, 1)])
+    _check_supported(t, res, "DEALLOCATE", sess, fh, stateid)
+    check(res, NFS4ERR_OPENMODE, "DEALLOCATE with a read-only stateid")
+    check(close_file(sess, fh, stateid=stateid))
+
+def testDeallocateHole(t, env):
+    """DEALLOCATE a whole block; SEEK for a hole must then find it
+
+    FLAGS: all sparse
+    DEPEND: SEEK2
+    CODE: DEALLOC6
+    VERS: 2-
+    """
+    sess, fh, stateid, _ = _create_test_file(t, env, 0, 6144, 6144)
+    res = sess.compound([op.putfh(fh), op.deallocate(stateid, 0, 4096)])
+    _check_supported(t, res, "DEALLOCATE", sess, fh, stateid)
+    check(res)
+    offset, _ = _seek(t, sess, fh, stateid, 0, NFS4_CONTENT_HOLE)
+    if offset == 6144:
+        _fail_support(t, "the file system does not report holes",
+                      sess, fh, stateid)
+    if offset != 0:
+        fail("SEEK for a hole after DEALLOCATE returned offset %d, "
+             "expected 0" % offset)
+    check(close_file(sess, fh, stateid=stateid))
-- 
2.56.1


Disclaimer: The contents of this e-mail message and any attachments are confidential and are intended solely for addressee. The information may also be legally privileged. This transmission is sent in trust, for the sole purpose of delivery to the intended recipient. If you have received this transmission in error, any use, reproduction or dissemination of this transmission is strictly prohibited. If you are not the intended recipient, please immediately notify the sender by reply e-mail or phone and delete this message and its attachments, if any.
