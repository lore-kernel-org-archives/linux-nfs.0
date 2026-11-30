Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080253;
	b=rVLjEJrpQUZU+RsCDaztv3jQ4AeYrFC74LzPWST2K/8jr1I2YfRyzyExtBdOe7DKfV2a
	 eEreRx+OYz0sdPBILtx2satybzcoqzBkEf+9Aa1iAcuNyMgXxNuL0mEGpuMF57vJ+jceR
	 ZN/+Z+zB/mFx3HSFeGIBHCRfP9fd2vQIzNHNl2ABCWAUIBZTG75LnwemSwr+k8H9mzkmh
	 2Ps755A3/gO5t+OffuvATlQWv2GTf2DY0/5ARPUfWGk1lKuiarhSGcoifYqdHZSFWgjVI
	 Hfvp4dZ3RhASaoCMB4XYkwGaxHeB/yvxNPjuY5e2w6fREeJ8LzgRKOhZp8KZDNwklWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080253;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=IeHD4cp86PA1ytXwQH8xDEZy08VIeGcyhGMcPsp72Zo=;
	b=soZDKxCned6JNq9ACX/BiP4FXi5tnhq6wPK3sUlzFpBzcIt4k+l4wzw4u9EwBayfbYrj
	 TaOYgPJOBTczag2vXrI1u9iaUdlW6mP+RBQOCP15VBgF1eBZB/PwXrQ9XqimQ2mYACG6N
	 ymArPTEhyDG67PFWt0gP6RDAwslHJa9t7mlRXGuERrP64C6X7rvYr6wRhxY0ZHPP6LBdL
	 1fI2yCQCb3x1EfocsN0OCsP55j4b38OvIbRPiWPKUV4TpGVOEaMQqgx0PWN8zxbNfaLXk
	 5qhoe1StEydtq4Y0ILfC1RdZGj5ZqMnG2Sua6oZHc3R1pPlobGJStLaACVsu2nBtmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=AAqFBXqh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="g/Cks4Hx";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FA0606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FA0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=AAqFBXqh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=g/Cks4Hx
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 63A3314008E0
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:10:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 30 Nov 2026 18:10:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080252;
	 x=1796166652; bh=IeHD4cp86PA1ytXwQH8xDEZy08VIeGcyhGMcPsp72Zo=; b=
	AAqFBXqhi6b9wYiV954xBRNmXC27IJs0OOHynMCCngDxNhdWWddOxIJEdFEofM2X
	whjem9LV9gee+8BdMK8SZvr/od6Y05691llWJpfGItAG+xi1WKVXJ4oHdDrnsDMg
	tgDAKVM5z/D59pFx3YXLdKWMXbrSuqHWZCzjRg9AkeH5ust+GgRsxhlmI3WLJAQA
	cNmMgrdkZWS82sXXKql1UpKIEUDd7KzmMyUEYidahxs8LxF/evZ2tu7GHIUneFGk
	xLCuSCgt4SSZx8oKYBQ3j+ws4z4/Fsy3q2aFMF+Cfks95ohoTP5stoPSDHLDAZYL
	C851imryKSG2YzCmAibZTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080252; x=1796166652; bh=I
	eHD4cp86PA1ytXwQH8xDEZy08VIeGcyhGMcPsp72Zo=; b=g/Cks4Hxbw6GsuYDJ
	cAz3sn8ILUxv5e6h0fsq9n9Su6Smj5ypeaoFUUb6R8kXLnI5oANUnnANTKAFrKLQ
	FVnF/6E7doKqMOJ5U59Xu322h6HID69kd7INmPYBl1EtPAs0rXJoAfJn0ZOD45Va
	fEoBYBw1/uq2jYYeXCVRESE/rt11Ed5z8LJBBvmsw3vcHy2hh643v8aRxu3kENar
	MoehNqFjvwCYVtZqvK6LijblmBMcwRY6IABoJ6h2O4RKEdPyjAXAgk8BjLZMkYWU
	vBcCn2zjnGqWL6Ksd1+GiKk/euiNcKtYEAK9pUniJgFsQw5CNqPY8bz/Cndls4uf
	mjfUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080252; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Aq/37YPgO7bWudW7ohTxjsEu7wMog31q6u1Bldr8AwH18tL
	HfZeyQjgq21tuz1G3+VBr2EH0gFoeCT/WE8bBprANyhWLQ9ZmSEFVwNF5zZ2SAIA
	I6YuJYxaGERxRG4lIlD2gJrpOs0gKW6elnhS75wHAWm/E4Q95PEZr850ieb/ImTb
	ACcSWYS5gPhhKYhHh7QXIe+XzMfJ8OpQAhiZTAgJDRd/I/uPVQab4scobmOjjjep
	LmIvOOOBb1ueq4L7cIFYffQY4Woiv4awY+Ccgv0vCFTFiID8ch7U101PA4ezUfIt
	Y9OnVJ5b72zsukp9uhZNo8x64P1E773BD2I7U3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:jk7GVQmp1yNc3/Ur9WdcHKR1BuNmirdsRo4PopwOXZU=:8tQSKtwNGTVYxACiV1RNlo12mWQwxtz4Uor5skjJExo=;
X-ME-Sender: <xms:fAIOawgznqvc-67bKzxRlYyIhgsDjDrmdAuC1y-C1OJuEdetfQaJYg>
    <xme:fAIOa_7QwUpWQc3Z3FWfD2LPPfFWTqCZAEr-q0SlY0doByjbkmIr29dZQd8M6txEh
    emEab838fWiiCY7d2LzlkUtQBHvng51poQSjsvJ0sAJGBMWAg>
X-ME-Received: <xmr:fAIOawbDhIeN3yoouMJBqdPhsUlSTIN0fWxRy33stHeRayZhbFf30cQosF6tdo2_fKhXRMp41U7QiRkX5OCX_dj8yg_iNCM>
X-ME-Proxy-Cause: dmFkZTEdd53k9kM3xbrY1x/IP/EIoHWrYWi3epV7Zyi3mKjijYDzBexAU1nkcfrGCBAR0P
    Mlxiwe+kCoahN2fHyJItcvZZ+9GBw5uMX94EkPdsXwexqtjJTyo0x8HU83Vl7Q0ElsD/Ka
    0v5uTNf7SRbXEBCBA+7cV2NUokCXpcWinSQC4WggscQxjw81okhusEP9nUNMWem2OsZiY4
    rQn0FopaYNUNPRCG1UOFeC/vhiafM7ti2aNzlegXeyCNLIyf7A7tF2jblG8E57F+DfSeuc
    L5DLLZFgAu4fCLNxBcuKcRgMNpjV05PyjsKX01zu3FuBBi5K5ek4a8aDfyWZ4v10WKR/q/
    /vYCG+3TDILSGjV5nQopbaYmdg+gRTGxMWd79vc1vZx+qf6FtJJPHZ1KfgW5MIJZXKII6M
    dEgQAKSLM7WIkXoiKfT3my52mFqmYqneh0xMrnareZgsLLIPCV0QaAOo95RcU53gCLh0eg
    5HBvFUw0AFvCOZDazBnyH30LC8nAaH636jp+ryVRgV5iyPjL+zPiv8DVwFhXeHc1xMh2Ut
    UeUgL94GmuXB/kA1MjAIzYJhtpiSeX+eL1uQfEL1ipwWPCaoldwftL7EpBVOmIqSxS1t0F
    ybfbz2r8cK1l5yQqmffsVZg3g9GNshIipUA2rqoQTef7Phmj6dt3xCX6UIsg
X-ME-Proxy: <xmx:fAIOa86X531y5L3WHTgpVhbB39R7dk79lBT8PH7au6J9m_JPDQ5QBg>
    <xmx:fAIOa7Bz_HhV5mVyNe7sK0Zwmeb8QcgsXrvhgTVen1fUs0l3p61jDA>
    <xmx:fAIOa6e7qZ1Pf4gzNjR9_l6xnG_kWVjON6aMb_VDwQixI2leb2IBWQ>
    <xmx:fAIOayI4CsZa6T8I_FgF4UpPsRNKi8JJsJfrYImg1WR-iOhNJBY0PA>
    <xmx:fAIOa2xZKpEpHNvlUAiChyAnCzChuanB5aE4JibCjEMekGpKlUKRZBsO>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:10:49 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 2/8] nfs: remove d_drop()/d_alloc_parallel() from nfs_atomic_open()
Date: Tue,  1 Dec 2026 10:08:34 +1100
Message-ID: <20261130231032.2078979-3-neilb@ownmail.net>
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

It is important that two non-create NFS "open"s of a negative dentry
don't race.  They both have only a shared lock on i_rwsem and so could
run concurrently, but they might both try to call d_splice_alias() at
the same time which is confusing at best.

nfs_atomic_open() currently avoids this by discarding the negative
dentry and creating a new one using d_alloc_parallel().  Only one thread
can successfully get the d_in_lookup() dentry, the other will wait for
the first to finish, and can use the result of that first lookup.

A proposed locking change inverts the order between i_rwsem and
d_alloc_parallel() so it will not be safe to call d_alloc_parallel()
while holding i_rwsem - even shared.

This care should not be necessary.  The only case where it is currently
needed is when O_CREAT was not requested, and a negative dentry exists
in the dcache and was approved as valid by ->d_revalidate.
lookup_fast_for_open() will find such a dentry so open_last_lookups()
will bypass lookup_open() and no call to nfs_atomic_open() will be
attempted.  Unless...

If lookup_fast_for_open() does *not* find a dentry, but a concurrent
thread starts a lookup immediately afterwards, the result of the lookup
may be found in lookup_open() (by d_lookup() or d_alloc_parallel()).
In this case and this case only a negative hashed dentry will be passed
to ->atomic_open() while the parent lock is held shared.

It might be good for lookup_open() to detect this and handle it the same
way that a result from lookup_fast_for_open() is handled.  However
nfs_atomic_open() can achieve the same result without that help.

nfs_atomic_open() cannot rely on O_CREAT to determine if
nfs4_lookup_revalidate() was called with LOOKUP_CREATE or not as O_CREAT
might be cleared if there are permission issues.  However it can rely on
the "mode" argument which will be zero when O_CREAT was not requested
(build_open_flags() and others ensure this).

So if nfs_atomic_open() is called with a hashed negative dentry and with
mode of zero, then it can be certain that nfs4_lookup_revalidate() was
called without LOOKUP_CREATE so nfs_lookup_revalidate_negative() will
have done a proper revalidation and the target is known not to exist.
In that case it can safely return -ENOENT.

The other possible cases are:
 - the dentry is in-lookup (it cannot be hashed-positive)
 - mode is non-zero, so O_CREAT was requested and exclusive lock was
   taken on the parent.
In both these cases nfs_atomic_open() has exclusive access to the
dentry and creating a new in-lookup dentry is not needed.

This means that the d_drop() and d_alloc_parallel() calls in
nfs_atomic_open() are no longer needed to provide exclusion and can
be removed.

There is still a d_drop() which allowed d_splice_alias() to succeed.
This will be removed in a future patch.

nfs_atomic_open() already returns -ENOENT for a non-d_in_lookup() dentry
in the O_DIRECTORY case.  In this case mode must be zero, so this can be
combined with the new test to have a single place that checks d_in_lookup().

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 39 ++++++++-------------------------------
 1 file changed, 8 insertions(+), 31 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 6938850d7a94..06708ee96b04 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2129,7 +2129,6 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 	struct inode *inode;
 	unsigned int lookup_flags = 0;
 	unsigned long dir_verifier;
-	bool switched = false;
 	int created = 0;
 	int err;
 
@@ -2143,16 +2142,16 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 	if (err)
 		return err;
 
+	if (mode == 0 && !d_in_lookup(dentry)) {
+		/*
+		 * Create was not requested, ->d_revalidated accepted
+		 * this negative dentry, so no need to lookup or open.
+		 */
+		return -ENOENT;
+	}
+
 	/* NFS only supports OPEN on regular files */
 	if ((open_flags & O_DIRECTORY)) {
-		if (!d_in_lookup(dentry)) {
-			/*
-			 * Hashed negative dentry with O_DIRECTORY: dentry was
-			 * revalidated and is fine, no need to perform lookup
-			 * again
-			 */
-			return -ENOENT;
-		}
 		lookup_flags = LOOKUP_OPEN|LOOKUP_DIRECTORY;
 		goto no_open;
 	}
@@ -2174,17 +2173,6 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 		attr.ia_size = 0;
 	}
 
-	if (!(open_flags & O_CREAT) && !d_in_lookup(dentry)) {
-		d_drop(dentry);
-		switched = true;
-		dentry = d_alloc_parallel(dentry->d_parent,
-					  &dentry->d_name);
-		if (IS_ERR(dentry))
-			return PTR_ERR(dentry);
-		if (unlikely(!d_in_lookup(dentry)))
-			return finish_no_open(file, dentry);
-	}
-
 	ctx = create_nfs_open_context(dentry, open_flags, file);
 	err = PTR_ERR(ctx);
 	if (IS_ERR(ctx))
@@ -2235,10 +2223,6 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 	trace_nfs_atomic_open_exit(dir, ctx, open_flags, err);
 	put_nfs_open_context(ctx);
 out:
-	if (unlikely(switched)) {
-		d_lookup_done(dentry);
-		dput(dentry);
-	}
 	return err;
 
 no_open:
@@ -2261,13 +2245,6 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 			res = ERR_PTR(-EOPENSTALE);
 		}
 	}
-	if (switched) {
-		d_lookup_done(dentry);
-		if (!res)
-			res = dentry;
-		else
-			dput(dentry);
-	}
 	return finish_no_open(file, res);
 }
 EXPORT_SYMBOL_GPL(nfs_atomic_open);
-- 
2.50.0.107.gf914562f5916.dirty

