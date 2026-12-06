Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598128;
	b=yV8t6MM8nNhqD1nzrE7TAjv2PPysfv0SPVWt89DV1WaQl7OsnT73l5T5rAvPRlON6aYu
	 QueHvS25HHUnrFf/vb8q4WUWbb+pI631lvg/9WbgffXSdaCBEtjexigNb2twmAAZm7o6Q
	 J3F7RYAH9gi6aFitZCW4dGRhFOf7nMwi5OEkdzvc/PeJsGYQQWFZQA+gfSVj1GEiS5/Ko
	 /IRI7xSpTNvkyKcetn+Mb/exiulaNj6yyF9AmLnQgK6mdAjJlaYtx6rO/vBJd4rfY+o9T
	 FROCsVYrirSTPYGQOcIicgOSVgMzCofMJ4pjBVrlAHbeBtwGj+5a3ENFtVodq03/XIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598128;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Cpn+3UHbKL4KDpZRj5Z+4614sif9qKsTWKd0ZNOQy10=;
	b=0DEwR8lTBrx45Ht3/wOX5zyPlr0fATgI4a0lFusBuERO8rPlry60lP52Bu5LiL2JlktX
	 +7XZg4Lzei/Pfay7ICpjlvFoPDf1JJDEDpSXZMYe/3iENKvR2iP5vfsWuAe6khPJlrkuF
	 PM0lnMyoQB20TmhY422xJOGTfesoyp1bAtBZpP+D8ISRJhOPMlvJju4LXvafYj5ykqVQ3
	 P56+M4U8Vk0ljgXGcY4a4JPrpUvetL5gPQ8hQ7qg+LYDuUMMgRtyzuKgxnN9N4C7LUzDv
	 PGiyXTUTF2BnXHDSSW5gGtD2hXlS1pLbXH9McGYbEG4F6ihzpUXpy1ifWGSELDKPtyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WInuf43p;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54435606A321
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 23:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54435606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WInuf43p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796598127;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Cpn+3UHbKL4KDpZRj5Z+4614sif9qKsTWKd0ZNOQy10=;
	b=WInuf43pbq/q5xPz26B9p+jeOD/NnaEiU0iEO+JXfgkFR4EVq+1hdopEcydZbOyOBfLqCg
	MOMvEQtLv1VpM2WVoZJBWfyXBk7mW7FjXNxxyz26vci1tDyB0Iyxl7tAmTQQ14Uy+cC8Gg
	PW3FIle1GMBub+cb16ZY40EJWfDL+/U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-172-ZBfQdqlKMMuEIBO3jXQdJg-1; Sun,
 6 Dec 2026 23:02:02 +0000
X-MC-Unique: ZBfQdqlKMMuEIBO3jXQdJg-1
X-Mimecast-MFC-AGG-ID: ZBfQdqlKMMuEIBO3jXQdJg_1796598121
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A8ECC1955D97;
	Sun,  6 Dec 2026 23:02:00 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 744971955F70;
	Sun,  6 Dec 2026 23:02:00 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.redhat.corp (localhost [IPv6:::1])
	by smayhew-thinkpadp1gen4i.remote.csb (Postfix) with ESMTP id 1D2195DCC090;
	Sun, 06 Dec 2026 18:01:59 -0500 (EST)
From: Scott Mayhew <smayhew@redhat.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH v2] pynfs: report xattrs as unsupported instead of failures if the server doesn't support them
Date: Sun,  6 Dec 2026 18:01:58 -0500
Message-ID: <20261206230158.464752-1-smayhew@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Extended attributes are an optional feature, so a server not supporting
them shouldn't be treated as a hard failure.

Signed-off-by: Scott Mayhew <smayhew@redhat.com>
---
v2: add a helper to check for xattr support and call that in the
beginning of each test instead of checking for NFS4ERR_NOTSUPP after
each compound

 nfs4.1/server41tests/st_xattr.py | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/nfs4.1/server41tests/st_xattr.py b/nfs4.1/server41tests/st_xattr.py
index f67df95..ca751bf 100644
--- a/nfs4.1/server41tests/st_xattr.py
+++ b/nfs4.1/server41tests/st_xattr.py
@@ -12,14 +12,7 @@ import threading
 
 current_stateid = stateid4(1, b'\0' * 12)
 
-def testGetXattrAttribute(t, env):
-    """Server with xattr support MUST support.
-
-    FLAGS: xattr all
-    CODE: XATT1
-    VERS: 2-
-    """
-    sess = env.c1.new_client_session(env.testname(t))
+def _probeXattrSupport(t, sess):
     res = sess.compound([op.putrootfh(), op.getattr(1 << FATTR4_SUPPORTED_ATTRS|1 <<FATTR4_XATTR_SUPPORT)])
     check(res)
 
@@ -28,11 +21,20 @@ def testGetXattrAttribute(t, env):
 
     bitmask = res.resarray[-1].obj_attributes[FATTR4_SUPPORTED_ATTRS]
     if bitmask & (1 << FATTR4_XATTR_SUPPORT) == 0:
-        fail("xattr_support is not included in the set of supported attributes")
+        t.fail_support("xattr_support is not included in the set of supported attributes")
 
     if FATTR4_XATTR_SUPPORT not in res.resarray[-1].obj_attributes:
         fail("Server doesn't support extended attributes")
 
+def testGetXattrAttribute(t, env):
+    """Server with xattr support MUST support.
+
+    FLAGS: xattr all
+    CODE: XATT1
+    VERS: 2-
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
 
 def testGetMissingAttr(t, env):
     """Server MUST return NFS4ERR_NOXATTR if value is missing.
@@ -42,6 +44,7 @@ def testGetMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -58,6 +61,7 @@ def testCreateNewAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -81,6 +85,7 @@ def testCreateNewIfMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -104,6 +109,7 @@ def testUpdateOfMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -122,6 +128,7 @@ def testExclusiveCreateAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -143,6 +150,7 @@ def testUpdateExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -170,6 +178,7 @@ def testRemoveNonExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -188,6 +197,7 @@ def testRemoveExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -209,6 +219,7 @@ def testListNoAttrs(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -232,6 +243,7 @@ def testListAttrs(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
-- 
2.56.1

