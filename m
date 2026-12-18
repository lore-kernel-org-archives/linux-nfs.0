Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598715;
	b=X6sXHdt95+PBUBmkurMFRCFNxEOWS2yrIyGk/RDlcOesjlt7fUMxWmN5Q9eOXF0nvCng
	 RjcrfnsAWdtafqzhk4xbo7zQcnOsTywy+hWIJNyAz6P0jbebbjAqrgk+8d3+Q67FvsuFY
	 lkK0n4CKYm7rPOslOENUg9QLY3DcHfRT7+NqqZ68FNuwGcum6CeApOnSNHBLlxiODsRXg
	 sVK9169kAUlzJ+/8DUp3hAURJ8/Ah7Ljweg1X1ZU2ztw4IHp+AvJTlOdiHdU7LjEITIsp
	 YG5vpFCpuQmmgGBu7nm8HhbpHv0QdTMjJ5eFtDSaFkBelGOexPQ9vhqA4Us7/uYcY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598715;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uaI3MJeq613S1Fd2UI8+SveiinViaKV5UxWzNVSgA/Q=;
	b=upuzpUB+dNdStklELPgEyJVubcKadQc0G5EKzWTyLUdjDTBSeVk4X/F/GDYs4+e75JG6
	 z2GCeC+5cxpZJhJDE1QxFTUkE1RHlMwMlOF7uQz23FAjv/yvA68Redm8WbrMeHqCnJorZ
	 H3dXqIN+ZPzZoLkC73A2Sztr66feBkfzJLb4d9X/ji6t1dHeNl6/ewT2LC52+5WPWil7U
	 Vm43lNbJQiA4PPXIlfKgwNKCtgDsPvLaWM8x1/gyZT3P2G1BdTg/EssEZA6AkRFK6LTyF
	 pioKAS6AGCUuGcKL6wT3K8LzERJ1mlCDLIUZz93/YuncZbHWCvCtc9x8SHiJ4VVbAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuF45egR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABD160A383A;
	Fri, 18 Dec 2026 12:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuF45egR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656F41F000DB;
	Fri, 18 Dec 2026 12:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598715;
	bh=uaI3MJeq613S1Fd2UI8+SveiinViaKV5UxWzNVSgA/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XuF45egR2M0k9KE205ZWsDU/6PkLNz0GZ8i/xlkx0QuBftXAJm2/StnSB83w8VcZE
	 mgLGSxV7uP3saXs0JqEB4UV4hRGSkMYcgTByoFtA3CfYb9P9slrA4glqSsMbn1Nmsi
	 dt0YK2pol7pQT2gheAUyS5TK8BXh+I7J3sbylsJAUMH9782iqEEUZF1Rh87KYxvFG0
	 6sDIToVYbw0k2QXTUYBwn2a+PDVC1ATjQ/l5Q5htd6qOaY1VeDYrDj/UC+YpdYcy+g
	 Kq4OMoXpp1df0IKagjZJlkJIudhIDttdGJzlQ+PrjGeFncL1NcmmKi0wS99aMxNjzu
	 5PdSfUpwLdvFw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:15 -0500
Subject: [PATCH v4 10/13] nfsd: publish complete CB_GETATTR samples by
 generation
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-delegts-wt-v4-10-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=20228; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=AsvdgcXBczspThqZnxZX4KoMYMWi2zciK64pfXTORUs=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3vWKWmbfZDFrJUEwRmBUXdxiBeydNFEa0bf
 N8TsZRT5+aJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7wAKCRAADmhBGVaC
 Fd3DD/0RAz14Lw/RDLt9gmMZlb8zS9/lRQ2EGuZKgKM16w8xpGshdGCl2BYwEVLpH6IMBQeVsKD
 wmmTGw2dRx4g6c7S2efE9EYbUCNp6juzUYybLXNLRCn1br92hdQjb/CmMJR1VS4tNBzDJjorFBX
 TEhDNsDCdighx6Uxw1BDeNyF4lL4pyPcA3IWHosoFguouKNp6Rg41pJZj1bFroB7AXI+xMKSpDq
 9cPpbVWz+9WCNgF5O5duEkEiRU9FZ3SA5OpIz18HsMSPxNWqkBLUN5MCZzjc+DIbdnCfphG+QpQ
 o8KLD2e7LZgN0uavId7E6bf330A3bnRg3hIcMkZd7TkkiINl2X0ChORoyJUTrTVf6TyI6H7ByQj
 UaIiXsiVdKKA9YNKGr2/iVODefBW9F1xqqF9nztfEXH32E6Jo1NJJy9j0PVBImWc5QDcim6VKFn
 HZe+7FPsmc9m5ctcok0URHo+Adz4d00s1/VGOR6Sa7sD9SP30p9ug4lTxrvWA4prL/w8aOC5OlQ
 aS8hMKV0/AFpZLo8FQdxyE1rh6vXRCl+8xEu3kN4iOkspNkku4bgD0VdlhQ3MJ0JpFrzOPSLd89
 u4WP+pvv7xWi/LgUYyC3vvlXGos/ZwUn0jXs2RnNfNBjALHkXJvTLnePqhu+esYnKurZNCv7sNV
 5+wkLwSgoWSYdLw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A GETATTR waiter reads the CB_GETATTR result straight from the decoder's
ncf_cb_* fields. Problems:
- another callback can start and overwrite them before an older waiter
  reads them, so a waiter can mix two replies;
- the callback core can clear RUNNING without calling ->done (no back
  channel, courtesy client, ->prepare failure), leaving the waiter with
  whatever status was there;
- only the SIZE bit of the returned bitmap is checked, so a reply that
  omits CHANGE after it was requested is compared using zero;
- waiters share ncf_cur_fsize, and the encoder bumps ncf_initial_cinfo
  without a lock, so a waiter holding an older sample can overwrite a
  newer size, and a reply can pair a newer change attribute with an
  older size.

Publish results instead:
- give each callback a sequence (ncf_cb_seq) under fi_lock when setting
  RUNNING. Issue only while the delegation is hashed, checked under the
  same fi_lock, under which unhashing takes it off fi_delegations, so
  __destroy_client()'s callback drain covers it; an unhashed delegation
  gets NFS4ERR_DELAY;
- record both the encoded and the returned bitmaps;
- in ->done, copy a reply into ncf_sample under fi_lock only if it
  succeeded and has every requested attribute, and no newer sequence is
  there (ncf_done_seq). A failure publishes nothing, so it can't replace
  a good sample that a waiter hasn't read yet. ->done never sees a
  requeued attempt with a cleared tk_status: requeueing returns before
  ->done for NFSv4.1 and later, and NFSv4.0 clients get no write
  delegations;
- the waiter fails the callback unless ncf_done_seq reached its
  sequence. A callback that failed, omitted an attribute, or ended
  without ->done never reaches it;
- choose the reply's change attribute and size under fi_lock. Each
  sample newer than the last one reported bumps ncf_initial_cinfo once
  and records its size. A waiter with an older sample reports the newer
  one's. nfsd4_deleg_getattr_conflict() hands both to
  nfsd4_encode_fattr4(), which no longer touches the delegation, so
  nfsd4_put_leased_deleg() becomes static.

The completeness check replaces ncf_cb_bitmap0, so a reply that omits
SIZE still fails. A plain write delegation now also recalls when a reply
omits CHANGE after requesting it. A request sent after ncf_file_modified
was set omits CHANGE, and its reply is still complete. GETATTRs that
share one callback now report the same change attribute instead of one
bump each; they saw the same data. Otherwise the base semantics are kept
for both delegation types.

Fixes: c5967721e106 ("NFSD: handle GETATTR conflict with write delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4callback.c |   7 +-
 fs/nfsd/nfs4state.c    | 198 +++++++++++++++++++++++++++++++++++++------------
 fs/nfsd/nfs4xdr.c      |  20 ++---
 fs/nfsd/state.h        |  40 ++++++++--
 4 files changed, 197 insertions(+), 68 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 24e89c3c2c6a..5bf9e1e37a6f 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -393,17 +393,18 @@ encode_cb_getattr4args(struct xdr_stream *xdr, struct nfs4_cb_compound_hdr *hdr,
 	struct knfsd_fh *fh = &dp->dl_stid.sc_file->fi_fhandle;
 	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
 	u32 bmap_size = 1;
-	u32 bmap[3];
+	u32 bmap[3] = { };
 
 	bmap[0] = FATTR4_WORD0_SIZE;
 	if (!ncf->ncf_file_modified)
 		bmap[0] |= FATTR4_WORD0_CHANGE;
 
 	if (deleg_attrs_deleg(dp->dl_type)) {
-		bmap[1] = 0;
 		bmap[2] = FATTR4_WORD2_TIME_DELEG_ACCESS | FATTR4_WORD2_TIME_DELEG_MODIFY;
 		bmap_size = 3;
 	}
+	/* ncf_file_modified can change before the reply is checked */
+	memcpy(ncf->ncf_cb_requested, bmap, sizeof(ncf->ncf_cb_requested));
 	encode_nfs_cb_opnum4(xdr, OP_CB_GETATTR);
 	encode_nfs_fh4(xdr, fh);
 	encode_bitmap4(xdr, bmap, bmap_size);
@@ -737,7 +738,7 @@ static int nfs4_xdr_dec_cb_getattr(struct rpc_rqst *rqstp,
 		return status;
 	if (xdr_stream_decode_uint32_array(xdr, bitmap, 3) < 0)
 		return -EIO;
-	ncf->ncf_cb_bitmap0 = bitmap[0];
+	memcpy(ncf->ncf_cb_present, bitmap, sizeof(ncf->ncf_cb_present));
 	if (xdr_stream_decode_u32(xdr, &attrlen) < 0)
 		return -EIO;
 	maxlen = sizeof(ncf->ncf_cb_change) + sizeof(ncf->ncf_cb_fsize);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 35431bd93988..92c6e535a084 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3002,14 +3002,11 @@ static bool nfsd4_get_leased_deleg(struct nfs4_delegation *dp)
 	return true;
 }
 
-/**
- * nfsd4_put_leased_deleg - release a delegation found through its lease
- * @dp: delegation to release
- *
- * Drops the delegation and client references that the lease walk took.
+/*
+ * Drop the delegation and client references that the lease walk took.
  * May free the client, so the caller must be able to sleep.
  */
-void nfsd4_put_leased_deleg(struct nfs4_delegation *dp)
+static void nfsd4_put_leased_deleg(struct nfs4_delegation *dp)
 {
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
 
@@ -3925,6 +3922,43 @@ nfsd4_cb_recall_any_release(struct nfsd4_callback *cb)
 	nfsd4_put_client(clp);
 }
 
+/* Did the reply return every attribute the callback asked for? */
+static bool nfsd4_cb_getattr_complete(const struct nfs4_cb_fattr *ncf)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(ncf->ncf_cb_requested); i++)
+		if ((ncf->ncf_cb_present[i] & ncf->ncf_cb_requested[i]) !=
+		    ncf->ncf_cb_requested[i])
+			return false;
+	return true;
+}
+
+/*
+ * Copy the running callback's result to ncf_sample, the only place
+ * waiters read it from. An older sequence never replaces a newer one.
+ */
+static void nfsd4_cb_getattr_publish(struct nfs4_cb_fattr *ncf)
+{
+	struct nfs4_delegation *dp =
+			container_of(ncf, struct nfs4_delegation, dl_cb_fattr);
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	struct nfsd4_deleg_cb_sample *cb = &ncf->ncf_sample;
+	u64 seq;
+
+	spin_lock(&fp->fi_lock);
+	seq = ncf->ncf_cb_seq;
+	if (seq > ncf->ncf_done_seq) {
+		cb->seq = seq;
+		cb->change = ncf->ncf_cb_change;
+		cb->size = ncf->ncf_cb_fsize;
+		cb->atime = ncf->ncf_cb_atime;
+		cb->mtime = ncf->ncf_cb_mtime;
+		ncf->ncf_done_seq = seq;
+	}
+	spin_unlock(&fp->fi_lock);
+}
+
 static int
 nfsd4_cb_getattr_done(struct nfsd4_callback *cb, struct rpc_task *task)
 {
@@ -3934,19 +3968,22 @@ nfsd4_cb_getattr_done(struct nfsd4_callback *cb, struct rpc_task *task)
 			container_of(ncf, struct nfs4_delegation, dl_cb_fattr);
 
 	trace_nfsd_cb_getattr_done(&dp->dl_stid.sc_stateid, task);
-	ncf->ncf_cb_status = task->tk_status;
-	/*
-	 * A reply without SIZE leaves ncf_cb_fsize at zero, which the
-	 * waiter would report as the file's size. Fail the callback, so
-	 * the waiter recalls the delegation instead.
-	 */
-	if (!task->tk_status && !(ncf->ncf_cb_bitmap0 & FATTR4_WORD0_SIZE))
-		ncf->ncf_cb_status = NFS4ERR_IO;
 	switch (task->tk_status) {
 	case -NFS4ERR_DELAY:
 		rpc_delay(task, 2 * HZ);
 		return 0;
 	default:
+		/*
+		 * Publish only a complete reply. A failure publishes
+		 * nothing, so it can't replace a good sample that a waiter
+		 * hasn't read yet, and that waiter's own callback fails
+		 * because ncf_done_seq never reaches it. ->done never sees
+		 * a requeued attempt with a cleared tk_status: requeueing
+		 * returns before ->done for NFSv4.1 and later, and NFSv4.0
+		 * clients get no write delegations, so no CB_GETATTR.
+		 */
+		if (!task->tk_status && nfsd4_cb_getattr_complete(ncf))
+			nfsd4_cb_getattr_publish(ncf);
 		return 1;
 	}
 }
@@ -4179,23 +4216,59 @@ static const struct nfsd4_callback_ops nfsd4_cb_notify_ops = {
 	.opcode		= OP_CB_NOTIFY,
 };
 
-static void nfs4_cb_getattr(struct nfs4_cb_fattr *ncf)
+/*
+ * Start a CB_GETATTR, or join the one already running. Sets @seq to the
+ * sequence whose result the caller must wait for. The sequence is
+ * assigned under fi_lock in the same section that sets RUNNING, so a
+ * joiner can't see RUNNING before the sequence is set.
+ *
+ * Returns false if @dp is no longer hashed. A callback issued while @dp
+ * is hashed is counted in cl_cb_inflight before __destroy_client() drains
+ * the client's callbacks: unhash_delegation_locked() takes @dp off
+ * fi_delegations under fi_lock, which is held here across the check and
+ * the issue, and the drain follows the unhashing.
+ */
+static bool nfs4_cb_getattr(struct nfs4_delegation *dp, u64 *seq)
 {
-	struct nfs4_delegation *dp =
-			container_of(ncf, struct nfs4_delegation, dl_cb_fattr);
-
-	if (test_and_set_bit(NFSD4_CALLBACK_RUNNING, &ncf->ncf_getattr.cb_flags))
-		return;
+	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	bool hashed;
 
-	/* set to proper status when nfsd4_cb_getattr_done runs */
-	ncf->ncf_cb_status = NFS4ERR_IO;
-	ncf->ncf_cb_bitmap0 = 0;
+	spin_lock(&fp->fi_lock);
+	hashed = delegation_hashed(dp);
+	if (hashed &&
+	    !test_and_set_bit(NFSD4_CALLBACK_RUNNING, &ncf->ncf_getattr.cb_flags)) {
+		ncf->ncf_cb_seq = ++ncf->ncf_issue_seq;
+		/* ensure that wake_bit is done when RUNNING is cleared */
+		set_bit(NFSD4_CALLBACK_WAKE, &ncf->ncf_getattr.cb_flags);
+		refcount_inc(&dp->dl_stid.sc_count);
+		nfsd4_run_cb(&ncf->ncf_getattr);
+	}
+	*seq = ncf->ncf_cb_seq;
+	spin_unlock(&fp->fi_lock);
+	return hashed;
+}
 
-	/* ensure that wake_bit is done when RUNNING is cleared */
-	set_bit(NFSD4_CALLBACK_WAKE, &ncf->ncf_getattr.cb_flags);
+/*
+ * Wait for the result of callback @seq, or a newer one. Returns false if
+ * the callback timed out or ended without a complete result.
+ */
+static bool
+nfsd4_cb_getattr_wait(struct nfs4_delegation *dp, u64 seq,
+		      struct nfsd4_deleg_cb_sample *cb)
+{
+	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	bool done;
 
-	refcount_inc(&dp->dl_stid.sc_count);
-	nfsd4_run_cb(&ncf->ncf_getattr);
+	wait_on_bit_timeout(&ncf->ncf_getattr.cb_flags, NFSD4_CALLBACK_RUNNING,
+			    TASK_UNINTERRUPTIBLE, NFSD_CB_GETATTR_TIMEOUT);
+	spin_lock(&fp->fi_lock);
+	done = ncf->ncf_done_seq >= seq;
+	if (done)
+		*cb = ncf->ncf_sample;
+	spin_unlock(&fp->fi_lock);
+	return done;
 }
 
 static struct nfs4_client *create_client(struct xdr_netobj name,
@@ -10994,10 +11067,10 @@ static unsigned int cb_getattr_drop_unchanged(struct inode *inode,
 	return valid;
 }
 
-static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation *dp)
+static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation *dp,
+				   const struct nfsd4_deleg_cb_sample *cb)
 {
 	struct inode *inode = d_inode(dentry);
-	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
 	struct timespec64 now, cb_atime, cb_mtime;
 	struct iattr attrs = { };
@@ -11008,8 +11081,8 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 
 	if (deleg_attrs_deleg(dp->dl_type)) {
 		now = current_time(inode);
-		cb_atime = ncf->ncf_cb_atime;
-		cb_mtime = ncf->ncf_cb_mtime;
+		cb_atime = cb->atime;
+		cb_mtime = cb->mtime;
 
 		attrs.ia_atime = cb_atime;
 		attrs.ia_mtime = cb_mtime;
@@ -11103,7 +11176,7 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 		 * FMODE_NOCMTIME keeps the holder's WRITEs from moving the
 		 * change attribute. A newer delegated mtime shows them.
 		 */
-		ncf->ncf_file_modified = true;
+		dp->dl_cb_fattr.ncf_file_modified = true;
 	}
 out_unlock:
 	inode_unlock(inode);
@@ -11112,11 +11185,40 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 	return ret;
 }
 
+/*
+ * Choose the change attribute and size a GETATTR reports for @dp's file,
+ * under fi_lock. Each sample newer than the last one reported moves the
+ * change attribute of a modified file once. A waiter whose sample is
+ * older than one already reported reports that newer sample's size, so
+ * a newer change attribute never comes with an older size.
+ */
+static void nfsd4_deleg_getattr_report(struct nfs4_delegation *dp,
+				       const struct nfsd4_deleg_cb_sample *cb,
+				       struct nfsd4_deleg_getattr *dga)
+{
+	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+
+	spin_lock(&fp->fi_lock);
+	if (ncf->ncf_file_modified) {
+		if (cb->seq > ncf->ncf_cur_seq) {
+			ncf->ncf_initial_cinfo++;
+			ncf->ncf_cur_fsize = cb->size;
+			ncf->ncf_cur_seq = cb->seq;
+		}
+		dga->size = ncf->ncf_cur_fsize;
+		dga->has_size = true;
+	}
+	dga->change = ncf->ncf_initial_cinfo;
+	dga->has_change = true;
+	spin_unlock(&fp->fi_lock);
+}
+
 /**
  * nfsd4_deleg_getattr_conflict - Recall if GETATTR causes conflict
  * @rqstp: RPC transaction context
  * @dentry: dentry of inode to be checked for a conflict
- * @pdp: returned WRITE delegation, if one was found
+ * @dga: returned change attribute and size to report, if any
  *
  * This function is called when there is a conflict between a write
  * delegation and a change/size GETATTR from another client. The server
@@ -11126,20 +11228,22 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
  * 18.7.4.
  *
  * Returns 0 if there is no conflict; otherwise an nfs_stat
- * code is returned. If @pdp is set to a non-NULL value, then the
- * caller must release it with nfsd4_put_leased_deleg().
+ * code is returned. On success, @dga says which of the inode's
+ * attributes the reply must replace, and with what.
  */
 __be32
 nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
-			     struct nfs4_delegation **pdp)
+			     struct nfsd4_deleg_getattr *dga)
 {
 	struct nfsd_thread_local_info *ntli = rqstp->rq_private;
 	struct file_lock_context *ctx;
 	struct nfs4_delegation *dp = NULL;
+	struct nfsd4_deleg_cb_sample sample, *cb = &sample;
 	struct file_lease *fl;
 	struct nfs4_cb_fattr *ncf;
 	struct inode *inode = d_inode(dentry);
 	__be32 status;
+	u64 seq;
 
 	ctx = locks_inode_context(inode);
 	if (!ctx)
@@ -11176,13 +11280,15 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
 		spin_unlock(&ctx->flc_lock);
 		return nfserr_jukebox;
 	}
-	ncf = &dp->dl_cb_fattr;
-	nfs4_cb_getattr(&dp->dl_cb_fattr);
 	spin_unlock(&ctx->flc_lock);
 
-	wait_on_bit_timeout(&ncf->ncf_getattr.cb_flags, NFSD4_CALLBACK_RUNNING,
-			    TASK_UNINTERRUPTIBLE, NFSD_CB_GETATTR_TIMEOUT);
-	if (ncf->ncf_cb_status) {
+	ncf = &dp->dl_cb_fattr;
+	/* Not yet hashed, or already ended: the retry finds the outcome */
+	if (!nfs4_cb_getattr(dp, &seq)) {
+		status = nfserr_jukebox;
+		goto out_status;
+	}
+	if (!nfsd4_cb_getattr_wait(dp, seq, cb)) {
 		/* Recall delegation only if client didn't respond */
 		status = nfserrno(nfsd_open_break_lease(inode, NFSD_MAY_READ));
 		if (status != nfserr_jukebox ||
@@ -11192,9 +11298,9 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
 		goto out_status;
 	}
 	if (!ncf->ncf_file_modified) {
-		if (ncf->ncf_initial_cinfo != ncf->ncf_cb_change)
+		if (ncf->ncf_initial_cinfo != cb->change)
 			ncf->ncf_file_modified = true;
-		else if (i_size_read(inode) != ncf->ncf_cb_fsize)
+		else if (i_size_read(inode) != cb->size)
 			ncf->ncf_file_modified = true;
 	}
 	/*
@@ -11211,14 +11317,12 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
 		 * not update the file's metadata with the client's
 		 * modified size
 		 */
-		err = cb_getattr_update_times(dentry, dp);
+		err = cb_getattr_update_times(dentry, dp, cb);
 		if (err) {
 			status = nfserrno(err);
 			goto out_status;
 		}
-		ncf->ncf_cur_fsize = ncf->ncf_cb_fsize;
-		*pdp = dp;
-		return nfs_ok;
+		nfsd4_deleg_getattr_report(dp, cb, dga);
 	}
 	status = nfs_ok;
 out_status:
diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index b825f1ad0681..6f7331ff03c3 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -4045,7 +4045,7 @@ nfsd4_encode_fattr4(struct svc_rqst *rqstp, struct xdr_stream *xdr,
 		    int ignore_crossmnt,
 		    struct nfsd_case_attrs_cache *case_cache)
 {
-	struct nfs4_delegation *dp = NULL;
+	struct nfsd4_deleg_getattr dga = { };
 	struct nfsd4_fattr_args args;
 	struct svc_fh *tempfh = NULL;
 	int starting_len = xdr->buf->len;
@@ -4096,7 +4096,7 @@ nfsd4_encode_fattr4(struct svc_rqst *rqstp, struct xdr_stream *xdr,
 	    (attrmask[1] & (FATTR4_WORD1_TIME_ACCESS |
 			    FATTR4_WORD1_TIME_MODIFY |
 			    FATTR4_WORD1_TIME_METADATA))) {
-		status = nfsd4_deleg_getattr_conflict(rqstp, dentry, &dp);
+		status = nfsd4_deleg_getattr_conflict(rqstp, dentry, &dga);
 		if (status)
 			goto out;
 	}
@@ -4104,18 +4104,12 @@ nfsd4_encode_fattr4(struct svc_rqst *rqstp, struct xdr_stream *xdr,
 	err = vfs_getattr(&path, &args.stat,
 			  STATX_BASIC_STATS | STATX_BTIME | STATX_CHANGE_COOKIE,
 			  AT_STATX_SYNC_AS_STAT);
-	if (dp) {
-		struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
-
-		if (ncf->ncf_file_modified) {
-			++ncf->ncf_initial_cinfo;
-			args.stat.size = ncf->ncf_cur_fsize;
-		}
-		args.change_attr = ncf->ncf_initial_cinfo;
-		nfsd4_put_leased_deleg(dp);
-	} else {
+	if (dga.has_size)
+		args.stat.size = dga.size;
+	if (dga.has_change)
+		args.change_attr = dga.change;
+	else
 		args.change_attr = nfsd4_change_attribute(&args.stat);
-	}
 
 	if (err)
 		goto out_nfserr;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index a0e4ba8e785d..07aec28a8b49 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -201,20 +201,43 @@ struct nfs4_cpntf_state {
  */
 #define NFSD_COPY_INITIAL_TTL 10
 
+/* A successful, complete CB_GETATTR result, published under fi_lock */
+struct nfsd4_deleg_cb_sample {
+	u64			seq;		/* issue sequence of its callback */
+	u64			change;
+	u64			size;
+	struct timespec64	atime;
+	struct timespec64	mtime;
+};
+
 struct nfs4_cb_fattr {
 	struct nfsd4_callback ncf_getattr;
-	u32 ncf_cb_status;
 
-	/* from CB_GETATTR reply */
-	u32 ncf_cb_bitmap0;		/* word 0 of the returned bitmap */
+	/*
+	 * Scratch space for the one running callback. Waiters read only
+	 * ncf_sample, never these.
+	 */
+	u64 ncf_cb_seq;
+	u32 ncf_cb_requested[3];
+	u32 ncf_cb_present[3];
 	u64 ncf_cb_change;
 	u64 ncf_cb_fsize;
 	struct timespec64 ncf_cb_mtime;
 	struct timespec64 ncf_cb_atime;
 
+	/* Under fi_lock */
+	u64 ncf_issue_seq;		/* last sequence assigned */
+	u64 ncf_done_seq;		/* sequence of ncf_sample */
+	struct nfsd4_deleg_cb_sample ncf_sample;
+
 	bool ncf_file_modified;
+	/*
+	 * Changed only under fi_lock once the delegation is hashed, and
+	 * then only after ncf_file_modified is set.
+	 */
 	u64 ncf_initial_cinfo;
 	u64 ncf_cur_fsize;
+	u64 ncf_cur_seq;		/* sample ncf_cur_fsize came from */
 };
 
 /*
@@ -977,7 +1000,6 @@ extern void nfsd4_shutdown_callback(struct nfs4_client *);
 extern void nfsd4_shutdown_copy(struct nfs4_client *clp);
 void nfsd4_get_client(struct nfs4_client *clp);
 void nfsd4_put_client(struct nfs4_client *clp);
-void nfsd4_put_leased_deleg(struct nfs4_delegation *dp);
 void nfsd4_async_copy_reaper(struct nfsd_net *nn);
 bool nfsd4_has_active_async_copies(struct nfs4_client *clp);
 void nfsd_update_cmtime_attr(struct file *f, unsigned int flags);
@@ -1057,8 +1079,16 @@ static inline bool try_to_expire_client(struct nfs4_client *clp)
 	return clp->cl_state == NFSD4_EXPIRABLE;
 }
 
+/* What a GETATTR reports in place of the inode's own attributes */
+struct nfsd4_deleg_getattr {
+	u64	change;
+	u64	size;
+	bool	has_change;
+	bool	has_size;
+};
+
 extern __be32 nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp,
-		struct dentry *dentry, struct nfs4_delegation **pdp);
+		struct dentry *dentry, struct nfsd4_deleg_getattr *dga);
 
 struct nfsd4_get_dir_delegation;
 struct nfs4_delegation *nfsd_get_dir_deleg(struct nfsd4_compound_state *cstate,

-- 
2.56.1

