Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119766;
	b=JzOj75cZBHk3OUZBkRWo6EBfD6xh90mihTt9dfWJZZEmDKq+TbnyWIW4V1N1z8pmiZWF
	 OHmp8Zsjydk/Am2ZtoXB6dmnkOlx+XGx6e1f3Bi5e0i7L/yjHhQykDuhJz70tvlNBjb+g
	 uuYydiIUkOEV6f4Lzi9yert52QiaoefGDYJpf3PaIeo58UjjPTubxpdv7oDbXGacLK84v
	 N6kt0NJ43jUR2GMnv0my2FaH6fXV0e9dkEXfkPIeIv4uhCovJAjweU9NY07QIVRif4ym3
	 DOKoihgYxnidwuX5Q/r9tEWOFPAIvO+toTZtJWkAzYHyPCxwEyvlYN+VWpkHAY0hiiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q6r7g4c1hx4rXlANjTYjWMUbly0IT1lRhK/g5oXd7vQ=;
	b=p0HjU3M1sXoznZd38zsk2zhTWHku24USk7Whr4ZhuAERY6yK6hbIHiS3UgAOxRavwxM5
	 2hlRowzGTz5o6r+p5jqjQOl9m/hniq9j5JsXTWBP4FFfUgHSEjc5qk6nJ+O/2fPKTlRvl
	 DwLFWxigF53M9aRyxI4HLaZDYFzEDmmRs/Cfbk/l+ERBN+3sNPhPDeyhWms3O/JaRMx1Q
	 JDYM7pptYIzGETxdCvknZfxXjwpjzQ1T7ldHCcQSL7RcrZHucvE72HKTe63KPiY4f4H7/
	 IXDN00OwZSRIXOPROCjAkYh1vgdnb6CNfbtRh6nuuhbr+kcoo+rfqoiNrjf/eas3lQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTO+dBnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B295606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 13:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTO+dBnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3951F000DA;
	Thu, 24 Dec 2026 13:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119766;
	bh=Q6r7g4c1hx4rXlANjTYjWMUbly0IT1lRhK/g5oXd7vQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTO+dBnBehwtVaoqgDwOdn/OqiVpcJm5OuTELDkzqb5yc93RVpVJsXXyynGXSdQed
	 gGE2iV2bxT+0cojf5wupnjHo6RJafSe7vWFhow3gdYoGjVNwwhDJupjrL05ZQzijCN
	 hz4qNw9f62fnpGj3QMwJswOdBQznCTIgc9ThXPdPu5qA7vecJnJcv7bp75Ilmzh979
	 MqSv6xkauJ8niqs+/RdXhM9oBhX3eXN9u8cncGLYQ7oUt5pBopuaL3HRYd4eWSu45/
	 Nqh1YhB2ZSf8/ZNR7nXBJXYbMty+ZJtyeNKHAQyR4LbDPC8I1dNThx2zBUQ97XLtN8
	 ULkLw4Qhypm+g==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 1/2] NFSv4: return the eviction-time delegation asynchronously
Date: Thu, 24 Dec 2026 21:42:37 +0800
Message-ID: <20261224134238.1266498-2-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261224134238.1266498-1-zlang@kernel.org>
References: <20261224134238.1266498-1-zlang@kernel.org>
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

nfs4_evict_inode() waits synchronously for the DELEGRETURN RPC while
the inode is still I_FREEING.  An OPEN whose slot is held until
_nfs4_opendata_to_nfs4_state() finishes (2e80dbe7ac51) can be
blocked in nfs_fhget() -> __wait_on_freeing_inode() on that same
inode, holding the last session slot; the eviction's DELEGRETURN
then cannot get a slot and the whole mount freezes permanently when
the server has shrunk the session to a single slot, as seen with
fstests generic/795.

Return the delegation asynchronously instead: the RPC is
self-contained (fh/stateid/cred copies), data->inode is NULL when
the evicting inode can no longer be pinned, and the done/release
handlers already cope with that, with a guard in
nfs4_delegreturn_prepare() against a NULL data->inode.  Pin the
superblock (nfs_sb_active) across the asynchronous RPC so the
nfs_server survives a racing unmount, and fall back to the
synchronous return when the superblock is already being torn down,
where no concurrent OPEN can be blocked on this freeing inode.  On
-NFS4ERR_OLD_STATEID with no inode, give up instead of bumping the
seqid: the server has already advanced the stateid to the new
OPEN's delegation, and retrying would revoke it.

Fixes: 2e80dbe7ac51 ("NFSv4.1: Close callback races for OPEN, LAYOUTGET and LAYOUTRETURN")
Cc: stable@vger.kernel.org
Signed-off-by: Zorro Lang <zlang@kernel.org>
---

This patch targets the NFS client tree (fs/nfs/) and is independent of
the nfsd mitigation (2/2).

Tested with the generic/795 workload: 0 freezes in 20+ minutes against
an unpatched nfsd whose shrinker still cuts the session to a single
slot; 30,571 DELEGRETURNs with zero OLD_STATEID/BAD_STATEID;
umount/remount cycles clean.  Two localhost NFSv4.2 fstests auto-group
runs on the patched kernel showed no regressions compared to the
unpatched baseline (see the cover letter for the full comparison).

Thanks,
Zorro

 fs/nfs/delegation.c |  9 ++++++++-
 fs/nfs/nfs4proc.c   | 26 +++++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f716..aeb8e9b24198 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -802,7 +802,14 @@ void nfs_inode_evict_delegation(struct inode *inode)
 		return;
 
 	set_bit(NFS_DELEGATION_RETURNING, &delegation->flags);
-	nfs_do_return_delegation(inode, delegation, 1);
+	/*
+	 * Return asynchronously: waiting synchronously for a session slot
+	 * under I_FREEING can deadlock against an OPEN holding the last
+	 * slot while blocked in __wait_on_freeing_inode().
+	 * _nfs4_proc_delegreturn() pins the superblock (or falls back to
+	 * the synchronous return during umount).
+	 */
+	nfs_do_return_delegation(inode, delegation, 0);
 	nfs_mark_delegation_revoked(server, delegation);
 	nfs_put_delegation(delegation);
 }
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index d9fd7abf2925..3264dd44ff35 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -6734,6 +6734,9 @@ struct nfs4_delegreturndata {
 	struct nfs_fattr fattr;
 	int rpc_status;
 	struct inode *inode;
+	struct super_block *sb;	/* pinned via nfs_sb_active() for the
+				 * async eviction path
+				 */
 };
 
 static void nfs4_delegreturn_done(struct rpc_task *task, void *calldata)
@@ -6797,6 +6800,18 @@ static void nfs4_delegreturn_done(struct rpc_task *task, void *calldata)
 		task->tk_status = 0;
 		break;
 	case -NFS4ERR_OLD_STATEID:
+		if (!data->inode) {
+			/*
+			 * Eviction-time asynchronous return: the server has
+			 * already advanced this stateid to a newer seqid,
+			 * owned by the new OPEN/inode.  Retrying with an
+			 * incremented seqid would revoke the new inode's
+			 * valid delegation, so give up on this stale
+			 * return.
+			 */
+			task->tk_status = 0;
+			break;
+		}
 		if (!nfs4_refresh_delegation_stateid(&data->stateid, data->inode))
 			nfs4_stateid_seqid_inc(&data->stateid);
 		if (data->args.bitmask) {
@@ -6840,6 +6855,8 @@ static void nfs4_delegreturn_release(void *calldata)
 					 inode_peek_iversion_raw(inode));
 		nfs_refresh_inode(inode, &data->fattr);
 		nfs_iput_and_deactive(inode);
+	} else if (data->sb) {
+		nfs_sb_deactive(data->sb);
 	}
 	kfree(calldata);
 }
@@ -6851,7 +6868,8 @@ static void nfs4_delegreturn_prepare(struct rpc_task *task, void *data)
 
 	d_data = data;
 
-	if (!d_data->lr.roc && nfs4_wait_on_layoutreturn(d_data->inode, task)) {
+	if (!d_data->lr.roc && d_data->inode &&
+	    nfs4_wait_on_layoutreturn(d_data->inode, task)) {
 		nfs4_sequence_done(task, &d_data->res.seq_res);
 		return;
 	}
@@ -6920,6 +6938,12 @@ static int _nfs4_proc_delegreturn(struct inode *inode, const struct cred *cred,
 	data->timestamp = jiffies;
 	data->rpc_status = 0;
 	data->inode = nfs_igrab_and_active(inode);
+	if (!data->inode && !issync) {
+		if (nfs_sb_active(inode->i_sb))
+			data->sb = inode->i_sb;
+		else
+			issync = 1;
+	}
 	if (data->inode || issync) {
 		data->lr.roc = pnfs_roc(inode, &data->lr.arg, &data->lr.res,
 					cred, issync);
-- 
2.52.1

