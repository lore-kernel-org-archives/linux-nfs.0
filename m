Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646586;
	b=FdP/QIm4aQA2YMGKPFRkeYztB4+SC6nL8zlNre7h/EtbLFO9A272ofmm2jDbXDgeqj8/
	 bjARumVDmW41P9svEwNv9dW4O3DDryLhiT0be6oyi8XmAfcGgTPpcHdPnIZvXM4QN0TbB
	 kNJ6HXnd4843bEoaVJjc1/2ihud2jkucucQt3bkzdCujTdWRPDKhAy3jNqYonse1IMYHY
	 GEO8VaqJQrXg6apK6ScGF1U2+zZmvI7e/8srZA6l56g/kNu8On49qGfHDVmcq84ebBppN
	 dd6R2oMUKkVRYhZ7HBAiYzlZubLtVV06e1//skvbHuPVkJL8cNg66fjw1xt500X+qug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FQYPQIBRlhHN0BopvHFceO41krkBelQouqrToeA9UBg=;
	b=Th2ponqI8RAVKzIvIipSKzHvn691ilBadGWsKVJgd8QVgUDaNOS868NRoDN/nILBGDwJ
	 Ui26ElOjWCdTQ8a285V2iB2Oh9+2LmXP7fQlhWTkLz8YBnGJ1f0viEjt9YHwUk3VX8GUi
	 OxZ3rUexNNZl4U9vW5dy8ob8WKbKlXFqOysnDoDpQF481BMlXLGyMs01bRXVGrrW8cmCe
	 ow1J0y5hLAaSyH2x4XJMipizeRqCMkRgw9vAqmhksWTXSt23/+4Bs2x609WjMDQQ6O0jf
	 /gwsUfjt/h8ZzPs+jha1p37mHMJiQHX9YlJExDweP6X0wFA2+Ir9C+9Gil0y29EAdLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+xPvomC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024A2606A321
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 12:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+xPvomC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646585;
	b=tvNtM43AmwJ86n/XV9sqeM5qNQu3B5P4Ieu6xue8WuTEY9pdzKQOopyXCTFgEaC0SyyM
	 YHmBC70OJEsK+/ygLQIY4DJXRgblyQoppMx2/+RbR9X2PuJn3uUPWFBVH735UgUGg0CcX
	 HLkcbUC1u7d1YdXvzLwNrj7Kz9w/DMS+nyD5Zu3/PL0hVPNnSgYeKyBrtI+OYk7Ws5Uco
	 incbs2jyduZo9MDAKX9VTPYClcgQjkKuDCfXuJ239ne4D9Sm+SjH3XJuuEMLn7296I8v9
	 d45UGjIDhW6f6UcH97S7ID69XsdtPsbbRZmHRF3hN7mHrPu7shPUOow9ZxOyCuJ3kng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FQYPQIBRlhHN0BopvHFceO41krkBelQouqrToeA9UBg=;
	b=CwfWWL+XxeF0rDjYzKkiZ2pufWJoxt3yT6m1xLhggy8plxvOb/cX3MTcUdi+EuFCUt9m
	 bgoqe9C9RXEmDQtgvcJWzO7+3IoP41Amr5HEgtR4NOzboKRJ7G3CsRu5zk4fhlRYJYwmt
	 m5ed/xmfCrR25uMJNBjTFARl8KpZbFsVeYsHQUOOCgHlwC43RQ/xTF02AmJ1d1hSarW6T
	 ATa9gSHBKa2xqpFUHVmRe7LI5JAQ2V7EwX3OAmjTUoX0u9nxYcRU6LvCItNSyap5Z+dwW
	 vLl6cBy6rrpyvtJKn11davQP9WOrafTv6uPd6d2hah+i3aw3Ne4nNup2HSR8fIrSr5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C234C1F00A13;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646585;
	bh=FQYPQIBRlhHN0BopvHFceO41krkBelQouqrToeA9UBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B+xPvomCKGCdQ64nG4qmq7hmrgVSPYccWpMp7JV1jzoqOzHZmG3XPMyvzWUx5nZT0
	 FAQdS3RpYn0DnrgqokrXqt1qlLdCcxQBzdzMR3LC0ER74AlMTw1p6zAmCrhbvVKTvh
	 1w2fErM0P5tSsZMqQVICiZIU3fHd7QVbv2igqq5fq7+mGi+wQYEA49mVRQciyZyLRU
	 wlUbVy4tLRryUO9DK5xb5unfQzMZul7r8kKtQrmuwjK6F0izmUUYMgZKf5yU9k9957
	 SVLtiTPdE0K8/Dtle2EPfIDtp4eBoc+e9bA17nPwgWjp7fh5opaHK6H9ZOaUBzMAad
	 f1QeeP7o8/Ihg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56F3050CB3;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Mon, 07 Dec 2026 13:29:28 +0100
Subject: [PATCH v2 3/4] pnfs/blocklayout: reclaim uncommitted extents after
 a server restart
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
Message-Id: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-3-431666b0df15@noctarius.com>
References: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
In-Reply-To: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Fred Isaman <iisaman@citi.umich.edu>, Andy Adamson <andros@netapp.com>, 
 Alexandros Batsakis <batsakis@netapp.com>, 
 Dean Hildebrand <dhildeb@us.ibm.com>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>, 
 Trond Myklebust <Trond.Myklebust@netapp.com>, 
 Benny Halevy <bhalevy@panasas.com>, Mingyang Guo <guomingyang@nrchpc.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11437; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=LVkj6XlpDhI4YWV+8WousdViq0D0dFGw+M21URbIQIA=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrFqaxGkon3PbxGvs6t1DndXvfzk1PA3IEnF+7a
 lSm6yXasJqJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaxamsRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzl86A/+JLXGhtjAhL/5Tb3eU4xR+HV3USqQgk7
 oB7wAm4mVwXKcxxjuaVqJq6qhuii1gJ8mL+d7x3cdncFsqyfhpbWhKSu2tdrCdB2/CSA88pOE5K
 ct2LTXWi7N8Yee3YwJWkhWxj1tCDNU8fHGPh80//Gc+mOLG3VuCTvJZP7kS70emr6/O0T8BXV3e
 Y+LMTHhcZqN9uKfYTnRkux3gjPt/lxdP5+qSuBTPUohN4B9dPXwZXvYpBkJ4JvNiPz7v3NOV1r1
 erR7Vuq13Gmv4kVBl/IU43qWzrn4rwLMLon8dnsko8xlVR2wDuU9o8AEjgBVSPyM4rW+kGdCv25
 6A+Rfh07Umt1dA8ru12fl3x+4ZBNiaF+xfDWsbhG3MHel+kNctoxUphb6V16r6Uq0SgJNnOSfYm
 8pXVtT9RomlzEri89mNXsPQcBE/mrG9iKpIGH+r+LXBEtsvHpArPSnPa5y/hHFJOHzu8MaLHZ2k
 aGVTKEOlrNQmfF79QDKs6o1fq+XWII0qZ6NBH+grZZK2sbUMXpOMcHBgLlNU2lktnJQxMzI3csz
 zLc6bwME11QGO0WKXTGaV+1ajY0Kowm8nwj1oTURMgPYAzXiE1+qC0j3W4on6qGGIZt/rKjH2eL
 RLX6b3QChQb83Z2gpQviO+3y5Bw08E/LRVe7kRbJhSVU+JOclHlw=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com
Content-Transfer-Encoding: 7bit

From: Christoph Engelbert <me@noctarius.com>

Make ext_tree_prepare_commit() honor the reclaim flag of the
LAYOUTCOMMIT arguments, which is set for a LAYOUTCOMMIT with
loca_reclaim set after a server restart. Such a commit encodes the
extents written and not yet committed, as an ordinary commit does, and
also those still tagged EXTENT_COMMITTING: a commit sent before the
restart has not been acknowledged by the restarted server either, and
may be waiting for the recovery the reclaim runs in.

The reclaim tags the extents it encodes EXTENT_RECLAIMING, and
ext_tree_mark_committed() marks only the extents with the tag of its
own commit. The commit sent before the restart can complete at any
time, and when it fails, it must not put back extents that the reclaim
has encoded. A reclaim that does not fit into one LAYOUTCOMMIT must not
mark the extents it has not sent yet either.

A failed reclaim puts its extents back without recording a writeback
error. The state manager sends the reclaim again after an error that
leaves the server unasked, and records the error itself when the server
refuses it. Reporting every failure, as ext_tree_mark_committed() does
for an ordinary commit, would fail fsync() and close() for data that
the next pass of recovery commits.

The new size is the end of every write the server has not
acknowledged. bl_lwb cannot give it, since a commit takes it when it is
sent, so keep the end of those writes in bl_lwb_pending as well, and
forget it once a commit succeeds with nothing left uncommitted. A
reclaim takes bl_lwb as an ordinary commit does, so that a later commit
does not report a size from before the restart. A reclaim with neither
extents nor a new size returns -ENODATA instead of an empty commit.

Nothing sets the flag yet; the next patch sends the reclaim.

Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
 fs/nfs/blocklayout/blocklayout.h |  2 +
 fs/nfs/blocklayout/extent_tree.c | 94 ++++++++++++++++++++++++++++++++--------
 2 files changed, 78 insertions(+), 18 deletions(-)

diff --git a/fs/nfs/blocklayout/blocklayout.h b/fs/nfs/blocklayout/blocklayout.h
index 8a0b4e0d7cd3..208461b59cd8 100644
--- a/fs/nfs/blocklayout/blocklayout.h
+++ b/fs/nfs/blocklayout/blocklayout.h
@@ -137,6 +137,7 @@ struct pnfs_block_extent {
 	enum pnfs_block_extent_state be_state;	/* the state of this extent */
 #define EXTENT_WRITTEN		1
 #define EXTENT_COMMITTING	2
+#define EXTENT_RECLAIMING	3	/* in a reclaim after a server restart */
 	unsigned int	be_tag;
 };
 
@@ -147,6 +148,7 @@ struct pnfs_block_layout {
 	spinlock_t		bl_ext_lock;   /* Protects list manipulation */
 	bool			bl_scsi_layout;
 	u64			bl_lwb;
+	u64			bl_lwb_pending;	/* end of unacked writes */
 };
 
 static inline struct pnfs_block_layout *
diff --git a/fs/nfs/blocklayout/extent_tree.c b/fs/nfs/blocklayout/extent_tree.c
index aa657be6cf98..749d2e978a11 100644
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
@@ -529,6 +531,37 @@ static void ext_tree_free_commitdata(struct nfs4_layoutcommit_args *arg,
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
+/*
+ * The last byte a commit reports as written. A commit takes bl_lwb. A
+ * reclaim also reports the end of the writes whose commit the server has
+ * not acknowledged, and keeps it until a commit succeeds. Caller holds
+ * bl_ext_lock.
+ */
+static u64 ext_tree_lastbyte(struct pnfs_block_layout *bl, bool reclaim)
+{
+	u64 lwb = bl->bl_lwb;
+
+	bl->bl_lwb = 0;
+	if (reclaim) {
+		lwb = max(lwb, bl->bl_lwb_pending);
+		bl->bl_lwb_pending = lwb;
+	}
+	return lwb ? lwb - 1 : U64_MAX;
+}
+
 static __be32 *encode_block_extent(struct pnfs_block_extent *be, __be32 *p)
 {
 	p = xdr_encode_opaque_fixed(p, be->be_device->deviceid.data,
@@ -553,6 +586,7 @@ static __be32 *encode_scsi_range(struct pnfs_block_extent *be, __be32 *p)
  * @buffer_size: size of the output buffer
  * @count: output pointer to the number of encoded extents
  * @lastbyte: output pointer to the last written byte
+ * @reclaim: encode for a reclaim after a server restart
  *
  * Return values:
  *   %0: Success, all required extents encoded, outputs are valid
@@ -560,14 +594,14 @@ static __be32 *encode_scsi_range(struct pnfs_block_extent *be, __be32 *p)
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
@@ -577,18 +611,16 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 		}
 	}
 	for (be = ext_tree_first(&bl->bl_ext_rw); be; be = ext_tree_next(be)) {
-		if (be->be_state != PNFS_BLOCK_INVALID_DATA ||
-		    be->be_tag != EXTENT_WRITTEN)
+		if (!ext_tree_uncommitted(be, reclaim))
 			continue;
 
 		if (bl->bl_scsi_layout)
 			p = encode_scsi_range(be, p);
 		else
 			p = encode_block_extent(be, p);
-		be->be_tag = EXTENT_COMMITTING;
+		be->be_tag = reclaim ? EXTENT_RECLAIMING : EXTENT_COMMITTING;
 	}
-	*lastbyte = (bl->bl_lwb != 0) ? bl->bl_lwb - 1 : U64_MAX;
-	bl->bl_lwb = 0;
+	*lastbyte = ext_tree_lastbyte(bl, reclaim);
 	spin_unlock(&bl->bl_ext_lock);
 
 	return 0;
@@ -601,6 +633,7 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
  * @buffer_size: size of the output buffer
  * @count: output pointer to the number of encoded extents
  * @lastbyte: output pointer to the last written byte
+ * @reclaim: encode for a reclaim after a server restart
  *
  * Return values:
  *   %0: Success, all required extents encoded, outputs are valid
@@ -608,15 +641,15 @@ ext_tree_try_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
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
@@ -630,12 +663,11 @@ ext_tree_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
 			p = encode_scsi_range(be, p);
 		else
 			p = encode_block_extent(be, p);
-		be->be_tag = EXTENT_COMMITTING;
+		be->be_tag = reclaim ? EXTENT_RECLAIMING : EXTENT_COMMITTING;
 		be_prev = be;
 	}
 	if (!ret) {
-		*lastbyte = (bl->bl_lwb != 0) ? bl->bl_lwb - 1 : U64_MAX;
-		bl->bl_lwb = 0;
+		*lastbyte = ext_tree_lastbyte(bl, reclaim);
 	} else {
 		*lastbyte = be_prev->be_f_offset + be_prev->be_length;
 		*lastbyte <<= SECTOR_SHIFT;
@@ -650,8 +682,14 @@ ext_tree_encode_commit(struct pnfs_block_layout *bl, __be32 *p,
  * ext_tree_prepare_commit - encode extents that need to be committed
  * @arg: layout commit data
  *
+ * With @arg->reclaim set, for a LAYOUTCOMMIT with loca_reclaim set after a
+ * server restart, it also encodes the extents of a commit that was in
+ * flight, and reports the end of every write the server has not
+ * acknowledged as the last byte written.
+ *
  * Return values:
  *   %0: Success, all required extents are encoded
+ *   %-ENODATA: A reclaim with neither extents nor a size to reclaim
  *   %-ENOSPC: Some extents are encoded, but not all, due to RPC size limit
  *   %-ENOMEM: Out of memory, extents not encoded
  */
@@ -659,6 +697,7 @@ int
 ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 {
 	struct pnfs_block_layout *bl = BLK_LO2EXT(NFS_I(arg->inode)->layout);
+	bool reclaim = arg->reclaim;
 	size_t count = 0, buffer_size = PAGE_SIZE;
 	__be32 *start_p;
 	int ret;
@@ -670,7 +709,7 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 	arg->layoutupdate_pages = &arg->layoutupdate_page;
 
 	ret = ext_tree_try_encode_commit(bl, start_p + 1, buffer_size,
-			&count, &arg->lastbytewritten);
+			&count, &arg->lastbytewritten, reclaim);
 	if (unlikely(ret)) {
 		ext_tree_free_commitdata(arg, buffer_size);
 
@@ -691,7 +730,7 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 		}
 
 		ret = ext_tree_encode_commit(bl, start_p + 1, buffer_size,
-				&count, &arg->lastbytewritten);
+				&count, &arg->lastbytewritten, reclaim);
 	}
 
 	*start_p = cpu_to_be32(count);
@@ -710,6 +749,12 @@ ext_tree_prepare_commit(struct nfs4_layoutcommit_args *arg)
 		}
 	}
 
+	/* Neither an extent nor a size the server has not acknowledged */
+	if (reclaim && !ret && !count && arg->lastbytewritten == U64_MAX) {
+		ext_tree_free_commitdata(arg, arg->layoutupdate_len);
+		return -ENODATA;
+	}
+
 	trace_bl_ext_tree_prepare_commit(ret, count,
 			arg->lastbytewritten, !!ret);
 	return ret;
@@ -721,6 +766,7 @@ ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status)
 	struct pnfs_block_layout *bl = BLK_LO2EXT(NFS_I(arg->inode)->layout);
 	struct rb_root *root = &bl->bl_ext_rw;
 	struct pnfs_block_extent *be;
+	unsigned int tag = arg->reclaim ? EXTENT_RECLAIMING : EXTENT_COMMITTING;
 	bool uncommitted = false;
 
 	dprintk("%s status %d\n", __func__, status);
@@ -730,7 +776,7 @@ ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status)
 	spin_lock(&bl->bl_ext_lock);
 	for (be = ext_tree_first(root); be; be = ext_tree_next(be)) {
 		if (be->be_state != PNFS_BLOCK_INVALID_DATA ||
-		    be->be_tag != EXTENT_COMMITTING)
+		    be->be_tag != tag)
 			continue;
 
 		if (status) {
@@ -750,9 +796,21 @@ ext_tree_mark_committed(struct nfs4_layoutcommit_args *arg, int status)
 		be = ext_try_to_merge_left(root, be);
 		be = ext_try_to_merge_right(root, be);
 	}
+	if (!status) {
+		for (be = ext_tree_first(root); be; be = ext_tree_next(be))
+			if (be->be_state == PNFS_BLOCK_INVALID_DATA &&
+			    be->be_tag)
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


