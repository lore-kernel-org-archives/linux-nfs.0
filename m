Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080248;
	b=KeFthPK2lljCwisuK0Mp9q6i9gbvqKoiEDtqwCXWC3vX0iuHUP78Ze0bs11jss4TVHUS
	 3x7AzQSl0zGuUYsnZd3APlsPOARi3rH2ZSqt3Wr5FoZfi3zwZyVE46631N4EcP0aJtzz2
	 ywmxXhfvlqXuc2HUDmeIkE+JDYpZ6kp1vBqKQJrBAo/poG2G/ueneR/eylABATgdQb1qF
	 pdWgXe5Q0s39Vk2mi58DBFbF6NtPSaI7I8CbRo7g5JUbPDNlO5ZRMIoFk1lYsJT0gUn9d
	 3ZriGExO+g8HcBvhiO9PGlKZSEENvq4u4l/rEAPAXKZ63YJ6CARezLQh1Oz3ApL6LsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080248;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=PIgHSuaKpWjdRkLTUBuFXg+MwMN3TYJZD9Fdezp1p4U=;
	b=vUgYyqLD5CEwJV2wUjKtvFSGz1ONWiMGyLgUBWUVykFoMzGGoTxOyK1I9KebCYnlA7tX
	 Y8vE5P7Zt9+2O/WoW/6fvW5GGbg2OnPlsYIUMkInJ4Ldn7HvJE9/DvQKZaKnygfh+nEU9
	 zMu1wfK6qwtn3BRvEnSfhwTyQuzCqFLO3fAZV65FaIgg1AtT0pfDQIyYgX+/M9RLrnDqx
	 kqeF9dgoSjXMD/BYR4PiUXZAneCAFYs7sJNA77gClqCTtFi5xl1MQpqnpgvuGp/ncFmOR
	 wG0h73qlHJrAOFpdTOZqti49xHsmhUSwjFdkYzyJKD5/TH6M9xs0FEhQp9cMD3pf+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=CHoBGpfL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Lip7Mfld;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F49606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 23:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F49606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=CHoBGpfL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Lip7Mfld
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 09583EC5045
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:10:47 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 30 Nov 2026 18:10:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796080247;
	 x=1796166647; bh=PIgHSuaKpWjdRkLTUBuFXg+MwMN3TYJZD9Fdezp1p4U=; b=
	CHoBGpfLtugucWRHhrsAykS+vztjOQ9l6B8JRM7K4KvyNHpjryAEADtR4A4SEl6l
	ipCKN45wbuD4KJ+qqU8xEfUMXl6Yj81XJtXmip0qr/cAkHMYa+JlY9ndE0ZePgHs
	28BPYwF5fzom1pKsxGZAVSxXQMffFy+bQcThmkbgFARmoCjLKkiqxUTyiKhNaizx
	9cZmy619yfM1JUrcWNeF+9DP9iOvYyY9yBdt6LpLazuqc6izd8aFpZ8FFW/qi3HH
	SmfTGDGbz+WnR9xy+neYhv8f4Q7RGLigyE2Q6lkQxZvuPObIu/aUq3K4mfLmdMiN
	a+mXXNWtLlCUaR4PpbWVyw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796080247; x=1796166647; bh=P
	IgHSuaKpWjdRkLTUBuFXg+MwMN3TYJZD9Fdezp1p4U=; b=Lip7Mfldr+Z7lhIh1
	qYQNs5WtuG9pTuI6K/CUztr1Slr8UctRxd31O7Nv5kJpjA3TTGpgwiluCXP3F0mI
	iX5UXOHcNFlcxlHBYB94HCXcE3ebpSwhlBngrdZwkYesnHZZwbct/5E6Wba7i026
	G1KgTS8xMDkUmoaXNSeVKpGd6nLGzQ2ES3giV+fbwIHRKDVNbknrZ7lEdhxJ13+j
	AofFHM/uyZm42ot2BqdGx42he2AlJn18vI9x9yZUUeBXQ18wVn/A7/hHtTw4N0wB
	mVEm5KfirtuzqoXq9ZYjEwV3AwAYBLHuP0hJOjZwi031183gqeb4Hi/pufyob2aX
	OpPAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080247; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:L240fgGfdXPWhU7frOHr8jj1Fi4kN61ZNIzfpXYumzov0/E
	cQnQtLbM8Wt2lHmcTIdnkSVu4gTe6ttHbX0TdATLMTwuEAUvY/sTh94v6rnl10Bb
	Cc9oMBAsTQ3vUmtBu3mtubUyge08W2p+LRvv5gtZZrzFlWF0lSjDV2Wj1kkGuVZy
	iEbFZ/REwzkkiRLRSvF+1lXZjVWHbn0/7pbu353ReiE8tdsOO5+JrDY/tjIhGZif
	IiKTh6fOitlnYjFUcXMMRQmmdRZ0OjHWsU1dOKuJeXi1rEtbJ6FYzSygP4Qi2yZv
	GkHJ60qgtQ+i/tky3G3TiBDIpqzbJ/YL3zrb2cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:6x5sP88RXRRkLsnZmDElXgbP/PJsdemqP5uCVBv36pg=:AwWZWPEoZ06A7aOqbLCYFZDq7GPZB0JLHpC8qeii0Gw=;
X-ME-Sender: <xms:dgIOawNqhPJqXxjYzUefO0JH98iFSgy5T-_48Tl2pT9VVjPONwir0A>
    <xme:dgIOa927kKkuPxj6Z8luvq8VwqloKbKMeau6ULb1raZGydo1qWgfSaW8VyFouO3jY
    LnQ6vTEMjPqULLOJOLp92Jo2ym7zYLhbKpSdnzBHEcKPnj8Aw>
X-ME-Received: <xmr:dgIOa_kdN7Q-sGtsY6lFsRjxbwQiZuSF8BoVa2p-k357sdVvIWn7onzeRkAZJ6cOaE2sNYx2FU3-XH22_S8mSeNTUAiH4K8>
X-ME-Proxy-Cause: dmFkZTEdd53k9kM3xbrY1x/IP/EIoHWrYWi3epV7Zyi3mKjijYDzBexAU1nkcfrGCBAR0P
    Mlxiwe+kCoahN2fHyJItcvZZ+9GBw5uMX94EkPdsXwexqtjJTyo0x8HU83Vl7Q0ElsD/Ka
    0v5uTNf7SRbXEBCBA+7cV2NUokCXpcWinSQC4WggscQxjw81okhusEP9nUNMWem2OsZiY4
    rQn0FopaYNUNPRCG1UOFeC/vhiafM7ti2aNzlegXeyCNLIyf7A7tF2jblG8E57F+DfSeuc
    L5DLLZFgAu4fCLNxBcuKcRgMNpjV05PyjsKX01zu3FuBBi5K5ek4a8aDfyWZ4v10WKR/OM
    wr2HHJvWPcg1zUK0zV+nx5VISTa1DafAsv7t533gxLd9PsQ4Nhy8PPMZ5tNNtHppJi9BDA
    BRhZq/Lo1khu8ifyhXPg6N7YOVH7pbAFP8oxeI3l2q5j9YooxSnL3N6o+QVyvTPTjeUsrZ
    Q8W3xuUkAtn5vfsyGl0NnUzthlXdaKLqResU8WEaM3xi1le/A3lhCmQ0OQ2gcvTWMRJyaq
    Os8C8gAfFORQvo2syvNgcXRhtfa0laD6B7d+ZvmQ7387rF7mIHM5P5UFa2cgbXFvPBhH8i
    8L8gtPdqg2nFpWabcCdbYAcdYG9OKUT4BnHuTRpWPezhPqnI2f+2gcC2wtBA
X-ME-Proxy: <xmx:dgIOa0WjklWJDu0fe_QQ9dg0aOUpe3P2XJrNidahmaY4540ofkbDKA>
    <xmx:dgIOa1s_0bymBuWRzlHc4cwlw_RDIeddRSLSTS5UwjgrwSipYEFgTQ>
    <xmx:dgIOa3YV5LnWNOwXuc2UQYKV6l98sYLqEoHKyyvV3ea5x_c4rSPYMQ>
    <xmx:dgIOa0VvZoR94hUplHYL2WqWOFB7G64kGO0zl3KBcsxrat5WxQK0UA>
    <xmx:dwIOazjNU2ClWnw-SajNjyADys9uaMFgw5Sn7kcPz-B16fta1M-9iP1->
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:10:44 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Jonathan Flynn <jonathan.flynn@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 1/8] nfs: fix open-blocking with d_fsdata
Date: Tue,  1 Dec 2026 10:08:33 +1100
Message-ID: <20261130231032.2078979-2-neilb@ownmail.net>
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

The logic described in block_revalidate() that ->d_lock must be taken in
lookup_open() missed the fact that sometimes lookup_open() isn't called.

If open_last_lookups() is called while still in RCU-walk and
lookup_fast() finds a dentry, it does not take ->d_lock or increment
d_count() before calling d_revalidate() - only afterwards.

So on that path d_count() can be incremented and the file opened *after*
nfs_unlink() has checked d_count() and set NFS_FSDATA_BLOCKED.  So an
application could have the file open when it is unlinked on the server.

To fix this we need block_revalidate() to ensure the RCU-walk path
is blocked as well. This is easily done with
  write_seqcount_invalidate(&dentry->d_seq);
*after* setting ->d_fsdata.

legitimize_path() will increment d_count() and then check d_seq.  The
write_seqcount_invalidate() call will cause that check to fail if
nfs_unlink() has already seen d_count() being only 1.  So the RCU-walk
will fail with -ECHILD and it will be retried as a ref-walk.  This
requires that in RCU-walk, ->d_fsdata is loaded *after*
read_seqcount_begin() loaded ->d_seq, which is assured e.g
the read_seqcount_retry() calls on ->d_seq in lookup_fast.

Further, the test on NFS_FSDATA_BLOCKED in the LOOKUP_RCU case of
__nfs_lookup_validate() should use smp_load_acquire() just like the
non-LOOKUP_RCU case.  This ensures that if d_fsdata is seen to be NULL,
then any writes before unblock_revalidate() will be visible in the
remainder of the nfs_lookup_revalidate() handling.

Co-developed-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
Signed-off-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
Fixes: 3c59366c207e ("NFS: don't unhash dentry during unlink/rename")
Fixes: 99bc9f2eb3f7 ("NFS: add barriers when testing for NFS_FSDATA_BLOCKED")
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/nfs/dir.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..6938850d7a94 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1834,7 +1834,8 @@ static int
 __nfs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
 {
 	if (flags & LOOKUP_RCU) {
-		if (dentry->d_fsdata == NFS_FSDATA_BLOCKED)
+		/* acquire barrier matches release in unblock_revalidate(). */
+		if (smp_load_acquire(&dentry->d_fsdata) == NFS_FSDATA_BLOCKED)
 			return -ECHILD;
 	} else {
 		/* Wait for unlink to complete - see unblock_revalidate() */
@@ -1858,15 +1859,29 @@ static void block_revalidate(struct dentry *dentry)
 	/* old devname - just in case */
 	kfree(dentry->d_fsdata);
 
+	dentry->d_fsdata = NFS_FSDATA_BLOCKED;
+
 	/* Any new reference that could lead to an open
-	 * will take ->d_lock in lookup_open() -> d_lookup().
-	 * Holding this lock ensures we cannot race with
-	 * __nfs_lookup_revalidate() and removes and need
-	 * for further barriers.
+	 * will either:
+	 *  - take ->d_lock in lookup_open() -> d_lookup() or
+	 *  - will check d_seq in legitimize_path() or similar
+	 *    after taking the reference.
+	 *
+	 * Holding this lock and invalidating ->d_seq *after* recording
+	 * NFS_FSDATA_BLOCKED ensures we cannot race with
+	 * __nfs_lookup_revalidate().
+	 * If __nfs_lookup_revalidate() doesn't see NFS_FSDATA_BLOCKED then:
+	 * In the ref-walk case - d_lookup() will have incremented
+	 * d_count() before we check it.
+	 * In the RCU-walk case - ->d_seq must have been sampled before
+	 * we call write_seqcount_invalidate() below (because it was sampled
+	 * before we set NFS_FSDATA_BLOCKED) so d_count() will have been
+	 * incremented or the d_seq check will fail in legitimize_path()
+	 * (or both).
 	 */
 	lockdep_assert_held(&dentry->d_lock);
+	write_seqcount_invalidate(&dentry->d_seq);
 
-	dentry->d_fsdata = NFS_FSDATA_BLOCKED;
 }
 
 static void unblock_revalidate(struct dentry *dentry)

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.50.0.107.gf914562f5916.dirty

