Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080262;
	b=ghm1zp4HZq0GiT0dYzHnxsADSv6HffPkX3NVj0ID7ny1CJiH8f0jxNfJ+cTgQ6SSyI5S
	 6eaeCvGGAbdkGmdJn5sv6Vs/OSWmWVP38VCc/sXCOiYN8F1+AjEg7GJj9AI3RAoxnY3tW
	 BjJ3DgkLytFQf2FpMgAY4kO66GHuP/QmOjzrGBo/oBarrk2xLWUIZOHfgnAf30ODRnaYV
	 ITrigbce1ndx2E67b9gvGOk+60awg6WrC4xkHCh1116I3hIDQImJ5+yC+t90fqbvbEFMo
	 /zbqD7LtLLRT1ePJZwd9u3LzGoQb5w4USmO2UHbGJSpBZYnX8tacFu361V3DNKD0/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080262;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=bjW0MEdAqhUfHn3fFu0+jm+iGyPOKdTTFTwlxtkHH18=;
	b=x+pKJlhGzs51CTDTWQHY/iaxKawr5IQOi1RMP/xYZThgbH7Qc8p8kCLiZvJ1JSmGAKUE
	 rtivTjv/F7PXNWmEglwJFZ6TTlO6tRESnrhGNW4LDToNhnZPhMinySmAFjtGv0CVqKeGe
	 DwvCwYDLGnnDCtuZOgCCwylAhm1zdLYA3CHDFCi5PaZeOySy5OCN0wD7GCe+JlB/YAI5m
	 QhZ/C/1gEXs2MVAbfowVF/of0n2iTDYc29AbJCJ9x7QSpSpZflp7MO7chTtvgoJyOg6EE
	 oCHxZs3PdDBd2KtsYK5Pm38fFX08GLS7bfqWDMCeQKPGdSiBRoad/ezqvoaPsONI/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tFcfquN9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=VGDxOEpu;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF680606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF680606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tFcfquN9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=VGDxOEpu
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id EF655EC5198
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:11:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:11:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080260;
	 x=1796166660; bh=bjW0MEdAqhUfHn3fFu0+jm+iGyPOKdTTFTwlxtkHH18=; b=
	tFcfquN9RxNQgrZfsqsVtgBugSBzNg+UH3fOzGdzNZ6V8gnP6HXvOnTXTyQnWcli
	+pTTMAM3tr8UUdS/e4ofGRI7ISKRjblF/FSv+XP3kibNr9iLC3KSgCQzZaAOlxK2
	JzlTPrnMz3fwCwVk6ABXIKW6A1H2Qg3UMyi/1Io0l5K8ZQe339gp3Skdsh7lCcOp
	jSZSgTcGRVPlywcU4vGA/AODrosFZ0JJO/6HXEsSukN9jPTNFE6atVTeNmiFCiRD
	8P3LmWySvspGkZn1AyK8IX0694KQ/OyWdrEyPags1ZlBAM6uApuM//AQ75lwETFY
	K6QZviaoPDlMPpcWopZc6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080260; x=1796166660; bh=b
	jW0MEdAqhUfHn3fFu0+jm+iGyPOKdTTFTwlxtkHH18=; b=VGDxOEpuXc4ETIz0h
	PPopGb1/TzNYwJklbkbOyR48DTiFEXH8CDnFqRe90GJi0ZpoIV6H4402aEej28re
	M/OwboY70GwCtM38A15PaIoGlQU6mTkoQuwWUa4NEiLDXtyaLt3MBveeqI64HA3/
	euiexa7egJ5M4/0zOpIqNc5WuL0fTzXhEP5+JWLQCAfOweqv6OuSf50BJs+Qpgd3
	DsMjpt69LV3cF3SbOt84wfo+C0yplAGUVlaXGAgI6kCz34H4r2dlvRdjHUEHwjT6
	GaFRJV1BregEOVP0Vt539b4StTtWWERUXynOGJOFvweHIdjk+wuc2xbtaBepngGr
	VGwpQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080260; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kEfzVi6uSRRbTzX/LERo0ZnRdw11DJuD/uuctWbcp8wryQY
	GBc0mOKU4yMYBz9ZMp9aA9DrFe3l7EnARFf7xY9K4BkeeSWaMOTFukbH7BL47eZF
	+SOaAguZkOtYT7SmMzJcuNPYc0G50hCTySGS5ppkuB6PedfKj14ibtqJRQJBprnY
	9yVUwBaEvRt7GZDzb9sL2cQNH89XhyeXP3L6CtKqLmGpvOjBgzxyaRYy130Tn+fA
	uxvXbxcc7/yeJmUUaR8qUHHxRiH9caIs7dgF9wGfq939yIHM7QXDzr8EWpiJMihS
	daCAkQwhwG6eigSfs798upi6TCaQi7B3o4Avjsw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:YizaeKfqRNnY4mkezQs9Fed9vY2ahsa41BkIj1ID3uM=:o11YvVqlp16M49f91zrLI88lfzdTpcghDWpHOYNQF10=;
X-ME-Sender: <xms:hAIOa6FbdvY2Xpl3706iZSAvYECB4DqMUn4mK-9sViQ24VxXVkPI4w>
    <xme:hAIOayOQUHgPDVsOkUS2alWsVYCOqXDhEL5_fcaC0CGGWUNHRM_LAw6nhKRA5qzGt
    SkN2srzS7kdAuwRsRHWQ_y3ormdCEhh3-LcKBkH5kQZ_Gka0dg>
X-ME-Received: <xmr:hAIOa8djI3lSKUZl8xhwcZ4puCvEk1t02a2n5UgOj282afST4FHi2vfsjTUUifW8B28rkKuEI1_bcKywetaRhVArUbatWGw>
X-ME-Proxy-Cause: dmFkZTGC9mB7/hYurwt00/YZqL2h+nvL69RP0FcWHmFU1tF8KJFKYyigrW/tu9J2VNb1vu
    oVop9cFMbxOBF8vU0oPnhXU0WnRFbgyokIJCk/5wus+wQwKAKnW2TvXeLNQgG5aGtbisjL
    fEE5oqhWb79UMP64csWa7FMquiCIrQtjWettazTKB1dGvYQ3y05Y8Uxh0v0cqIe2PJINoj
    KVpv5n8ESNxXT7oD9RVKSQsqd4OYF1ntWheNnuSqUylLIAo6fjMZTP3stTlJeGOa09wbiq
    p5z1GrpFDIy1SMuhkMGK6WYp4KeAmPoub8cR3zmIiFJO0FxjUsWwx07eZqfnTnbE+lnjfL
    IAPvOBIK3eXPqxmG2LPSSibHorbXGhl3gpNgS+l3jrN/MzFfhiaQoQ4RPpe21J3fg4Q0TO
    cmRpLPSDWNcdYczh8lCDYyxqtFmP7KUGjnEFip844VsbgCPpdjCYkxA4SxV/Z2DPtR5sk/
    YTRzqhRx5R0ei8LmmHdybtJPh2GBwk05pCPUfUGTYsayDZTGXQeFPpgeHrufdMQoGO4yp0
    r3Xg0ir50OcQm6qNsuTUy+TE4fer75CCzXyUwdmBXGBSWs5s+tP3SKh06x1f1lSKBz0ySC
    OkSRDk3jrEuQ3V+GKJzfSpEo7N5SHH3CC1WrILmpZVX8fJwGWunkwyhvnpdA
X-ME-Proxy: <xmx:hAIOa_tvy3J8sJQV_BLDu2CL5XldKV0-A5qRCeA3iAmaCCmWMAa7_w>
    <xmx:hAIOa9nss8FnamxI-eMP34fAh1vfYQLpLZ1Em90R5Hf1FDNloL6KoQ>
    <xmx:hAIOaxwob6ryCt0wMPGbw3IhszzwdSx9-27L5lsfjarH8MLfSQREQQ>
    <xmx:hAIOa_ODZgeEcrH2U56u95hrlyV15P_c3ILh7rjFJ_oBnkIfG0eDxg>
    <xmx:hAIOaw7_JI1oQIKXdJGvXndxwVCEpNw509WTO40wAX7Zt6XmAgTnjAsf>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:10:58 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 4/8] nfs: don't d_drop() before d_splice_alias()
Date: Tue,  1 Dec 2026 10:08:36 +1100
Message-ID: <20261130231032.2078979-5-neilb@ownmail.net>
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

nfs_add_or_obtain() is used, often via nfs_instantiate(), to attach a
newly created inode to the appropriate dentry - or to provide an
alternate dentry.
It has to drop the dentry first, which is problematic for proposed
locking changes.

As d_splice_alias() now works with hashed dentries, the d_drop() is no
longer needed.

However we still d_drop() on error as the status of the name is
uncertain.

_nfs4_open_and_get_state() is only used for files so we should be able to
use d_instantiate().  However as that depends on the server for
correctness, it is safer to stay with the current code pattern and use
d_splice_alias() there too.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c      | 4 ++--
 fs/nfs/nfs4proc.c | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 836be9e37341..fe04762eb10a 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2355,8 +2355,6 @@ nfs_add_or_obtain(struct dentry *dentry, struct nfs_fh *fhandle,
 	struct dentry *d;
 	int error;
 
-	d_drop(dentry);
-
 	if (fhandle->size == 0) {
 		error = NFS_PROTO(dir)->lookup(dir, dentry, &dentry->d_name,
 					       fhandle, fattr);
@@ -2374,6 +2372,8 @@ nfs_add_or_obtain(struct dentry *dentry, struct nfs_fh *fhandle,
 	inode = nfs_fhget(dentry->d_sb, fhandle, fattr);
 	d = d_splice_alias(inode, dentry);
 out:
+	if (IS_ERR(d))
+		d_drop(dentry);
 	dput(parent);
 	return d;
 out_error:
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..1781bea5e3d2 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3118,7 +3118,6 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	nfs_set_verifier(dentry, dir_verifier);
 	if (d_really_is_negative(dentry)) {
 		struct dentry *alias;
-		d_drop(dentry);
 		alias = d_splice_alias(igrab(state->inode), dentry);
 		/* d_splice_alias() can't fail here - it's a non-directory */
 		if (alias) {
-- 
2.50.0.107.gf914562f5916.dirty

