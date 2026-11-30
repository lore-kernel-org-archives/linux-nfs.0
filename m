Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080266;
	b=V398XNccbsE4pCJwuS8CgFxPoyxVH/Fpw4/2uDwZ4UtNpeyprmiiM0Lj7aFy5iQBPvIr
	 eU9N9CVnQe3C7c3F5d4BetAGWNUrFUkGWQ3W2qFe141SQgYso280tFpRuY0NHb4468aTL
	 2Jn1QJoQPXK6EBcsJ88bwrUA6jJsE5pHxBiZ9P6Rd50ZSi0RyFm9gWPDvbPIvb84je/q1
	 hggClgkNNCpHPT1pw5SW0mnBRePf57Cup+5g7cS2+0BBN86oHccgo47M6WNVwU9CyvZEG
	 b8Vm54++8ozmCah2CNokcn11yWiscByjVsNfJbakSC8dpybIwJV14v+t9aLJ4n+/BzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080266;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=VYI7OV3sDpwm8jxOfq6mKLjVXknkVyhmvrK9xrwCLiY=;
	b=kFtqxZRAhGbbd6WP/TdVAHzJTSInrKAT3tT4XJwp8yzW+F8YAdr6jfkVpTrrsigXlofl
	 QTAUUFKQIOuwtzxmI+/LRjaxhjrgeWVQpaxpQTu+37Kzu48lFEjq3nZLode8PPI+wHN5u
	 4ejzr4VDn5k5Ji3ihqxq91rW6abkFetYrsLrQGeMQI9syZ0UJRwhpSTTLPFRhyE4TK9cD
	 9YMjrzanIwFiqVRaLAl705MpXEPYa8kF1RRWgptvyhRU4meSIVk+YZBeWiW2LxbbZKvXC
	 dbGA6a1xFZsL55YgEyFq1O4q64bdOMn+nPeN4CZz5808hn1q0wFKHMcR0tUtMjfeXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=jnOOL6Fr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Zb9AkquL;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AB7606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=jnOOL6Fr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Zb9AkquL
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 37E6C14008E2
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:11:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 18:11:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080265;
	 x=1796166665; bh=VYI7OV3sDpwm8jxOfq6mKLjVXknkVyhmvrK9xrwCLiY=; b=
	jnOOL6FryC0ikHRwormNGYyVD+WikEjuyfId3kLECOjjg9UKx9q423iqOvNDbOEt
	OYo6JX4PTVPUPN5JCdMCqo6SrZll3Gvdy8kjN8/vKssNwWU3ef6kXz7fmCCh85n6
	cIr4aifHuBxW+X8aXpRSFTuedJerF0NjxOHeub/KX+J3jWy277l/majHCV+Opj34
	ecXEzDOiDWKT2rFxotPniuQ+tihRxAxBRYitWXzWH4+AtE9Mcn/K4l0PxAPUjue7
	FxpcgTFPyv2BMNLjHrkLShCFWpMZHCvxmnawYB26/v9XuGzctooeJkta/I3zrH8l
	nOta7fhJQx5BqazuajsTjg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080265; x=1796166665; bh=V
	YI7OV3sDpwm8jxOfq6mKLjVXknkVyhmvrK9xrwCLiY=; b=Zb9AkquLS/MHJVGeV
	UJfaCRCoZ4HTSzZWU6nskF/XULYaoZV9PsJMHrhCl3Gk6oooTuWpYyjSTXkI2GDq
	qy73zDMaGbWK+l/Dlyr9NYpXMV1BhDNbRTsBnBbrf0Xwcout9rJ1kodb4GjrJgHN
	CfyaaGi+gScfNk/PcuRCRaOnSNzKOJpT4wQ/ottzkMamFIOKmMmfJyz0Yu5drOVK
	TiyYNBvGM6jLO3EqyL9TBBsyJkQ6p9eRhLNR5yACnaV+OfxFj+QfcsPvZP4EpycZ
	Pk3fpeSINDBCdXv0EBvF3kFZODU8aJIjqDv0jOKK062DJ5pt56zB1ZMrBqroUr+w
	r/I3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080265; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UTH33oOC9ZUxR0LgPwPZWn+fk2fdPuSUJeejbAUnkvzhfuL
	fdWw+9o7slOk+tNPTidTLad8KQfPDMk3pfst3BqGtY6mgcKGmse6gAkGoaPri087
	+31LJlXvRKceRD113unfgW93dEaCUhdBHTTRo8JSDG0bmfHa6bDlQHBV4GJDYMMy
	/zkv1fDw7w5ktF1F2+76rRxdOAnp27i+NBD2G//tupn/f2CCzTCgXzIrpgqlmhlq
	mz4BtteaoPmLK5FGgY/QnlPK2Sf5LzgZChXalG8BIwawCRKllvp1/Jd7Fx7QRukO
	xtyWvpF34rom3j+sOJRGr0+3HUXmcUzRc4bWPmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:7HzJJtHIXBpuCO8VRyEn/0vRU65CaM/mTMzxKc/3858=:ce+fF480PjsXhBlPLS6GV4/puOt4853eU5fYhMkIJ84=;
X-ME-Sender: <xms:iQIOa7KE91eAHTsYuilNkKrtcsTJmoBhHv8DL-f3cnLHmIHIvPA9jg>
    <xme:iQIOa2BS4KCDbEcAuTNNFUQ8-ccjmAXjqbz55EmIVO3fNhwQzb1SsDmkiPGxG1t1q
    S8BxkuH3grXrA0b_mVDuD4aeMAlPyptvFUvBfhA24h6raHbVVo>
X-ME-Received: <xmr:iQIOa8DlF92rgDjhM1-02NWbaTmAXGh9ZubleUowA4MMapYrKr5rNQlD_u_LcrKwMAJTxccl4tBV3rNF6i6UWCoa4_Qr_y8>
X-ME-Proxy-Cause: dmFkZTEdd53k9kM3xbrY1x/IP/EIoHWrYWi3epV7Zyi3mKjijYDzBexAU1nkcfrGCBAR0P
    Mlxiwe+kCoahN2fHyJItcvZZ+9GBw5uMX94EkPdsXwexqtjJTyo0x8HU83Vl7Q0ElsD/Ka
    0v5uTNf7SRbXEBCBA+7cV2NUokCXpcWinSQC4WggscQxjw81okhusEP9nUNMWem2OsZiY4
    rQn0FopaYNUNPRCG1UOFeC/vhiafM7ti2aNzlegXeyCNLIyf7A7tF2jblG8E57F+DfSeuc
    L5DLLZFgAu4fCLNxBcuKcRgMNpjV05PyjsKX01zu3FuBBi5K5ek4a8aDfyWZ4v10WKR/Ta
    tG/5R+MyHHxm6mMX8DjitIs62oUhST+o//xBNG7MdDciIdJ/W82cWvmHuMa5qovh857nfx
    gthA/kbqT8WTA1VoZRMLBcFSNtP+n8UPrTYFzlf83PZ+v1kMf8/tJz/T1j8KNDj0veIuzV
    MV9q56nf7huEKBbWlVFv8clHhghE9N3+Byo96dNOz4q9QSqkBzfRMWf/KPyIR5F4GmiJIr
    f5OJRByeCVKCSD8Alzx96eSqEGD5tv6V5bFqP/cztzvbMsFmYrWE3kFddd2ndM4pR4n0Ss
    sFX5rZZMeJzQDfr/+DqDmTwk8EQxK2qufKeHPwbOajZ1LXo4Q9wqATsAvifw
X-ME-Proxy: <xmx:iQIOawB9OG5kU1DKHg8YeYbiplHZF5LrszJc0bD_Q3_YMwSTWXORzA>
    <xmx:iQIOa_r1cB-60wsCbBmW_wzRv3EZLFxn7G1ssKj3SZYK2XUHhBwFmQ>
    <xmx:iQIOaymxi3LzeRzHtIEW5tge7WeyXgQFcLqJMhM7cSOJWqdiKbMDpg>
    <xmx:iQIOa3yMqnwBftdoN7CwY07zDOZkogSLHWikvRLKWVfEcz2Xm7dJPQ>
    <xmx:iQIOa4OrX6NGb8spOsh2HqDZHSYKGtgGEqEXVyXRQjYy75jF7aRlqNcR>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:11:03 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 5/8] nfs: don't d_drop() before d_splice_alias() in atomic_create.
Date: Tue,  1 Dec 2026 10:08:37 +1100
Message-ID: <20261130231032.2078979-6-neilb@ownmail.net>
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

When atomic_create fails with -ENOENT we currently d_drop() the dentry
and then re-add it (d_splice_alias()) with a NULL inode.
This was because the dentry could be in-lookup or could be
hashed-negative and d_splice_alias() couldn't handled hashed-negative
dentries.

This drop-and-re-add will not work with proposed locking changes.

As d_splice_alias() now supports hashed dentries, we don't need the
d_drop() until it is determined that some other error has occurred.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index fe04762eb10a..779a0fde9299 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2189,7 +2189,6 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 		err = PTR_ERR(inode);
 		trace_nfs_atomic_open_exit(dir, ctx, open_flags, err);
 		put_nfs_open_context(ctx);
-		d_drop(dentry);
 		switch (err) {
 		case -ENOENT:
 			if (nfs_server_capable(dir, NFS_CAP_CASE_INSENSITIVE))
@@ -2198,7 +2197,7 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 				dir_verifier = nfs_save_change_attribute(dir);
 			nfs_set_verifier(dentry, dir_verifier);
 			d_splice_alias(NULL, dentry);
-			break;
+			goto out;
 		case -EISDIR:
 		case -ENOTDIR:
 			if (open_flags & __O_REGULAR) {
@@ -2214,6 +2213,7 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 		default:
 			break;
 		}
+		d_drop(dentry);
 		goto out;
 	}
 	file->f_mode |= FMODE_CAN_ODIRECT;
@@ -2247,7 +2247,8 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 			dput(res);
 			res = ERR_PTR(-EOPENSTALE);
 		}
-	}
+	} else
+		d_drop(dentry);
 	return finish_no_open(file, res);
 }
 EXPORT_SYMBOL_GPL(nfs_atomic_open);
-- 
2.50.0.107.gf914562f5916.dirty

