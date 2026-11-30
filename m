Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080280;
	b=WRxg77N33s0VYjXuIDEFUFszZsKuQR5WAFu303p8PZ276HYz5RRV7+lUhTem7RqJyvPW
	 S4FJc5uxX1MsxOHO/pyWV70zVrfkB/snQ6mRtk0UEbgVB8soIXLe5GN1vNk3lFqGOIrCz
	 Yzc8Cf0senEtGtsM/inr4h82+8GP9k6AAvVmyWnPiu7eCiVYjP0b1q/Kccf1PjhTu2etT
	 ml7ivg68esE+K6GHsiVCzs89YnY3OED6pijQHPusQxq+FelYO6QGty2/CduZMfKECFPgJ
	 oB+KpB2SauQ0xeiwdnCiuXno1z1I5a4HxvaPSV2gvqDC72NG0JPsdNhwBpVQlQDzcaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=Iu5pFpph4hBZPi0D3FHOTjIsIb0RTyotqZv90t3fYvI=;
	b=Ww+vpE9keBTVZEVmT5adOTXWeOGDkWaBcBnKZvsgV9+Atl/714vncJ89K6XICKtHyif2
	 t3+aD/AWZ58Lj2seHvI4x0Szxu8O+sUxG0AgrNiyVa2G0iWh1haaUMRCr7E7R/Ao+Y+/a
	 ljRSQVX5DP5Xd0Ev41/A7/TUmPrubNyp/rcSAFhtApF/Nsh+i9NVaBtcON5CF/KukszeP
	 HpemX7GFu4JhRup1osU/OGcVtpcs4SluRJGjrLsC0eUTUN4bvUMB/mENhOfcVZQI1qN4z
	 qMIJkMNE1AI6Vse4hqZKywPFYGMJy6OF/JEMQRetV8+km4Ecwow6wwJkKrqnQI1Dbbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=o4ZI7YIE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OOmZALHa;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE349606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE349606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=o4ZI7YIE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=OOmZALHa
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CB1FB14008E8
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:11:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 18:11:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080278;
	 x=1796166678; bh=Iu5pFpph4hBZPi0D3FHOTjIsIb0RTyotqZv90t3fYvI=; b=
	o4ZI7YIErbyshR9wkBuEJ5e7VDmep9BEfGzXo85uEekKycH56lwlwLzKVG9vBZkH
	1xEzneLIMVilv9+U0wJ7z4iu9pIyNX3VCG8IrCd8xGKNjE705JXweM7VUc2orMB7
	B0jzJuR1yKJDxdxIhfTwWFKkMXnj4VUcmmYuyus+DpNSYzWsLDzcy8h0HdXqw/uv
	mKX680DuMYv8b7VjnGtQKdQ+JlIpgm40947C3F97wmoyltqNq6o+jt3vFTvs0WrT
	WBHiz9Q9LlFo1s+DLIoLJVCEZnmbocdnZBw79jxWJipqY5hksX5EkEb3A3UAkXkd
	Lx22Eo4piboljnn9fs3eJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080278; x=1796166678; bh=I
	u5pFpph4hBZPi0D3FHOTjIsIb0RTyotqZv90t3fYvI=; b=OOmZALHaZgqOfT6hH
	AW5J8EW1R45ebs+NuYx8dK2QV9Ppoo6N6/dzgIDspdFhL+pgtuY8wR3o6DbQZ0a3
	ysgYkMptbw0WJL2Vd7pLPicWnYC7SeqHoMraxhh9DYK5QrybKAEKsEXHtlreyRLD
	YKkkTEGjQN8wQz0YWt0fu0632OJZhc6PNpDrjWpsGe9b13X2dOFvQgORlkH/P+6s
	+CpUflulBx69BojKy75lnjGFqv7cWIjdhOT6r5GIXhtE56sOTMWDqKkfp6vXSave
	GxcEoeF0gGNu+DtAoNnKGBTVH//E4kzOfwNFq2VvQe+HchWJgkK1sp1xyvx52Cgs
	5u2uQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080278; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:laOSCDQVTmK/UjtTZLnkD4Bs6CoNGScrOtpMPokuu1cAi3a
	fCCu/cR492BxtAqF4/YR/q0SXeW5cfxoFqlWPk0+v8T22TbjUSOP7pMnUeGYfxHK
	zNOfxcHerBR54MS/p3xozK0pVK+44mLf+ABpfcp1HYL3IghwnWfO9VnATvFTsrOL
	a5/aBlrWHIAMz9oBunW2aMg5/b7ilcwfJJh2FqB0FKxEa7YyIutFnck+rCfcWXw6
	rSBVLS3R8wih0N3OFLKRdYeeT6btS/EvTgiJkXWpeB2+IEB7ThXbxO3MhEoX6awp
	uzMwmnXo5+U6RzHhQ2zN0HHee3R5Eq0xvDzd1JA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:qUWOwowkXJW/z6I9bjBP25OmITAbWLyz7BLqbW7xHQ8=:mPoxzqYpRO3gTgz5Ot+KYbFMaF7zcFRUGeZE6NL+XX4=;
X-ME-Sender: <xms:lgIOayxHDr7_zclXsF2LIDg5ZjNaobxqhrcKcGFEkufd8yCvbtH7pA>
    <xme:lgIOa1K8wp-QMgKb6DILa6Zd623EHntA8ZmJXP7vhwwcs7rISlFZ0iRY5IaCWDDJD
    4Gjr-iLbGrNZrpAb-PKPQTivD0JrFa8167_bqMiI7L41XxxO_Y>
X-ME-Received: <xmr:lgIOa8ptxlW7uGqJKPh41P5yPFFtSgydhKfhatQDa35KMvRJI_UcOPMnDQQGNPyA2MVjtMDg42QaK4cjG07DtOSqxEz6ru8>
X-ME-Proxy-Cause: dmFkZTGyTVF2VZAz6pJx7HsHerolktuwB4YKVmxk8qPKdn/DJeGSAtNtXXhyI5BGw8CWBt
    3n97KmeFAMZshe2OqPLGgEBUNGLqB48VFre8jxeo+mil7TRhC5Sk2q2UKMMDEb7wujYXUP
    CQKarWrVsAD6tqiym0XZCdiD420aN9wWgvSTSfvQMaioyqmf8F9bZSy3wLRtNU1IGqizKU
    C88B9alxGBj2QDjpyM9JkbkMqFW98OO8ogZYGJR2etqgkg69Eiuh6bz3hrzc+xkaPYXJFs
    mkwJUZMlJjp2deEyffyMwIKlh14+l03Z5tg86G9exac/rbeBc/ez1QtECSHQRphk9DK1AX
    WakuhGnEZGeuXF10zzoT6JTqaRHsF8hatSrVNFxHLwv3ly5ROBa/xkXcZ8CrBxNC4z05lA
    dAe3HnhXb7uXBSHBDRyRkRkI/EEhErYe7FWJT2hnGt3+aEc/qbPDu25IACKKnVPgZu0jYH
    6xxoqjoXHyhBfZcOHf7JmxwAVpGCuxxgWdpL7BFYv+Gw6dqQCfQE7J+wZF9kSSrSLgWcVj
    2avpmP+DJqfN9Q736O6JMTp2D/B5NQ7Jd6RaDUSmmTVeG+S2gBNnYsSCx2QoTJh3AvNoKB
    lV5Iapi8b0U2zInTTjNJ/IgavSNKun0rXrcSMOpuxg37HSEP3Be8FEDZSyPA
X-ME-Proxy: <xmx:lgIOa0Jl-bPk8ONmTo5HvMy_P56jKd9Yr2NhRVrqkrI_gzy9CVgklA>
    <xmx:lgIOaxQmF3ynzC2ydAfL4UUi7QEkfWs3-N9K0uX_xZ86Dpa_oBgsiw>
    <xmx:lgIOazuIfRhj3ZLZDEDlIp9p4yuCD4egpm7T4axwXZMwDT9nePIiGw>
    <xmx:lgIOayZLdUz_oQ8IFrFa3zeBJhDbaitT776PW6WiZTFMCiwAVp-09w>
    <xmx:lgIOayW5EtlH6RJhSakd4wjNUZCNw0OQySpLFo_LaM9ifdUCc0IqQfeU>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:11:16 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 8/8] nfs: use d_duplicate()
Date: Tue,  1 Dec 2026 10:08:40 +1100
Message-ID: <20261130231032.2078979-9-neilb@ownmail.net>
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

As preparation for d_alloc_parallel() being allowed without the
directory locked, use d_duplicate() to duplicate a dentry for silly
rename.

This results in an in-lookup name, so d_lookup_done() must be called.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index d42973bc7e5b..5a31363ec303 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2806,11 +2806,12 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			spin_unlock(&new_dentry->d_lock);
 
 			/* copy the target dentry's name */
-			dentry = d_alloc(new_dentry->d_parent,
-					 &new_dentry->d_name);
-			if (!dentry)
+			dentry = d_duplicate(new_dentry);
+			if (IS_ERR(dentry)) {
+				/* Keep using -ETXTBSY error */
+				dentry = NULL;
 				goto out;
-
+			}
 			/* silly-rename the existing target ... */
 			err = nfs_sillyrename(new_dir, new_dentry);
 			if (err)
@@ -2875,8 +2876,10 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		nfs_dentry_handle_enoent(old_dentry);
 
 	/* new dentry created? */
-	if (dentry)
+	if (dentry) {
+		d_lookup_done(dentry);
 		dput(dentry);
+	}
 	return error;
 }
 EXPORT_SYMBOL_GPL(nfs_rename);
-- 
2.50.0.107.gf914562f5916.dirty

