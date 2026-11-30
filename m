Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080270;
	b=cRx+IOWAnHVqxw99khrojQX1BE4d5V6m3r6FsBV87Nw2bQa+s2AuSZyvWkkMuVVYRfcm
	 neAJH/h66qd5q2QYYyq21+kdWeQfj3X9Z0EJMZgw6rhuH4+IqWlVFJW7tK+gDivQRXVn+
	 S89z5NxKuaMXKY6CxCrOjqiHH8HCuppxWDfIDtQQL8dCm1BPm4ysXmrk5lwelc70dxHA6
	 HUdqK6sJOQPGgoIFp4xfqY8tZYWmd96biYA+u4P026e37ZU4bFtzLZlxU4m7R4m3+Lkur
	 RMwl9+eTBzwWX2Y0orvwFRbpHv643oMFbhZUo3ATUhVI4qrftj5do16nMXD8wUJlq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080270;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=/iXB3pARJVOIpqOeHIU52DVvkbCX5iVfiozh62tce6c=;
	b=gUK/MIL9nE+Fs580oEKBaUPQtWbehcDgymk0MwebG8bEm03HVGn3oJ3wuuutB16ogZF8
	 d/z4nsORy/j9DmXWiHKLFIKr08BiMXDoM3QlzN+jtK8KgX+KiyeQ10r/qAk297TADrflP
	 kL0pOJ4vvbf5pNXsm8dRDa3xyF4sWiC/qB+6xpH3xNUheLO+lS1p3o0IBFoErceKkJKNv
	 L/wpsibhklQMEL2qR/aOxjEnDYHS+ABYeXHgtOZsI6wVMAFZvbolgqjodJKDuMTDYPqno
	 IuYt78B7Vi4NdzE/xvxxj0LiY86mAXbcidtYYtewpgZdTxgdCQvnZDVp4ZU/rrCL6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=ggLZYiUA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dhNg4tGe;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8FB606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=ggLZYiUA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dhNg4tGe
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6F43B14008E0
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:11:09 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 18:11:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080269;
	 x=1796166669; bh=/iXB3pARJVOIpqOeHIU52DVvkbCX5iVfiozh62tce6c=; b=
	ggLZYiUAWEOi/dM4efDh1dtzAMU+XtAUjqlyahggm9vXpiuffmBCkq6agSdOdB7j
	ODccQsRK/4qtXperfb59jvjnOTSC3jLD5TOBDus6n7K0cga6ziNiaWPXr6bdXX4i
	zfkap1SymEeRq6TaqIXSUrVLfvIn7Az64TfDPiF8ZHhKWz1bAcWUgL/0TS7na099
	0Lt/ni+uLIOROWQenW5PLjTaHXgLgWLYfeRW/qfqAz9UXUZefAtF+WohcB69f8iL
	GqKb9RueNZalwlIYW/WEAJu5y42gix5teOg2T7naVz+iBJn7yvQNcPBr39mEPSjZ
	fhnyIwZ1ZcN6sWCduLoO5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080269; x=1796166669; bh=/
	iXB3pARJVOIpqOeHIU52DVvkbCX5iVfiozh62tce6c=; b=dhNg4tGeBXRD17keb
	KR8z1T0IExEyHrkVBcf8k6E2X26hBmiExwx2cglZh2/+2CNMMcYw+Ffi40xk415V
	6NOPqsX3AptHgqfYjeAbOd6HY5A0TfeOjaHZQd93sjiLr5Wv12/kD+/j84sKJtIM
	+WWd3JtgpwxE7Tyln4hhGKMVQp9hKaokUqaYp9YFM/WueqqO3MC4bjSn83oKUQqg
	D9/AD3cfCtVSXDkZfZIKqEIS7Fks9tVtMoBVQ/IZ2PoeJdSaAtROpsj3K6IpioD1
	oCW/UfIpq8c216gtIhH0uRaaYK7/ei9X40MvhH4ymMmLr/XIHosC8LsDjN20b2i6
	zqAHA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080269; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:xk4KkIhnojzolSeYkEuvcBnRWxVpePTg++B+VF9OZbRfkKf
	tCdaRKTk9G+sx0ReGCN6BosE2+gp5C3BUpgzd+fmCxZZopQCjrttHouwj04hNR4c
	4wUQgObJnnjsrf/kSC/5IX+lkv436QqHz78uM34h02UUvMRxbEvu+0u67ho093U9
	X8dkyrNIaMplAZ5cWrBTj1F2ygRpuuSeltc1BEW/tY3a3LarrEVVHAmnKF2I20FD
	booEy1HU8/A9Z4d4dACC+V8fJ7OaDPsIrrL+zovmD2Lsib0+lQsfeDX34WRoVxhO
	gebRnvPm3RAKf89ke4kZeE4cb0Q3PdZWCcPGVDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:kSO2Lfm9cy2dmAwzaw1Ofpqbs7MQGkqfC9hXu5gQmgs=:0Y2G7lSjiyf8lpT2wHkpS/JA+vpZjgXO2L7N5znzXx8=;
X-ME-Sender: <xms:jQIOa9fXN3GiF44NfqvZlH_3vMk5VHK5dpmSQmsk9BlJk6rw4pOphA>
    <xme:jQIOayH3EuhuLINK-iRuEnNz-EPXFfSUJ_PGO5eNdiJnj3V-W3sY2lR0ScaCCSyee
    0geyQVlpUE7KxNDS8D96Uv1gQarBrjerwDcEuvRHFE6rEh9NyCS>
X-ME-Received: <xmr:jQIOa-1xme2KwH-vclyQPxQUSlFf_TWKm_KUwvvjGLzcPe7-bUB_o7IXh99B2oj_mVk6oKCjyZV1s3Gg2-ekFxvtF9VvHvI>
X-ME-Proxy-Cause: dmFkZTGC9mB7/hYurwt00/YZqL2h+nvL69RP0FcWHmFU1tF8KJFKYyigrW/tu9J2VNb1vu
    oVop9cFMbxOBF8vU0oPnhXU0WnRFbgyokIJCk/5wus+wQwKAKnW2TvXeLNQgG5aGtbisjL
    fEE5oqhWb79UMP64csWa7FMquiCIrQtjWettazTKB1dGvYQ3y05Y8Uxh0v0cqIe2PJINoj
    KVpv5n8ESNxXT7oD9RVKSQsqd4OYF1ntWheNnuSqUylLIAo6fjMZTP3stTlJeGOa09wbiq
    p5z1GrpFDIy1SMuhkMGK6WYp4KeAmPoub8cR3zmIiFJO0FxjUsWwx07eZqfnTnbE+lnjZJ
    yGjVk4PBhWg/iKQ+YtL/bPMyqncr+d7fK4anh16IABzRpLbz0OY+I5XzRKs7UWIqKnKldr
    iyGyR6LJ8wPsr46aYhrfWLMEONR8XsQN2Rohg1GHvKWMVKJdC+R9n29/CmV+1QpQu3PBf+
    CQOAFf/6VbCzMAkz9mykVi+UmaSF6lQmnH/+iH1sIPznvWdxhNHN44xLLDstMAtGwWAgGi
    igue/78KAiDtBF8MokOHOLPV+7AkcvuC0VEWpz29lOnbLx8WOPDCnPLWIAsZO7s/rLVYUX
    Iv5xVKLKU/XqRWbIr3IdA0WCtDcFZlX3s1dRpSIvWIdSVsn74YeKBfCjXYYA
X-ME-Proxy: <xmx:jQIOaymazRgWGlr21_DMcDi2CfuwAtDLJswGeINxGlVp71hDofM_qg>
    <xmx:jQIOa2827Sj1tB8dXzZZo8dhJA9ktF3oTyxNc1IHPE3UXjn8zSSFhA>
    <xmx:jQIOa_pAOADCGjk6H2z-LYUG4aq8slXhdTQadrweF4S1fwO687_Oiw>
    <xmx:jQIOa3mOBatZ8dguG2G56adOvledSEYh3Xb1DwUKAxholpy78M1tPQ>
    <xmx:jQIOa9zwS4k4-_mSBzoO4DJCLCFyIiW7S9RTLTrzp1-vWTshuWDM0ymT>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:11:07 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 6/8] nfs: Use d_alloc_trylock() in nfs_prime_dcache()
Date: Tue,  1 Dec 2026 10:08:38 +1100
Message-ID: <20261130231032.2078979-7-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261130231032.2078979-1-neilb@ownmail.net>
References: <20261130231032.2078979-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

NFS uses the results of readdir to prime the dcache.  Using
d_alloc_parallel() can block if there is a concurrent lookup.  Blocking
in that case is pointless as the lookup will add info to the dcache and
there is no value in the readdir waiting to see if it should add the
info too.

Also this call to d_alloc_parallel() is made while the parent
directory is locked.  A proposed change to locking will lock the parent
later, after d_alloc_parallel().  This means it won't be safe to wait in
d_alloc_parallel() while holding the directory lock.

So change to use d_alloc_trylock(), which removes the need for
calculating the hash or doing a preliminary lookup.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 779a0fde9299..d42973bc7e5b 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -749,15 +749,12 @@ void nfs_prime_dcache(struct dentry *parent, struct nfs_entry *entry,
 		if (filename.len == 2 && filename.name[1] == '.')
 			return;
 	}
-	filename.hash = full_name_hash(parent, filename.name, filename.len);
 
-	dentry = d_lookup(parent, &filename);
 again:
-	if (!dentry) {
-		dentry = d_alloc_parallel(parent, &filename);
-		if (IS_ERR(dentry))
-			return;
-	}
+	dentry = d_alloc_trylock(parent, &filename);
+	if (IS_ERR(dentry))
+		return;
+
 	if (!d_in_lookup(dentry)) {
 		/* Is there a mountpoint here? If so, just exit */
 		if (!nfs_fsid_equal(&NFS_SB(dentry->d_sb)->fsid,
-- 
2.50.0.107.gf914562f5916.dirty

