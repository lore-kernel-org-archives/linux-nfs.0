Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080257;
	b=5VqaaUKLhxS/nGn6eKsoXceH+jpFsqX7Zyf3JRP3X+/ePBvGoTVdphOu78Nb5keSgiEy
	 Td8+zSAq/3bqlDMhKKKk2d+whR6dQiOuuAxX+m3gw4owb+EPckHaxzHwl282SvbWBa7lI
	 UjJR2/YTh2ppr/lh6pTvFgnQpnTFYBHFfsLQ56hQDdEeTCzLPoX5i2cPTNQ9fjK6RZ0BB
	 j19wqa/omrXmmV+Dh1teGl33QfCZFT/AHyLRCu9v0c3c97JebrQMeobzyiMdDaO+tBgQl
	 0dOtWYYwdX00zdMKy3LKtvDEco6+zJg8RHPl06CGQGSZoGZjfAroQ+7cBmicj2yaEpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080257;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=050Yo7WeflwQSNcoEXQJFT8lt35RJk2kYCsZXvr1+Kc=;
	b=2PS12ukE5fYd+sRjHWS7OIJ0IgQFLNTcJnKCin5LVbKmwpvkpKY+VN1VkVWVwaqaw2yW
	 a5RsQ/K1gxfj8h9DohQ+YP16+ke3CjcgqgH0kK0nYzJndEY3K40wjBBMfXtDmVCL6aqms
	 0nwRtXYij7zlyh0qyw8Y0oLPmspGxPEvXEDNkHKZojUGQcTULKVevXPd7YWtSyV4PNIKN
	 KCjn6EAnJDOYYSh4IJuQSwHt3ScLOu6Q/mcZhAzmPjMXjOaLEaBr79M9uNNDeQkCq1LF/
	 eF26jkhN+qk28MiVhpe/wB1B0r3vcNsthgdWltHH0ftmeDmZufGBu8T8vq21BSso2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=FvKUpdzJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v67BmK36;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70365606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70365606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=FvKUpdzJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v67BmK36
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id A8678EC513F
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:10:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 18:10:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080256;
	 x=1796166656; bh=050Yo7WeflwQSNcoEXQJFT8lt35RJk2kYCsZXvr1+Kc=; b=
	FvKUpdzJYxHSjTuH3Vo2TobUvSqIX9nFYIrEzPerLRAI+T+ng2mDnFNd1lNKwPIY
	Ggl3D6VMXyyyGvx/um+hGwZXN7BHmJbWwPNQPUOGUTHPHlpSjLXuf8uryvzNafnk
	78zsyBBHk5PqajfkNETms9Sopc+zCG9Ah5PtgvBs197Ma70+vxExvgGPzpiyuWIj
	VBfIhMvPeWMFtaELH5rJ3MkuwPR05/W5zs/WjT24QdyVi/3rL6BV4U9mNxQqeyiI
	xuOK9gbJ6bpFXQMGoCLv8IXqvGBlPLC9XZCMIxUfuULqq6BAsdyf5uelRkWek5wl
	KkWrqUYnzbMv4PUTcuZJRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080256; x=1796166656; bh=0
	50Yo7WeflwQSNcoEXQJFT8lt35RJk2kYCsZXvr1+Kc=; b=v67BmK36FtrWydprF
	AkIFJPyGwtqusY1+DMQUwiTq62ZrEUKf+YXH7+EWPD7zdw4uSuq9SU7j3XuUlYSZ
	tB8a7GEQmO7cH83IZK65rfevVhtfXVp6m1oAyrq8vXKWQkFJQLzNCNEAjVQJx2nh
	U1zS2jeDNvY7Mfc4sCQLtjYc6IKGEPeWw8Ba8Xzh5DLxDA3KGReHGil3yNHssSrS
	D8spHakPSNs9D7q+jRgRe6gljL6XM2X7YTkvb103WQBVMBMmETv0FohKEpMVFGnu
	vIBxnR5DLLt9fL3RNdO0wkKUK9RpNpwsp02UMQEYmn90A9e/eoaMW45fiSeNf0Ew
	s414w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080256; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XR7NNrYm0voTcjw8IKG4rhWbEo9AIt7NjMB2k4Rqxpn3kKt
	nQDBXiKJRxE9DWZU0tx/LhGzrarJirHf8/3Rk0fySlr1o+zovZIftNsjGokYgGLS
	mKrmJ1m1bo0S38pDk7oFCt5WbPdueGrQljUBkZ37qdIhGubv/TgOggpWQUyHkNJK
	i4NExHTGRwZ92B6QOpWgU1/JGKcTWWmcSlmCRME3i+Z/yqqb2TtEV2cv2FXmoR8O
	XwKiSvDz/O8KcrDNNHFipDUNYmDId2T7Y3ehCXi+DLeB+fGv/4XswHa/LqMALRWB
	FhAMp6Fy7fXjAEipjWQPfQMof4RPPOzW81Iie6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:uF4Uy8KF0QPPpfs2jp+T8DNJxF7hvvBJ1yWI60/vyY4=:kGaB77M13QQCj/i1CcvR9RzPs9FzG+/KUiKMNVgYGn8=;
X-ME-Sender: <xms:gAIOaxcJcSyUL14vOZkc6YCiLGyRlUd-3LZBCvjMGF_x97F85iPiMg>
    <xme:gAIOa2FvrOj0IYjjhTlyW4aE2ErH_rFhcW1nUT5FP4LnVD86oQJTGLyC4-u5ANnnt
    gmmS8f_oHMVpAi1cQNJh47ctHbLmpa7iHJaWjUSiPyFAH6v_uM>
X-ME-Received: <xmr:gAIOay0l-2vwYRbG3uhJukMHUaRapsjashxktwFmdun0jyq-95YYc9vEfWQMxdH7U5Em3fBMr3am-7tnXvlgNuyyOdpBBc4>
X-ME-Proxy-Cause: dmFkZTGC9mB7/hYurwt00/YZqL2h+nvL69RP0FcWHmFU1tF8KJFKYyigrW/tu9J2VNb1vu
    oVop9cFMbxOBF8vU0oPnhXU0WnRFbgyokIJCk/5wus+wQwKAKnW2TvXeLNQgG5aGtbisjL
    fEE5oqhWb79UMP64csWa7FMquiCIrQtjWettazTKB1dGvYQ3y05Y8Uxh0v0cqIe2PJINoj
    KVpv5n8ESNxXT7oD9RVKSQsqd4OYF1ntWheNnuSqUylLIAo6fjMZTP3stTlJeGOa09wbiq
    p5z1GrpFDIy1SMuhkMGK6WYp4KeAmPoub8cR3zmIiFJO0FxjUsWwx07eZqfnTnbE+lnjKQ
    Mks9xYvs3b51/Jn5i3mQJorUmc70yh2lMbUtcyZ41N7mwVgyB1beS5B4W4NnzkMLMJLmoG
    aHyZox6j1kSN6D3SnR13IVc4LINZSf91T61clB8crVdDc0jjJ7eNx4IQUBM+UgkCuqgyZV
    pEDkIu29/AU7CHLgqx5M0EnotuaACYbhvR9J0No1XKQ+KdTozAeKECdwDAYVggrQeRhgjF
    S+JvO37ADJsnO8jZVqfdTx6T3jsakGUnNgpjG6IR5rgmwsyb/LdYhlb7E42W0+t2oBbmEI
    PXvuWLTaLKJsqdbv3USC53d9A8D7iERm4tq9ylm4EtVVYM1MR8zausgTK4Fw
X-ME-Proxy: <xmx:gAIOa2lscm5ph7s8g__NR4vVFy2j_7Oifto0LPYdBpAVVYukMK_0IQ>
    <xmx:gAIOa687AAjxoetBSJtSSgv2DM0wwk8QhWlGNVGQ9aBuVq4t2ZbWdQ>
    <xmx:gAIOazr9CGmKc6OtfOPhJBi2XuGNtiYWOFLMqze3CnLhAN8ry9iIiQ>
    <xmx:gAIOa7k1B-B88lpmfgegG70mmRhY2f1NwKqF66RDoz_U89yqNL7cmQ>
    <xmx:gAIOaxxP6CwoixlTv-qFeHTFyIBAV35LZuVQJZNpw4FDn1sKFP7PCK3F>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:10:54 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 3/8] nfs: use d_splice_alias() in nfs_link()
Date: Tue,  1 Dec 2026 10:08:35 +1100
Message-ID: <20261130231032.2078979-4-neilb@ownmail.net>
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

When filename_linkat() calls filename_create() which ultimately
calls ->lookup, the flags LOOKUP_CREATE|LOOKUP_EXCL are passed.
nfs_lookup() treats this as an exclusive create (which it is) and
skips the ->lookup, leaving the dentry unchanged.

Currently that means nfs_link() can get a hashed dentry (if the name was
already in the cache) or an unhashed dentry (if it wasn't). As none of
d_add(), d_instantiate(), d_splice_alias() could handle both of these,
nfs_link() calls d_drop() and then d_add().

Recent changes to d_splice_alias() mean that it *can* work with either
hashed or unhashed dentries.  Future changes to locking mean that it
will be unsafe to d_drop() a dentry while an operation (in this case
"link()") is still ongoing.

So change to use d_splice_alias(), and not to d_drop() until an error is
detected (as in that case was can't be sure what is actually on the server).

Also update the comment for nfs_is_exclusive_create() to note that
link(), mkdir(), mknod(), symlink() all appear as exclusive creates.
Those other than link() already used d_splice_alias() via
nfs_add_or_obtain().

Possibly nfs_is_exclusive_create() should return true even with NFSv2
when the request isn't an open (not LOOKUP_OPEN).

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 06708ee96b04..836be9e37341 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1572,6 +1572,9 @@ static int nfs_check_verifier(struct inode *dir, struct dentry *dentry,
 /*
  * Use intent information to check whether or not we're going to do
  * an O_EXCL create using this path component.
+ * Note that link(), mkdir(), mknod(), symlink() all appear as
+ * exclusive creation.  Regular file creation could be distinguished
+ * with LOOKUP_OPEN.
  */
 static int nfs_is_exclusive_create(struct inode *dir, unsigned int flags)
 {
@@ -2702,14 +2705,15 @@ nfs_link(struct dentry *old_dentry, struct inode *dir, struct dentry *dentry)
 		old_dentry, dentry);
 
 	trace_nfs_link_enter(inode, dir, dentry);
-	d_drop(dentry);
 	if (S_ISREG(inode->i_mode))
 		nfs_sync_inode(inode);
 	error = NFS_PROTO(dir)->link(inode, dir, &dentry->d_name);
 	if (error == 0) {
 		nfs_set_verifier(dentry, nfs_save_change_attribute(dir));
 		ihold(inode);
-		d_add(dentry, inode);
+		d_splice_alias(inode, dentry);
+	} else {
+		d_drop(dentry);
 	}
 	trace_nfs_link_exit(inode, dir, dentry, error);
 	return error;
-- 
2.50.0.107.gf914562f5916.dirty

