Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563762;
	b=E46HZ/mhCVLDBNEXhuQlR4RdwX+qQqYSaYmV9CFQSTaSOeV40JPETfCkBe01NyK4b0+A
	 8MFtGzuBEhxYTqhV9z4fDuuGmSRcRQnpRHeE65xY6hIegkF1hCJqkS/wRjUFSWSiLJ1Kl
	 1SJMsw/eB8B2CmYOeoZ62VtHuGkNCMPZpqIBXNRJNohxqF/swrXbeKOONVNHJWfHfIMf8
	 XpX3VXVmEFpiZxEXcllt4WynNt4zEcsIfwZOHa1w4MvDDxAhN99ukNxBDKy0sy5E6YmDO
	 J2gEM2X5skmH6E7YyjGE9+76Jxsrpda27VZQfihjCTJw1Q9FFnbhP/40AAc5z5PE3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6xWvgxbBiDnxNxRLYz5/keG+E9dAkLNHKymOenPgags=;
	b=tNWPyJSxLbEZK9zJhcfQERgkSHJpmBAvdNGexvNACcI94sYEGYMnFjnF+WZA3T1EKMkx
	 vUk2FOc5bk+lLRFlxH8WDskNT2/sE33jgolxUNjKFS73UOLxbwt/M09MfL9yAlNiHPIB5
	 2w3MEIozAlbpRPautGAoIn97JprDRhwXFn69iqhXS/WBz0DknDCQr/56w4ZuLiigrSvro
	 HFzGwbTHPvms9kExDE9aQvMkPlgW3sG3NQspzfJaGcN4mhe6gt0yulqBt3UioqVRVBvvX
	 H8qscQwzRlZ2PNHTMoZexf6PDGR9eB+4yukcGRMlSF9hQMIpwvxEXR8n8Ft8W+mv2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dK7deFjd;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF313606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF313606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dK7deFjd
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so283376b3a.0
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563761; x=1797168561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWvgxbBiDnxNxRLYz5/keG+E9dAkLNHKymOenPgags=;
        b=dK7deFjdhzOFuNmfh2A4lMwH44T2EWLpR2JeL9ld00TY+eKYYScakVdCdZgZ/3GhB4
         O6X1DXVQfbL/32JJe4zTK79cY7awDloyAMXSmabAr1ZcwJjL8vShQ32iIYJYfaTNMISX
         Y7iwoUBodYbqYgQxktzBSCibbvxS4cuctbRa+aNdxEavnQ5D5zHvHKMuQTvtUhADIFT1
         wiNaeOYwvUPNYSHXwD9Yu+pX9RCt1bJCfdT8/EC+rEJoJpkjJJQHQAu2ZbWBC5+ML1X3
         flRXIVkwOl5VxmjkEmHbNzQWxytLBFrJdPh7C2gdGp/zoQxeeNXhkK7FYnGgSYLVwV27
         Lhww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563761; x=1797168561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xWvgxbBiDnxNxRLYz5/keG+E9dAkLNHKymOenPgags=;
        b=ZdPGmv7XB5S0rEdmNvGZfeZPCZnnrDQdpVquZcCtCNip2HmLp0Vqjbs5/6AlRAH1sY
         wyGt/tQXfYoQZwCcoX3ZgIZg27FWu7KGwtC3E01hvznOcNCGkMCtcZIJIvv0b6S9czkj
         bThWi3W39CAw94D9fVm8K9s8qJiRtGgnADh0L/MGg/QmKVJsSVwqLqd1N4ju8YU2rZSW
         pCbWTnpYZ4EucvuAjO7+7yrCHoYUsC2ib7oYkig2+JH+CJBOIH1p/He1TUMsalMR7DCf
         MoNqyILc5bZUyXRQSSh/c1EMGpIdmgbTXmIsnlhHNUMbsdLWDjpdDLV95aAphGevfUnn
         b8jg==
X-Gm-Message-State: AB4q+uG1kiio9iv3z+DmFiuORE/RzK+yRkk8UaJPf3pMoVNMpVKr8XSF
	T8zs4U8pGTlSKKuoJdi7nDzv73wxsNrumeDun/V/4lGAjEzo0oY3YxZb
X-Gm-Gg: AZFdTZefx0rYfkeu+MZibB8V0Su6udxp/7AXQNdPqg3FyUVTb4yYSU0a+QTGLbpLkLU
	Evpqk98Y9OGaiznZSFaO4qVkCtZmwRlMd+cKY4eB2/U1EBpyYljtYsB01Vcd8KpJxTP66hGZwlS
	T3e5shu89fmoPLdglWF/4P7x7evQJHeUEIRvTxf6ekx//5p+9JmXtCiL34mn+TY/isxbz0u6Z76
	VTZuYoVW40mTPXU15UFySJYTrbhJSdKxZreA6O8cYs/Tm5p9+IdTQGmflIn5y+0KvCRMRIMVmT8
	24xOXSE55B52czycxLAhxkIrALdvLss3CbjXmGrQ6P+7MfbphmKIaePb1Caty1G9yfjxGSTsTF/
	gv8AV8wKDOxN2sCNtOF7tLN+lzuVUwli+g895jZqChsC7cTBD1yWISscsfM5GkVt6lz9MndigFQ
	BBawnNhp1qNyFyhiiHaXMRBN+JpIpusSwf+fJmxmnkPm+8lUJQ0lcZvVlK7lGnkN5fHpruf1IdA
	613X71wV8DfQbPH/bI6i1Et/UeR3JgEK2thJrrRpU4CymcK15h21CXm4G6Hz/l8W6f3Xv02jYc5
	EZNrixoUrTc3dkSG08Ibh8IZyxA/Tdu83BHj5p4+RdK9mBN3xMoh5A==
X-Received: by 2002:a17:90b:1641:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b5e0600a2bmr6321819a91.10.1796563761046;
        Sun, 06 Dec 2026 05:29:21 -0800 (PST)
Received: from localhost.localdomain ([183.96.27.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm18079219a91.10.2026.12.06.05.29.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 05:29:20 -0800 (PST)
From: Seunghun Shin <18shshin@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org,
	Seunghun Shin <18shshin@gmail.com>
Subject: [PATCH 1/3] 4.1 server tests: add CLOSE test with an old stateid seqid after OPEN upgrade
Date: Sun,  6 Dec 2026 22:29:14 +0900
Message-ID: <20261206132916.45047-2-18shshin@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206132916.45047-1-18shshin@gmail.com>
References: <20261206132916.45047-1-18shshin@gmail.com>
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

RFC 8881 section 8.2.2 requires NFS4ERR_OLD_STATEID when a stateid
carries a seqid older than the current one, which happens when a client
closes a file without knowing that a parallel OPEN upgraded it. A server
that accepts the old seqid destroys the open the client was just given.

NFSv4.0 has this test (CLOSE5); add it for NFSv4.1.

Signed-off-by: Seunghun Shin <18shshin@gmail.com>
---
 nfs4.1/server41tests/st_open.py | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/nfs4.1/server41tests/st_open.py b/nfs4.1/server41tests/st_open.py
index 28540b5..92c06ba 100644
--- a/nfs4.1/server41tests/st_open.py
+++ b/nfs4.1/server41tests/st_open.py
@@ -195,3 +195,40 @@ def testCloseWithZeroSeqid(t, env):
     stateid.seqid = 0
     res = close_file(sess1, fh, stateid=stateid)
     check(res)
+
+def _open_upgrade(sess, name):
+    """OPEN a file for WRITE, then upgrade it with a second OPEN for READ
+
+    Return the file handle, and the stateids of the first and second OPEN.
+    """
+    owner = b"owner_%s" % name
+    path = sess.c.homedir + [name]
+    res = create_file(sess, owner, path, access=OPEN4_SHARE_ACCESS_WRITE)
+    check(res)
+    expect(res, seqid=1)
+    old = res.resarray[-2].stateid
+    res = open_file(sess, owner, path, access=OPEN4_SHARE_ACCESS_READ)
+    check(res)
+    expect(res, seqid=2)
+    fh = res.resarray[-1].object
+    return fh, old, res.resarray[-2].stateid
+
+def testCloseWithOldStateid(t, env):
+    """CLOSE with the stateid of an OPEN that was since upgraded
+    should return NFS4ERR_OLD_STATEID, and leave the open alive
+
+    A client can send such a CLOSE when it closes a file without knowing
+    that a parallel OPEN upgraded it (RFC 8881 section 8.2.2).
+
+    FLAGS: open oldid all
+    CODE: OPEN32
+    """
+    sess1 = env.c1.new_client_session(env.testname(t))
+    fh, old, stateid = _open_upgrade(sess1, env.testname(t))
+
+    res = close_file(sess1, fh, stateid=old)
+    check(res, NFS4ERR_OLD_STATEID, "CLOSE with old stateid")
+    # The open must have survived
+    res = close_file(sess1, fh, stateid=stateid)
+    check(res)
+
-- 
2.55.0

