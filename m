Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665948;
	b=wSPe2XbJ8b70zCrbqxQPIEUG8qSt2Qw6r6jLQS+S15R37QrOZwfmOKFRYsHluuHoU+JE
	 oHMfNNH9YqjmZDY5ODzzTVkwqJKIeCvsCDawlHwne4fX4YhejkI6xAAuMKKdq7qvDerEs
	 7hRay9O0UAX4L819ybBqk2AZntfk/y6EF5vhj0RHvKQdgQK41vSiWjdXnQ/QT8ZtydypN
	 4VtmnVILvg1xOrJ1Be1dIPHeMV5yWNK0GPTXULKLjeKLM8Ef9Mp1gI/XuRAMjfmusuVIM
	 jVXD0aVj+t3jlNGuJmPxnfrtOOjmNa3oDsVDgP1q72+YTMBzU6EGozYC68i3ateGRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665948;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Htz9aYVvrhxc7n6PXnSrVEX7RNsg5q73odmqi+YVReY=;
	b=QxKdMLrPAEKdZR3TkPM4axqZqxHOuSXISzSvnIJYADYL92YquJKXXb4tLTw192DF3dgw
	 AjilxGXTqeLVnD8oyi+p4A80o0OC+OLrz4EEVg9ZIr1KSJKh0igXJeLrl1Zfk3BtuFkex
	 lpP2lTrnxX0Mezzeczu6M1cObrxP/YiSFgkNL1o6H3cy5YX50eSdcmqMkEF2epO+wJOIz
	 7Cqm2bQsivyq7HHFW0kfi5QkAJP8HMyorHmA54Z+Qem6WJR7osvuj1nT1/jucbmsDd0J8
	 k6mdZlgjIpND2VW5XQ/naOy3yftuHTXvR7dvxa4Lp2O4UNeXQUe+HRt7DvSInLkXJDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PG86XriL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BFF606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 17:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PG86XriL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796665947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Htz9aYVvrhxc7n6PXnSrVEX7RNsg5q73odmqi+YVReY=;
	b=PG86XriLPizWIS8bOqJFrqG4axt/2Spix4pXbgNG/Vv2GwVCwWJfMaZAHfJN8QijvVIOZM
	iVOuS6JuCJOmgNGkSIu2qTACxLyY1qQHRlstO+7vi3lLBYwzGLTkXV3htKrc4rkVrSNP3h
	u0R6LkzKJTYFsJRE9MFpRvcZRPMv+Ys=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-675-lAFvtCMMNHChEs8vCy3qag-1; Mon,
 7 Dec 2026 17:52:22 +0000
X-MC-Unique: lAFvtCMMNHChEs8vCy3qag-1
X-Mimecast-MFC-AGG-ID: lAFvtCMMNHChEs8vCy3qag_1796665941
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BC3931955BCB;
	Mon,  7 Dec 2026 17:52:20 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 845BE3000394;
	Mon,  7 Dec 2026 17:52:19 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.redhat.corp (localhost [IPv6:::1])
	by smayhew-thinkpadp1gen4i.remote.csb (Postfix) with ESMTP id 33BEF5DFBA72;
	Mon, 07 Dec 2026 12:52:19 -0500 (EST)
From: Scott Mayhew <smayhew@redhat.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH v3] pynfs: report xattrs as unsupported instead of failures if the server doesn't support them
Date: Mon,  7 Dec 2026 12:52:19 -0500
Message-ID: <20261207175219.642733-1-smayhew@redhat.com>
In-Reply-To: <a4130167-7338-44a8-9680-a0c0e8965c3c@slotpi15m67>
References: <a4130167-7338-44a8-9680-a0c0e8965c3c@slotpi15m67>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Extended attributes are an optional feature, so a server not supporting
them shouldn't be treated as a hard failure.

Signed-off-by: Scott Mayhew <smayhew@redhat.com>
---
v3: read the value of xattr_support instead of just checking that it's
advertised, and probe sess.c.homedir instead of the root filehandle

v2: add a helper to check for xattr support and call that in the
beginning of each test instead of checking for NFS4ERR_NOTSUPP after
each compound

 nfs4.1/server41tests/st_xattr.py | 43 ++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/nfs4.1/server41tests/st_xattr.py b/nfs4.1/server41tests/st_xattr.py
index f67df95..98cec8d 100644
--- a/nfs4.1/server41tests/st_xattr.py
+++ b/nfs4.1/server41tests/st_xattr.py
@@ -1,7 +1,7 @@
 from .st_create_session import create_session
 from xdrdef.nfs4_const import *
 
-from .environment import check, fail, create_file, open_file, close_file
+from .environment import check, fail, use_obj, create_file, open_file, close_file
 from .environment import open_create_file_op, do_getattrdict
 from xdrdef.nfs4_type import open_owner4, openflag4, createhow4, open_claim4
 from xdrdef.nfs4_type import creatverfattr, fattr4, stateid4, locker4, lock_owner4
@@ -12,15 +12,9 @@ import threading
 
 current_stateid = stateid4(1, b'\0' * 12)
 
-def testGetXattrAttribute(t, env):
-    """Server with xattr support MUST support.
-
-    FLAGS: xattr all
-    CODE: XATT1
-    VERS: 2-
-    """
-    sess = env.c1.new_client_session(env.testname(t))
-    res = sess.compound([op.putrootfh(), op.getattr(1 << FATTR4_SUPPORTED_ATTRS|1 <<FATTR4_XATTR_SUPPORT)])
+def _probeXattrSupport(t, sess):
+    res = sess.compound(use_obj(sess.c.homedir) +
+                        [op.getattr(1 << FATTR4_SUPPORTED_ATTRS|1 <<FATTR4_XATTR_SUPPORT)])
     check(res)
 
     if FATTR4_SUPPORTED_ATTRS not in res.resarray[-1].obj_attributes:
@@ -28,11 +22,24 @@ def testGetXattrAttribute(t, env):
 
     bitmask = res.resarray[-1].obj_attributes[FATTR4_SUPPORTED_ATTRS]
     if bitmask & (1 << FATTR4_XATTR_SUPPORT) == 0:
-        fail("xattr_support is not included in the set of supported attributes")
+        t.fail_support("xattr_support is not included in the set of supported attributes")
+
+    attrs = res.resarray[-1].obj_attributes
+    if FATTR4_XATTR_SUPPORT not in attrs:
+        fail("Server didn't return the xattr_support attribute")
 
-    if FATTR4_XATTR_SUPPORT not in res.resarray[-1].obj_attributes:
-        fail("Server doesn't support extended attributes")
+    if not attrs[FATTR4_XATTR_SUPPORT]:
+        t.fail_support("xattr_support is false for the test directory")
 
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
@@ -42,6 +49,7 @@ def testGetMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -58,6 +66,7 @@ def testCreateNewAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -81,6 +90,7 @@ def testCreateNewIfMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -104,6 +114,7 @@ def testUpdateOfMissingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -122,6 +133,7 @@ def testExclusiveCreateAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -143,6 +155,7 @@ def testUpdateExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -170,6 +183,7 @@ def testRemoveNonExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -188,6 +202,7 @@ def testRemoveExistingAttr(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -209,6 +224,7 @@ def testListNoAttrs(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
@@ -232,6 +248,7 @@ def testListAttrs(t, env):
     VERS: 2-
     """
     sess = env.c1.new_client_session(env.testname(t))
+    _probeXattrSupport(t, sess)
     open_op = open_create_file_op(sess, env.testname(t), open_create=OPEN4_CREATE)
     res = sess.compound(open_op + [op.close(0, current_stateid)])
     check(res, NFS4_OK)
-- 
2.56.1

