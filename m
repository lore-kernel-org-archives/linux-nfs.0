Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080275;
	b=qzxPMYzot9+57F6PdjPUvdQu90Zc07xDWqrm5DpeTc46/k/IqXbYMwOHuvlTMJWI9a3H
	 r7xr5YU2Azfvp4avlq5guC9HJgK06vLMBCUtFoT+oUf67+i37b/Kbj6NISR5QiLtae0/Y
	 YopKKGjorVLPXkIx27Fk6PO1PU/9kLhDIe5gbJXctX3dTR5dxBfskEkMszillBLfz1kKM
	 vB26doiV1Tzth32WSZjyu5nV59yijgKRKVW0AHNE5IcUbU7EN2OaayUc6Xm7Ys5lnbllC
	 8sfp+RqRo0Uw7m3XkHLiQ1u/ShTZc7Sed6bRhjBYB3jeTt9jduj085KwYtpe6HsZwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080275;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=Hbkp+k7ZMUMmsElC9djGjv3fmS/zGII8fUHA8z83Od4=;
	b=PvXArlNBuL65VVWcE4f7a8whesZ9JTnQli5iv2o6cRStSWj57JEOq9xf1DwA5sIGtFfQ
	 vAoeowfBUifJcJfLtaxaJK0c4LDwirhifXPvJ9Fg4dMyoiiFSNFk6l4WQmMBv9ubmaaAs
	 IJiGDoujAXiiKa5BvDfJXQPw0MjRapzMA8IMUpQKa8a2m82SLAPQN8luklHuW5cStU9rc
	 Avm9EZeU5sq3ofeUgWkUpWKz3Sr3hTfCHSYLtbgOagLo+k8OUs6ZpcR5z/xgpmlmMYV72
	 HWShQy/lsBW6XQGOAzFgh1ELtRQhyuMKM3BQlj7Hm4dDIv1vDzbTuuhGx+w9f2VPQyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=dIKyE9Kc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=m2+hBf60;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C68606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=dIKyE9Kc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=m2+hBf60
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BD01614008E4
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:11:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:11:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080273;
	 x=1796166673; bh=Hbkp+k7ZMUMmsElC9djGjv3fmS/zGII8fUHA8z83Od4=; b=
	dIKyE9KcOZ0Vbu+O3c3lM/PMUlvIDodRgTQWoAnnlBaM8OlwFUahx3Gu5pSAW7Kg
	nTLwYm/m9kzz1/UkNdpwyWgXs3oApaxnNkxquaqf3fjfuw4xb8h2djZqj38yPgF5
	3EWJ1HoZ46IFnGtqsPZgjMSFiv9GwBdty+t1rc7a5IVjrDXqlTZfxLsW2YaHGFkP
	DpY82TO0haMBIb2XCjYL9fWxy6+ZniM5i/XpMN43ydvPhhwhRo829JQTkSHqub1F
	0JLmVM3pXrOjdXfyc1hdpP4D/hRGHviyxh/bPQZ0ok2M+OjDGaeQsNCGzdze1M1F
	UQdp8YWF6ew1zF95B/U6Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080273; x=1796166673; bh=H
	bkp+k7ZMUMmsElC9djGjv3fmS/zGII8fUHA8z83Od4=; b=m2+hBf60SfI2TP1YB
	8PRypSbip5MGRnPafdfahyZy0tGchiIiU81tNMeRTtCsG76d1mK3bxiPq9hCHOD+
	avEnudTSH8iDLvLtd5zoRpXPtMbC0nsN2mdvF/H1h/otRmGE2qBoEtq17S4fJi9I
	++bwQKva4ohvuZIyGbu4wV4z75H9uKi4TaAB0jNkebWOWvn37V8D9+ZdzhPchsCD
	hwAFx5R3PH0OAPbgfY/+UosKWTz59st7UVoFJXZTAGd47vVtnpRQOnYTSwgAlzFY
	1r8VbYhwKFcZOaaV/MIjjf5t2mYX1d9tSdSF29KmhZGimFTRzQh6OMeiA3rsq6ON
	hhmcg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080273; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Pn75ikawWhGERFF1BGo1UXJ/Si+uOS7L2ixHxr6mL1dxC8y
	52RiwjygqQw4LNSvJt+mrT7WNSv70S2/AxRTeEnMozjSaAHWvpwKIom347ytVlZ8
	WgomrkYSeXo7dQAhA0Fl9tiFYVnPKtbkS0sLRKdG2+jQwc/p7YFjTu2GNg9RQ5Pu
	neuraODVOi9o3aIw6enaBDZc1CHP2erxy5CjYJ4FFDwOPMmgpdBVybSTh30kOqdC
	Y7TyZnpr+Hq9dGnb7cFFcNEsn0SsjN4AtBRDr4mwXlDruTwgNrNEMy5C+rdS261X
	MGjjSjYuPP82B1TOdSIApLSBdJInRyzeCN37dcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:9XrR8557AXun5jqaIfICKz5TePz5L3jDCXikdlCSWx8=:sGjCD+DWnwboWL1MeYRtnOYTi3oNWmcWe8rXfFXojvc=;
X-ME-Sender: <xms:kQIOa3s-M_lijtSTF8lR8yBROsM9ikms6y0MWo9aD94zmKhOoXg1mw>
    <xme:kQIOa_UChYO3T2b07lRky_sX2xQ4XU3sDm02a4JEk5QJzCUh-6a9AIEsXJkL83lBc
    H2eLFydyesY4mcSl_GXCvOHVKXL8KDMRFQIgCmyYqyKcZ66ePPQ>
X-ME-Received: <xmr:kQIOazHzOFPJxl4R_Gw7HFXv0ElJWovVPOlKbu_qF4x_Sjv41PrUPZ2YjsNlQfbd7QNjyIAoB2ZwbSx6HgNhzkxqBltyCaU>
X-ME-Proxy-Cause: dmFkZTEwNMshHXZRvNjMVhDPnDsCRXLqWX6yCst+VylxB+cnj+uZ+C+F0nEyAB6MJTAsUE
    +FDHldGPpWzNsWrEhP3lGWYvcjo61hF1yWYNRvmWaTxvkALOoz7XSGGnB0a9J/nuMugYI2
    FZutzfS+k4Oclx5OrGNHsn8xy9rKWvrzjuXNKR2qetL4HYgctigiJDNNx8yOSzFTiDE6GZ
    ZSZxO0xLjQJnKLGOdOnm3ZOXxWG7JjkTXM0bGI2Qy+l45BJ4WEgvTJdo+NN1wOa4yRX3w4
    PMzSacHhNK2c7GAs7x7H2e0BN+ObP9yiMgJ8a7A+vZpaK1IG2X8DFkEoPPWim/BoMoMsrQ
    ifWk2MTJ6tKFNnt5D0JlGNGuAwtG/CUKfCf+YlwSz3eKoYLmtylXAJkmixKAHbm3W6aZ1r
    AuM1vtv6eH1/irNkH2zhICTE+VslTe84o4v7eZfC9C/s7LDRyWFNUG574dLkJdd1j+Z6BW
    GREncyY16q7iyTO3J71oWWUoAIHH3PhERzd98JP+QI55dVhwmiozfaPBCYnXIW8zUZt/th
    lbGRj4Aq1RbI4VTjfFY5A7W6mWhlqMbU5lWbbGARixh6UAVijcNTQpfJNt7qykmcHJvbhZ
    unVPv3Ut/JaNv85CuqjxKRGOL8h+0JRnC/qDIDhw5QnS9l2Z5eCnwfL1rlJg
X-ME-Proxy: <xmx:kQIOax28is4oh6ajFtfT58hdAgy1BJ8t0Eu2Y68YaINtgeRndbJNgw>
    <xmx:kQIOa1Pj5VvV9dU27OXKJqA-johT8wuk2VjHOrvo4fAwrz89dHpmfA>
    <xmx:kQIOaw62njlEfKuqQ7fnQM8ogpjEjxE088z9Yd5jOh82EAU0GCTrpQ>
    <xmx:kQIOa_1fRW8GqkLl4Yh8leYGheb99WUO66554EKnz0A9f_wdlL6WaA>
    <xmx:kQIOa5Ca86Tux9yOgVp5ml1P0o5V3yYG74n6V50ZpGt-lFVHcBvYqro9>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:11:11 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 7/8] nfs: use d_alloc_trylock() in silly-rename
Date: Tue,  1 Dec 2026 10:08:39 +1100
Message-ID: <20261130231032.2078979-8-neilb@ownmail.net>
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

Rather than performing a normal lookup (which will be awkward with
future locking changes) use d_alloc_trylock() to find a dentry for an
unused name, and then open-code the rest of lookup_slow() to see if it
is free on the server.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/unlink.c | 59 ++++++++++++++++++++++++++++++++-----------------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/fs/nfs/unlink.c b/fs/nfs/unlink.c
index c8d712204e64..15c42d82a8d4 100644
--- a/fs/nfs/unlink.c
+++ b/fs/nfs/unlink.c
@@ -448,7 +448,7 @@ nfs_sillyrename(struct inode *dir, struct dentry *dentry)
 	static unsigned int sillycounter;
 	unsigned char silly[SILLYNAME_LEN + 1];
 	unsigned long long fileid;
-	struct dentry *sdentry;
+	struct dentry *sdentry, *old;
 	struct inode *inode = d_inode(dentry);
 	struct rpc_task *task;
 	int            error = -EBUSY;
@@ -465,26 +465,45 @@ nfs_sillyrename(struct inode *dir, struct dentry *dentry)
 
 	fileid = d_inode(dentry)->i_ino;
 
-	sdentry = NULL;
-	do {
+newname:
+	sillycounter++;
+	scnprintf(silly, sizeof(silly),
+		  SILLYNAME_PREFIX "%0*llx%0*x",
+		  SILLYNAME_FILEID_LEN, fileid,
+		  SILLYNAME_COUNTER_LEN, sillycounter);
+
+	dfprintk(VFS, "NFS: trying to rename %pd to %s\n", dentry, silly);
+	sdentry = d_alloc_trylock(dentry->d_parent, &QSTR(silly));
+	if (sdentry == ERR_PTR(-EWOULDBLOCK))
+		/* Name currently being looked up */
+		goto newname;
+	if (IS_ERR(sdentry))
+		goto out;
+	if (!d_in_lookup(sdentry)) {
+		if (d_really_is_negative(sdentry)) {
+			/* try to get an in-lookup dentry */
+			d_drop(sdentry);
+			sillycounter--;
+		}
 		dput(sdentry);
-		sillycounter++;
-		scnprintf(silly, sizeof(silly),
-			  SILLYNAME_PREFIX "%0*llx%0*x",
-			  SILLYNAME_FILEID_LEN, fileid,
-			  SILLYNAME_COUNTER_LEN, sillycounter);
-
-		dfprintk(VFS, "NFS: trying to rename %pd to %s\n",
-				dentry, silly);
-
-		sdentry = lookup_noperm(&QSTR(silly), dentry->d_parent);
-		/*
-		 * N.B. Better to return EBUSY here ... it could be
-		 * dangerous to delete the file while it's in use.
-		 */
-		if (IS_ERR(sdentry))
-			goto out;
-	} while (d_inode(sdentry) != NULL); /* need negative lookup */
+		goto newname;
+	}
+	/* This name isn't known locally - check on server */
+	old = nfs_lookup(dir, sdentry, 0);
+	d_lookup_done(sdentry);
+	/*
+	 * N.B. Better to return EBUSY here ... it could be
+	 * dangerous to delete the file while it's in use.
+	 */
+	if (IS_ERR(old)) {
+		dput(sdentry);
+		goto out;
+	}
+	if (old || d_is_positive(sdentry)) {
+		dput(old);
+		dput(sdentry);
+		goto newname;
+	}
 
 	ihold(inode);
 
-- 
2.50.0.107.gf914562f5916.dirty

