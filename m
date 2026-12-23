Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.23.38.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010571;
	b=mbwGk6Opuj4j4o+g0p2T1lkQYJVUqcZCH+IDqJQFi4/yjJWlAYQe8CGZSu2NqFWnAHy+
	 zVJsGafEFBqNLETuKQKQbeS81otob7U/H4E71waqNZc3UGZR1zZw/MxcOV2F3fM4EatoM
	 P6q65K+Hnd+Dc+asHFDUXnqhLIa4kVHp1ZVwJV0cgqKRBDveS5prsBqrC96sg87PPdH0Y
	 udn6OVUckWZHhqLFovQzOt8+gCwOlMZeoz0/j4+ExOcKp6bERKfg3jWZQ8e3ql5zZ58nH
	 d5I+bzI49we5qeAmEGUwfOIxdsDW62khEIVICZREZy06twT4FcC7uRPpeP0hH8EQPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010571;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Spam-Status:X-Synology-Spam-Flag:
	 X-Synology-Virus-Status:X-Synology-MCP-Status:X-Synology-Auth:
	 Content-Type;
	bh=dsPJbo6PMUGBrqGFfa26x+xOCq9pHVkJNW14NM43h1k=;
	b=WTtaZpUXdel62UyBaUxk4puHNY8C1PGuwA0vg50ZGVLVVniRDuLgWWoHxOYF8owu8tZ0
	 wM8e+Fcm79al77Sl2DcQSMXpUhHkPu6sYeWraMN6pDxyZGGFQC5hvCVFp46sp3aNRqQa4
	 WnS4I5Thk+ktTHTQMQVtGQD2jMBa0z6t9c7Sar5JzF9/1niJIv+sMyqsq1QMRB9lS3nOZ
	 KC8+cJFW6GOW7hIv+QpTO3aDlt6jBrNuR0/dvSps3EJwYv1CRCixYGuQRcMjMjkhVczdF
	 DzKGizAfBV7jRBGGENdWnhTMQu2M/LiQDsqkpYGAtUy1qs2arhDc+FZ+IMuMvl2hybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synology.com;
	spf=pass smtp.mailfrom=synology.com;
	dkim=pass header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b="Hg/GmYx6";
	arc=none smtp.remote-ip=211.23.38.101
Received: from mail.synology.com (mail.synology.com [211.23.38.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB069606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 07:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB069606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synology.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=synology.com header.i=@synology.com header.a=rsa-sha256 header.s=123 header.b=Hg/GmYx6
Received: from vbm-oscarou.test.local (unknown [10.17.211.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.synology.com (Postfix) with ESMTPSA id 4jvNkJ5nWRzMtq6PP;
	Wed, 23 Dec 2026 15:22:48 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synology.com;
	s=123; t=1798010569;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dsPJbo6PMUGBrqGFfa26x+xOCq9pHVkJNW14NM43h1k=;
	b=Hg/GmYx6njKrB+pqvwtkqRjRc/Fu284WyhgybIiLWES9JOeNbPS+Q06xMZoWC5gfKZY0X3
	cEN+mhi4O1XAcn6j8wriyjSjRDTAqbNGomIXyQz9VkF5TTArLuNQousL1NcmhdQ/NDDjBf
	56xrQIRoQmSycJBo1x7iKi99oSY3nwg=
From: oscarou <oscarou@synology.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Oscar Ou <oscarou@synology.com>
Subject: [PATCH 3/3] server41tests: add READ_PLUS tests
Date: Wed, 23 Dec 2026 15:21:09 +0800
Message-ID: <20261223072109.3464636-3-oscarou@synology.com>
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

Add tests for the NFSv4.2 READ_PLUS operation (RFC 7862 section 15.10).
Holes may be returned either as holes or as zero-filled data:

RPLUS1  a file of data reads back unchanged, with eof set
RPLUS2  a hole at the start of a file reads back as zeros
RPLUS3  a range that starts in a hole and ends in data reads back
        correctly, with eof clear
RPLUS4  READ_PLUS at EOF returns no data, with eof set
RPLUS5  READ_PLUS on a directory fails with NFS4ERR_ISDIR

Signed-off-by: Oscar Ou <oscarou@synology.com>
---
 nfs4.1/server41tests/st_sparse.py | 97 +++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/nfs4.1/server41tests/st_sparse.py b/nfs4.1/server41tests/st_sparse.py
index 4b50526..9ba022d 100644
--- a/nfs4.1/server41tests/st_sparse.py
+++ b/nfs4.1/server41tests/st_sparse.py
@@ -281,3 +281,100 @@ def testDeallocateHole(t, env):
         fail("SEEK for a hole after DEALLOCATE returned offset %d, "
              "expected 0" % offset)
     check(close_file(sess, fh, stateid=stateid))
+
+def _testReadPlus(t, env, hole, offset, count):
+    """READ_PLUS [offset, offset + count) of a 6144-byte file that is
+       a hole over [0, hole) and data after it, reissuing READ_PLUS
+       after a short reply"""
+    sess, fh, stateid, contents = _create_test_file(t, env, hole, 6144, 6144)
+
+    end = min(offset + count, len(contents))
+    got = b''
+    pos = offset
+    while True:
+        res = sess.compound([op.putfh(fh),
+                             op.read_plus(stateid, pos, offset + count - pos)])
+        _check_supported(t, res, "READ_PLUS", sess, fh, stateid)
+        check(res)
+        last = pos
+        for seg in res.resarray[-1].rpr_contents:
+            if seg.rpc_content == NFS4_CONTENT_DATA:
+                start, length = seg.rpc_data.d_offset, len(seg.rpc_data.d_data)
+            elif seg.rpc_content == NFS4_CONTENT_HOLE:
+                start, length = seg.rpc_hole.di_offset, seg.rpc_hole.di_length
+            else:
+                fail("READ_PLUS returned unknown content type %d" %
+                     seg.rpc_content)
+            if (seg.rpc_content == NFS4_CONTENT_DATA and
+                    (start < last or start + length > end)):
+                fail("READ_PLUS returned data outside the requested range")
+            if length == 0 or pos >= end:
+                continue
+            if (start > pos or start + length <= pos or
+                    (pos > last and start != pos)):
+                fail("READ_PLUS returned non-contiguous or overlapping "
+                     "contents")
+            take = min(start + length, end) - pos
+            if seg.rpc_content == NFS4_CONTENT_DATA:
+                got += seg.rpc_data.d_data[pos - start:pos - start + take]
+            else:
+                got += b'\0' * take
+            pos += take
+        eof = res.resarray[-1].rpr_eof
+        if pos >= end or (eof and pos == last):
+            break
+        if pos == last:
+            fail("READ_PLUS returned no data before EOF")
+
+    if got != contents[offset:end]:
+        fail("READ_PLUS returned unexpected data")
+    if eof != (offset + count >= len(contents)):
+        fail("READ_PLUS returned eof %s, expected %s" %
+             (eof, offset + count >= len(contents)))
+    check(close_file(sess, fh, stateid=stateid))
+
+def testReadPlusData(t, env):
+    """READ_PLUS a whole file of data
+
+    FLAGS: all sparse
+    CODE: RPLUS1
+    VERS: 2-
+    """
+    _testReadPlus(t, env, 0, 0, 6144)
+
+def testReadPlusHole(t, env):
+    """READ_PLUS a file starting with a hole; the hole must read back
+       as zeros, whether it is returned as a hole or as data
+
+    FLAGS: all sparse
+    CODE: RPLUS2
+    VERS: 2-
+    """
+    _testReadPlus(t, env, 4096, 0, 6144)
+
+def testReadPlusHoleToData(t, env):
+    """READ_PLUS a range that starts in a hole and ends in data
+
+    FLAGS: all sparse
+    CODE: RPLUS3
+    VERS: 2-
+    """
+    _testReadPlus(t, env, 4096, 2048, 3072)
+
+def testReadPlusAtEOF(t, env):
+    """READ_PLUS at EOF returns no data with eof set
+
+    FLAGS: all sparse
+    CODE: RPLUS4
+    VERS: 2-
+    """
+    _testReadPlus(t, env, 0, 6144, 1000)
+
+def testReadPlusDir(t, env):
+    """READ_PLUS on a directory must return NFS4ERR_ISDIR
+
+    FLAGS: all sparse
+    CODE: RPLUS5
+    VERS: 2-
+    """
+    _testDirOp(t, env, op.read_plus(env.stateid0, 0, 1), "READ_PLUS")
-- 
2.56.1


Disclaimer: The contents of this e-mail message and any attachments are confidential and are intended solely for addressee. The information may also be legally privileged. This transmission is sent in trust, for the sole purpose of delivery to the intended recipient. If you have received this transmission in error, any use, reproduction or dissemination of this transmission is strictly prohibited. If you are not the intended recipient, please immediately notify the sender by reply e-mail or phone and delete this message and its attachments, if any.
