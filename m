Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134741;
	b=XrHX//4VJUWK59KAraJNZJIU/7v9YxNalZ6r4SGF+F0Z3oRLRNy8rJeZzdUgupXZfZL/
	 ZPXYqjlPPM6gbUYbp/+gLss1TanuH8aoFEvpeZgRU+NGNDuqx1SQOvtuwxWiTXFw6AMm2
	 HYQTzhHpwtuMCG9e+V2lw/f8Lcs4SVajGQjKEFvaonuHCmQVuQqkWr4rHo1u2MppZYiEH
	 n5x0PGiFDkw5+qP4vN9IuMQhE4c/ZgH9pJI5PVQDPtrrhdxf8fpsvDP+oRjzqPwBtFSuJ
	 FPwedNJxCePLNR10aAUqWWhisPOgrLuNIC42F6Yxa27Bkr9hMtgfPx7EeF98ghfDdpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134741;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ao5MStPg+wrujzXFFSsOKq7rcYedDs7Qc1clc0oChlc=;
	b=Yf1xnO+0xyjIns5uPU7p+aLdCgQ/qBfAfhYkrxFHB2tVz6pXXvcfLfST7iaJzDTTFpNx
	 W6opKC02vVkGYu2PI+TuRtYfjAS1gljfOGMsiEWvwlzY3z2z/F855qtGTAOqcsQk3adQr
	 qMF82yM8JhS3ysow0ESxDdgzy+8tQ3yufu15z7VcHruejekzmvpQxwdEdgV668hFEkQFL
	 IZu5csvbDFVyXBwV+3XZJuLZ8l2F5EVuA0BI4mmf3hou3Y/wF1Zrm5EaoeY5WbaUk2aYP
	 qGlCt3eieLfMlg87I/BLMLillvxUSnsazl80+xZaaUr4x1yvgJ+U3tzVwCOiJscVz5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0tlgXGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E974606A322
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0tlgXGP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796134740;
	b=ARnJQK4AU6fmKbVevMehQqfEuWFlc1dVohr0VralFoiJ1JJBesFr5Ck13K5HQZtAU1jd
	 QcFGSpqreq77C0ZZsdU2TtIkZEfpmgHmmE3kJwKm5lMgoa5klh+kKHfIQkZLXrXQAHVSj
	 S9ZBT11TJE5sGYDgOvQ5L34P00F+OOtS4yj+kkKnSxrnrLJYDG7v9lWWKSsmvOEpHIkvS
	 s4pss6K79wn/ta1N6sdE7/n0xq1d9fVaHZNBsgNdaBPJUybYV/m7kfB7GkmdLg7M2fL9W
	 8EwIS7g1PpGQDf/D1pDwVMKxEzhS6t1tKHDCkOkSly0dL+3I1fV4BexiRrV6RnG+O0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ao5MStPg+wrujzXFFSsOKq7rcYedDs7Qc1clc0oChlc=;
	b=xYDpSmqGwGaDdcND9fUFAlSm2fTNsHT14j37atuqKBsyaYH6sYgEXDREjalSgN1MubG0
	 xOmXHOmoFSlgddI8RvW+hnob5oYoatx5uZ6j50jGCCH1f3Ksm52+9kEUnCr02686ZNGaK
	 6vmdjWcqCfSJyzBkjwHWcFvrce/yWoE64K7lfQMEmhGZHla4gGb3npOnqs+oHZVGmUq2P
	 4hETOCZzJrh/3ZTeBaWMaMuYbMHZ5oPPETh2CVAIXjwbl9XpFlco54Nt1QEy21es0sdVd
	 UGKgs+3DnP8iXPeDxet2nlEpovLv3FnIW32dX/glKt7h8YCU++ndcIb0y3CKFJq6s2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 740D91F0089A;
	Tue,  1 Dec 2026 14:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134740;
	bh=ao5MStPg+wrujzXFFSsOKq7rcYedDs7Qc1clc0oChlc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O0tlgXGP1G5X/gEB8bfg2mjBJx+jEF8JzxvUxxuZLxUpaGF/DEa5yoctQUZ5Xq7Kk
	 VnMG66GPUFPlej0KepupOmqpCoxonLzKN4g0MAyApqm7R4UlwlWxSKgqDbrwLaCt+N
	 alfTikymKKgyTPmR3N4BwIF8CcoaCqc6RHCKTIaBIrm734nA0Tpt3EuBl6mGlTDhlO
	 ZfCXdGsY9BHNpo9yUjopKGCYApmFc8kKDAxOdDc8YNFj3zbLk4eoQ3XoMpAEScA5Ql
	 NclT7S+DSZqTv8zC61E3kPg4/mZi052HDN9F0YTDSjs27RiGQS4zlaRqUD3X4vXAY/
	 PGd8evNejHfog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB13F4EE2D;
	Tue,  1 Dec 2026 14:18:48 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Tue, 01 Dec 2026 15:18:38 +0100
Subject: [PATCH 4/4] pnfs/blocklayout: reclaim uncommitted extents after a
 server restart
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-4-d2b7dff70c94@noctarius.com>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
In-Reply-To: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12228; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=RDgRskEO/64LFh/AGAsO6zW/a+s8/yD6I+LK8Fu9gE8=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrDtdG5NGwSshgK+/0QhJZ8qrR7DQqCJoM9Udni
 Y4dhkV1hcuJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaw7XRhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzm/hBAAh3vCHgQyNKyzgMm/WAwCUmFmCeG3YP7
 uXmRj9WgO0nYMELjmpOQgBkACA0ERVxMtoA4Ogk6K266QRmWaAHH/pIT58umI4wdP9aa79lcelv
 1tcDMwC5IiaThrcLvlf1cmCWGrPymYQA5f1Mo8pZU21R5mCFi+sPqTFrGlo2bkY16TYtXW81wB4
 ClPCRmZxILUyBqpobDdnBwC4k30e0SA0kmU0/wzwFCzKrPuK0036rw85jq91jYaZGdbpZ9MRyKt
 b4OvBD3OmLkvuCxOB2tCNEgwMXG1t7ciQWLV09GRWELaPB2vZBpq/uLCuL6L9txPACkcOET9Yjw
 lK9U9fzKSI9l2MRW/DPWN8naWnmh7gQzNV5qdJqHf35B4+F+UvEA2bx9rwIQv9V2qxPXSmlYhsD
 +AHbMpl2FAAzRW5Kp5MJAIeoFbWtFpQRLgr2uqCPBLvVZCNDyz+kpwHVw0mWSOmtliTuWS3O75m
 xAwcd/ZsG0tQ0gdXSiJ7Qw2jUoUz6xTt+1X9MVUQcZKhvLcyXp0UgyK3HeX4XdA4wks+m/dKr1w
 jRkSgihsJ/SALjJwen6KkJ9/OblwOD5K0h+HO243mqNyya80miUQubl2tqtOyFbEqT5MuCvRBRi
 HmkoKs7jAEPvxnESvZho0nn0V4OkiomId4AdENHvF0mIaqs8cwhA=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com
Content-Transfer-Encoding: 7bit

From: Christoph Engelbert <me@noctarius.com>

Implement prepare_layoutcommit_reclaim for the block and SCSI layouts.
It encodes the extents written and not yet committed, as an ordinary
commit does, and also those still tagged EXTENT_COMMITTING: a commit
sent before the restart has not been acknowledged by the restarted
server either, and may be waiting for the recovery the reclaim runs in.
A successful reclaim marks both kinds committed, so that commit finds
nothing left to mark when it completes.

A failed reclaim puts its extents back without recording a writeback
error. The state manager sends the reclaim again after an error that
leaves the server unasked, and records the error itself when the server
refuses it. Reporting every failure, as ext_tree_mark_committed() does
for an ordinary commit, would fail fsync() and close() for data that
the next pass of recovery commits.

The new size is the end of every write the server has not
acknowledged. bl_lwb cannot give it, since a commit takes it when it is
sent, so keep the end of those writes in bl_lwb_pending as well, and
forget it once a commit succeeds with nothing left uncommitted.

Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
 fs/nfs/blocklayout/blocklayout.c |   8 +++
 fs/nfs/blocklayout/blocklayout.h |   8 +++
 fs/nfs/blocklayout/extent_tree.c | 118 ++++++++++++++++++++++++++++++---------
 3 files changed, 108 insertions(+), 26 deletions(-)

diff --git a/fs/nfs/blocklayout/blocklayout.c b/fs/nfs/blocklayout/blocklayout.c
index 86039e04d4fc..f90e2ac950d9 100644
--- a/fs/nfs/blocklayout/blocklayout.c
+++ b/fs/nfs/blocklayout/blocklayout.c
@@ -779,6 +779,12 @@ bl_prepare_layoutcommit(struct nfs4_layoutcommit_args *arg)
 	return ext_tree_prepare_commit(arg);
 }
 
+static int
+bl_prepare_layoutcommit_reclaim(struct nfs4_layoutcommit_args *arg)
+{
+	return ext_tree_prepare_commit_reclaim(arg);
+}
+
 static void
 bl_cleanup_layoutcommit(struct nfs4_layoutcommit_data *lcdata)
 {
@@ -978,6 +984,7 @@ static struct pnfs_layoutdriver_type blocklayout_type = {
 	.free_lseg			= bl_free_lseg,
 	.return_range			= bl_return_range,
 	.prepare_layoutcommit		= bl_prepare_layoutcommit,
+	.prepare_layoutcommit_reclaim	= bl_prepare_layoutcommit_reclaim,
 	.cleanup_layoutcommit		= bl_cleanup_layoutcommit,
 	.set_layoutdriver		= bl_set_layoutdriver,
 	.alloc_deviceid_node		= bl_alloc_deviceid_node,
@@ -1044,6 +1051,7 @@ static struct pnfs_layoutdriver_type scsilayout_type = {
 	.free_lseg			= bl_free_lseg,
 	.return_range			= bl_return_range,
 	.prepare_layoutcommit		= bl_prepare_layoutcommit,
+	.prepare_layoutcommit_reclaim	= bl_prepare_layoutcommit_reclaim,
 	.cleanup_layoutcommit		= bl_cleanup_layoutcommit,
 	.set_layoutdriver		= bl_set_layoutdriver,
 	.alloc_deviceid_node		= bl_alloc_deviceid_node,
diff --git a/fs/nfs/blocklayout/blocklayout.h b/fs/nfs/blocklayout/blocklayout.h
index 8a0b4e0d7cd3..fd82b4f700aa 100644
--- a/fs/nfs/blocklayout/blocklayout.h
+++ b/fs/nfs/blocklayout/blocklayout.h
@@ -147,6 +147,13 @@ struct pnfs_block_layout {
 	spinlock_t		bl_ext_lock;   /* Protects list manipulation */
 	bool			bl_scsi_layout;
 	u64			bl_lwb;
+	/*
+	 * The end of the writes the server has not acknowledged yet: bl_lwb
+	 * is handed to a LAYOUTCOMMIT when it is sent, this only once one
+	 * succeeds with nothing left uncommitted. A reclaim after a server
+	 * restart sends it as the new size.
+	 */
+	u64			bl_lwb_pending;
 };
 
 static inline struct pnfs_block_layout *
@@ -188,6 +195,7 @@ int ext_tree_mark_written(struct pnfs_block_layout *bl, sector_t start,
 bool ext_tree_lookup(struct pnfs_block_layout *bl, sector_t isect,
 		struct pnfs_block_extent *ret, bool rw);
 int ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg);
+int ext_tree_prepare_commit_reclaim(struct nfs4_layoutcommit_args *arg);
 void ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status);
 
 /* rpc_pipefs.c */
diff --git a/fs/nfs/blocklayout/extent_tree.c b/fs/nfs/blocklayout/extent_tree.c
index aa657be6cf98..88f3b1df1154 100644
--- a/fs/nfs/blocklayout/extent_tree.c
+++ b/fs/nfs/blocklayout/extent_tree.c
@@ -500,6 +500,8 @@ ext_tree_mark_written(struct pnfs_block_layout *bl, sector_t start,
 out:
 	if (bl->bl_lwb < lwb)
 		bl->bl_lwb = lwb;
+	if (bl->bl_lwb_pending < lwb)
+		bl->bl_lwb_pending = lwb;
 	spin_unlock(&bl->bl_ext_lock);
 
 	__ext_put_deviceids(&tmp);
@@ -529,6 +531,29 @@ static void ext_tree_free_commitdata(struct nfs4_layoutcommit_args *arg,
 	}
 }
 
+/*
+ * Whether a commit carries the extent: one written and not yet committed,
+ * and for a reclaim after a server restart also one whose commit was in
+ * flight, which the restarted server has not acknowledged either.
+ */
+static bool ext_tree_uncommitted(struct pnfs_block_extent *be, bool reclaim)
+{
+	if (be->be_state != PNFS_BLOCK_INVALID_DATA)
+		return false;
+	return be->be_tag == EXTENT_WRITTEN ||
+	       (reclaim && be->be_tag == EXTENT_COMMITTING);
+}
+
+/* The last byte a commit reports as written. Caller holds bl_ext_lock. */
+static u64 ext_tree_lastbyte(struct pnfs_block_layout *bl, bool reclaim)
+{
+	u64 lwb = reclaim ? bl->bl_lwb_pending : bl->bl_lwb;
+
+	if (!reclaim)
+		bl->bl_lwb = 0;
+	return lwb ? lwb - 1 : U64_MAX;
+}
+
 static __be32 *encode_block_extent(struct pnfs_block_extent *be, __be32 *p)
 {
 	p = xdr_encode_opaque_fixed(p, be->be_device->deviceid.data,
@@ -553,6 +578,7 @@ static __be32 *encode_scsi_range(struct pnfs_block_extent *be, __be32 *p)
  * @buffer_size: size of the output buffer
  * @count: output pointer to the number of encoded extents
  * @lastbyte: output pointer to the last written byte
+ * @reclaim: encode for a reclaim after a server restart
  *
  * Return values:
  *   %0: Success, all required extents encoded, outputs are valid
@@ -560,14 +586,14 @@ static __be32 *encode_scsi_range(struct pnfs_block_extent *be, __be32 *p)
  */
 static int
 ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
-		size_t buffer_size, size_t *count, __u64 *lastbyte)
+		size_t buffer_size, size_t *count, __u64 *lastbyte,
+		bool reclaim)
 {
 	struct pnfs_block_extent *be;
 
 	spin_lock(&bl->bl_ext_lock);
 	for (be = ext_tree_first(&bl->bl_ext_rw); be; be = ext_tree_next(be)) {
-		if (be->be_state != PNFS_BLOCK_INVALID_DATA ||
-		    be->be_tag != EXTENT_WRITTEN)
+		if (!ext_tree_uncommitted(be, reclaim))
 			continue;
 
 		(*count)++;
@@ -577,8 +603,7 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 		}
 	}
 	for (be = ext_tree_first(&bl->bl_ext_rw); be; be = ext_tree_next(be)) {
-		if (be->be_state != PNFS_BLOCK_INVALID_DATA ||
-		    be->be_tag != EXTENT_WRITTEN)
+		if (!ext_tree_uncommitted(be, reclaim))
 			continue;
 
 		if (bl->bl_scsi_layout)
@@ -587,8 +612,7 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 			p = encode_block_extent(be, p);
 		be->be_tag = EXTENT_COMMITTING;
 	}
-	*lastbyte = (bl->bl_lwb != 0) ? bl->bl_lwb - 1 : U64_MAX;
-	bl->bl_lwb = 0;
+	*lastbyte = ext_tree_lastbyte(bl, reclaim);
 	spin_unlock(&bl->bl_ext_lock);
 
 	return 0;
@@ -601,6 +625,7 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
  * @buffer_size: size of the output buffer
  * @count: output pointer to the number of encoded extents
  * @lastbyte: output pointer to the last written byte
+ * @reclaim: encode for a reclaim after a server restart
  *
  * Return values:
  *   %0: Success, all required extents encoded, outputs are valid
@@ -608,15 +633,15 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
  */
 static int
 ext_tree_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
-		size_t buffer_size, size_t *count, __u64 *lastbyte)
+		size_t buffer_size, size_t *count, __u64 *lastbyte,
+		bool reclaim)
 {
 	struct pnfs_block_extent *be, *be_prev;
 	int ret = 0;
 
 	spin_lock(&bl->bl_ext_lock);
 	for (be = ext_tree_first(&bl->bl_ext_rw); be; be = ext_tree_next(be)) {
-		if (be->be_state != PNFS_BLOCK_INVALID_DATA ||
-		    be->be_tag != EXTENT_WRITTEN)
+		if (!ext_tree_uncommitted(be, reclaim))
 			continue;
 
 		(*count)++;
@@ -634,8 +659,7 @@ ext_tree_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 		be_prev = be;
 	}
 	if (!ret) {
-		*lastbyte = (bl->bl_lwb != 0) ? bl->bl_lwb - 1 : U64_MAX;
-		bl->bl_lwb = 0;
+		*lastbyte = ext_tree_lastbyte(bl, reclaim);
 	} else {
 		*lastbyte = be_prev->be_f_offset + be_prev->be_length;
 		*lastbyte <<= SECTOR_SHIFT;
@@ -646,17 +670,8 @@ ext_tree_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 	return ret;
 }
 
-/**
- * ext_tree_prepare_commit - encode extents that need to be committed
- * @arg: layout commit data
- *
- * Return values:
- *   %0: Success, all required extents are encoded
- *   %-ENOSPC: Some extents are encoded, but not all, due to RPC size limit
- *   %-ENOMEM: Out of memory, extents not encoded
- */
-int
-ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
+static int
+__ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg, bool reclaim)
 {
 	struct pnfs_block_layout *bl = BLK_LO2EXT(NFS_I(arg->inode)->layout);
 	size_t count = 0, buffer_size = PAGE_SIZE;
@@ -670,7 +685,11 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 	arg->layoutupdate_pages = &arg->layoutupdate_page;
 
 	ret = ext_tree_try_encode_commit(bl, start_p + 1, buffer_size,
-			&count, &arg->lastbytewritten);
+			&count, &arg->lastbytewritten, reclaim);
+	if (reclaim && !ret && !count) {
+		ext_tree_free_commitdata(arg, buffer_size);
+		return -ENODATA;
+	}
 	if (unlikely(ret)) {
 		ext_tree_free_commitdata(arg, buffer_size);
 
@@ -691,7 +710,7 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 		}
 
 		ret = ext_tree_encode_commit(bl, start_p + 1, buffer_size,
-				&count, &arg->lastbytewritten);
+				&count, &arg->lastbytewritten, reclaim);
 	}
 
 	*start_p = cpu_to_be32(count);
@@ -715,6 +734,42 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 	return ret;
 }
 
+/**
+ * ext_tree_prepare_commit - encode extents that need to be committed
+ * @arg: layout commit data
+ *
+ * Return values:
+ *   %0: Success, all required extents are encoded
+ *   %-ENOSPC: Some extents are encoded, but not all, due to RPC size limit
+ *   %-ENOMEM: Out of memory, extents not encoded
+ */
+int
+ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
+{
+	return __ext_tree_prepare_commit(arg, false);
+}
+
+/**
+ * ext_tree_prepare_commit_reclaim - encode extents for a reclaim
+ * @arg: layout commit data
+ *
+ * As ext_tree_prepare_commit(), for a LAYOUTCOMMIT with loca_reclaim set
+ * after a server restart. It also encodes the extents of a commit that was
+ * in flight, and reports the end of every write the server has not
+ * acknowledged as the last byte written.
+ *
+ * Return values:
+ *   %0: Success, all required extents are encoded
+ *   %-ENODATA: Nothing to reclaim, nothing encoded
+ *   %-ENOSPC: Some extents are encoded, but not all, due to RPC size limit
+ *   %-ENOMEM: Out of memory, extents not encoded
+ */
+int
+ext_tree_prepare_commit_reclaim(struct nfs4_layoutcommit_args *arg)
+{
+	return __ext_tree_prepare_commit(arg, true);
+}
+
 void
 ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status)
 {
@@ -750,9 +805,20 @@ ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status)
 		be = ext_try_to_merge_left(root, be);
 		be = ext_try_to_merge_right(root, be);
 	}
+	if (!status) {
+		for (be = ext_tree_first(root); be; be = ext_tree_next(be))
+			if (ext_tree_uncommitted(be, true))
+				break;
+		if (!be)
+			bl->bl_lwb_pending = 0;
+	}
 	spin_unlock(&bl->bl_ext_lock);
 
-	if (uncommitted) {
+	/*
+	 * A failed reclaim is sent again by the state manager, which records
+	 * the error itself when the server refuses it.
+	 */
+	if (uncommitted && !arg->reclaim) {
 		filemap_set_wb_err(arg->inode->i_mapping, -EIO);
 		errseq_set(&arg->inode->i_sb->s_wb_err, -EIO);
 	}

-- 
Git-157)


