Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453168;
	b=Wq7TsdtXnOrMgNVb4/whSem0/JGPtTyCannBxCf34tV7prXJbaNdQ8cFFLQqN7WPFS7u
	 v/TEFq1F9s611LdXmQk7vm7oTHHItdDpS0RrEaF2jiKFETh+9MTPSZqQJwr57uAzCMyF2
	 7lEa9+wP2wvem6yrLTQC3EGfPfGVRcNUD6Sq7Eik/o2kgGONQqbGShMYSX0tlieSouu9A
	 kpXu9IPp/0iPPAg/XcEfU5nC6xxirJXLv++TEe44WnZTcuZfGEVtqHiZvaPpJM2vpzPr0
	 HbGISLERsDXgtLqGa+P7uiIlovby631Lro8SBcb6727/VOv644kTdC2D1aiyIyE7XPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453168;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=T+KKjxdQBUXCtabJuG3Hqq22v/Bq8UsxP30H1jSvcSU=;
	b=VBlqntq3MG+rUJy2s5DFtLdBDk0fhqOTStoHRKM51cUAhdPegu9TjmEr3nq5O45fWp6q
	 tckAyDg356UEMDAKY4B5M9Gec2wJt3Nb4M1dO2j9ridWAxrtnDksPx800D1v4UDs3tTvH
	 B8H5L3ZI/8TLR3TROfy8wl37pZRNcVkZQNW+NGMued5KIFPOOf/OlbWB3SBAAQPSN39CL
	 6uN7x2aj8qDTTx0j80qO4+szNcbVKxOVXnfLAqTHNRqE5xuyps30g5lnWDsVa0dTp3oFF
	 ku7oHUrCKP2T0v3WAgwdfaBJInLB5xHshd5CkMgEhBbcXEZ7ApvI8GoBKMpZEUqQR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atf6guOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D00606A326;
	Wed, 16 Dec 2026 20:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atf6guOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583ED1F0157F;
	Wed, 16 Dec 2026 20:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453168;
	bh=T+KKjxdQBUXCtabJuG3Hqq22v/Bq8UsxP30H1jSvcSU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Atf6guOsr4TJzistAK1mKK2PUWSkXtp51ZtV8u4mmVAvgHx/IYasuNrqDc7dYEhFW
	 9MEm744t/v8SetQ2dyGztsKVQBgcoQ/B4kva6QKdZneV5W7n209eE2AjyQ0PVC4NGH
	 kzeb12//oyH61UlWJRx1Mb9yim7dUqlL6GMczpI6LLj2fvFZn3NXJi9mnFGjmiV3MA
	 i8rg4yV1NpknihrCwv2SbyDroRV1zq2kc5dqdPvlbW6VYTxcjcVx/AfaPFVkOiOWCk
	 Mp3XSeSJPUspJPlvlrVpiEQkT/JVwvkYceq5TAhJAO/ImWDJcRE+0jRnz47sxo2+Zu
	 gaVUEclStARgw==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 16 Dec 2026 15:32:19 -0500
Subject: [PATCH 4/7] nfsd: publish complete CB_GETATTR samples by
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
Message-Id: <20261216-delegts-wt-v1-4-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
In-Reply-To: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15549; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Cabr66oqhhyG/O0/iLWjDO+01sXSeNrWNm4y6jtIOZg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVp/DM1MX7MmSNBu/m2ayPhWPCH0tNh7Lq1I
 5Kl3oeOcj+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1aQAKCRAADmhBGVaC
 FW8TD/0fWCx0A3C5pd/h/nIjWY447AHakTgzm6Sfe+XP+4Y5W4dxY92D7UyNs4LzdmXu/noA3un
 X8pcqISBcESEh3tFpvOWFrg1nEEqLyjirS4iFEMJSSAClHCZwlmeFxxAwCAg/Sf57YSm2p1kGA/
 j6t2hHIz4GIA8FdZCCGXCAq98IqM3IVNYc1sRA97TZzPJDj+v0aB9czj688SvB2DQHrwt2bPcFA
 F+QmmjjXhYVSbA0FUDUnqDOz68muS5uZA//u2IFNn9CpqO08cmy7f/tYoxQypqYp66AvejA2smx
 0JtJBoIsBXxRG53nZfI8+mlZqaujhJQ55SiV7/QKGP4PMbjgEt45jtRFp7UZSQ3fRYLDG4e7Uar
 TqR+hjYPFqxyQ3bTKQFkr3RzQrj/5Eq5P9UP9lChYmXG0AqC+4dem2ileZBYdv8VLNsAE9MzvBc
 qq6H10cFzQV77y36e+5qV8nyioBfFEch2dlctkK/PsoS1Qr+mxh/flLqXNWG2BG+D8RfZAS0Ibx
 yixotnWRi0CKV7rCkmBeh2iMYXnh4Sq/8PZn6bhJJ3UJOy6xJG6TS2hg31UHBpbFMnAbDbc+tim
 0erBlY+PWS4XrURhayUtjGAzRtzRAvnPNXWsl0QRvtkkLR8hpVEujb5IVR+1WnlrkXPJk6A3q86
 DifFUOSm1/ZLk9g==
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
  omits CHANGE after it was requested is compared using zero.

Publish results instead:
- give each callback a sequence (ncf_cb_seq) under fi_lock when setting
  RUNNING. Issue only while the delegation is hashed, under deleg_lock,
  so __destroy_client()'s callback drain covers it; an unhashed
  delegation gets NFS4ERR_DELAY;
- record both the encoded and the returned bitmaps;
- on a terminal ->done, or in a new ->finalize op that
  nfsd41_destroy_cb() calls before clearing RUNNING, copy the result
  into ncf_sample under fi_lock, at most once per sequence
  (ncf_done_seq). A ->done for a requeued attempt has no reply, only a
  cleared tk_status, and publishes nothing;
- the waiter fails the callback unless ncf_done_seq reached its
  sequence and the sample has no error and every requested attribute.

The sample check replaces ncf_cb_bitmap0, so a reply that omits SIZE
still fails. A plain write delegation now also recalls when a reply
omits CHANGE after requesting it. A request sent after ncf_file_modified
was set omits CHANGE, and its reply is still complete. Otherwise the
base semantics are kept for both delegation types.

Fixes: c5967721e106 ("NFSD: handle GETATTR conflict with write delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4callback.c |  10 ++-
 fs/nfsd/nfs4state.c    | 173 +++++++++++++++++++++++++++++++++++++++----------
 fs/nfsd/state.h        |  29 ++++++++-
 3 files changed, 172 insertions(+), 40 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 24e89c3c2c6a..a09bc91cf5e5 100644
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
@@ -1443,6 +1444,9 @@ static void nfsd41_destroy_cb(struct nfsd4_callback *cb)
 
 	trace_nfsd_cb_destroy(clp, cb);
 	nfsd41_cb_release_slot(cb);
+	/* Before RUNNING is cleared, so the next run can't start yet */
+	if (cb->cb_ops && cb->cb_ops->finalize)
+		cb->cb_ops->finalize(cb);
 	if (test_bit(NFSD4_CALLBACK_WAKE, &cb->cb_flags))
 		clear_and_wake_up_bit(NFSD4_CALLBACK_RUNNING, &cb->cb_flags);
 	else
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index cff076103215..f8174d81f81a 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3779,6 +3779,38 @@ nfsd4_cb_recall_any_release(struct nfsd4_callback *cb)
 	nfsd4_put_client(clp);
 }
 
+/*
+ * Copy the running callback's result to ncf_sample, the only place
+ * waiters read it from. Only the first publication for a sequence counts,
+ * and an older sequence never replaces a newer one.
+ */
+static void nfsd4_cb_getattr_publish(struct nfs4_cb_fattr *ncf, int status)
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
+		cb->status = status;
+		memcpy(cb->requested, ncf->ncf_cb_requested, sizeof(cb->requested));
+		if (status)
+			memset(cb->present, 0, sizeof(cb->present));
+		else
+			memcpy(cb->present, ncf->ncf_cb_present, sizeof(cb->present));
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
@@ -3788,23 +3820,29 @@ nfsd4_cb_getattr_done(struct nfsd4_callback *cb, struct rpc_task *task)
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
+		 * A requeued attempt has no reply yet, only a cleared
+		 * tk_status. Its resend, or ->finalize, publishes.
+		 */
+		if (!test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
+			nfsd4_cb_getattr_publish(ncf, task->tk_status);
 		return 1;
 	}
 }
 
+/* The core can end a callback without calling ->done */
+static void
+nfsd4_cb_getattr_finalize(struct nfsd4_callback *cb)
+{
+	nfsd4_cb_getattr_publish(container_of(cb, struct nfs4_cb_fattr,
+					      ncf_getattr), -EIO);
+}
+
 static void
 nfsd4_cb_getattr_release(struct nfsd4_callback *cb)
 {
@@ -4022,6 +4060,7 @@ static const struct nfsd4_callback_ops nfsd4_cb_recall_any_ops = {
 
 static const struct nfsd4_callback_ops nfsd4_cb_getattr_ops = {
 	.done		= nfsd4_cb_getattr_done,
+	.finalize	= nfsd4_cb_getattr_finalize,
 	.release	= nfsd4_cb_getattr_release,
 	.opcode		= OP_CB_GETATTR,
 };
@@ -4033,23 +4072,85 @@ static const struct nfsd4_callback_ops nfsd4_cb_notify_ops = {
 	.opcode		= OP_CB_NOTIFY,
 };
 
-static void nfs4_cb_getattr(struct nfs4_cb_fattr *ncf)
+/*
+ * Start a CB_GETATTR, or join the one already running. Sets @seq to the
+ * sequence whose result the caller must wait for. The sequence is
+ * assigned under fi_lock in the same section that sets RUNNING, so a
+ * joiner can't see RUNNING before the sequence is set.
+ *
+ * Returns false if @dp is no longer hashed. __destroy_client() unhashes
+ * every delegation under deleg_lock before it drains the client's
+ * callbacks, so a callback issued under deleg_lock while @dp is hashed
+ * is counted in cl_cb_inflight before that drain can start. Joining a
+ * running callback, or finding @dp unhashed, needs only fi_lock, under
+ * which unhashing also removes @dp from fi_delegations.
+ */
+static bool nfs4_cb_getattr(struct nfs4_delegation *dp, u64 *seq)
 {
-	struct nfs4_delegation *dp =
-			container_of(ncf, struct nfs4_delegation, dl_cb_fattr);
+	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
+					  nfsd_net_id);
+	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	bool hashed;
 
-	if (test_and_set_bit(NFSD4_CALLBACK_RUNNING, &ncf->ncf_getattr.cb_flags))
-		return;
+	spin_lock(&fp->fi_lock);
+	hashed = delegation_hashed(dp);
+	if (!hashed ||
+	    test_bit(NFSD4_CALLBACK_RUNNING, &ncf->ncf_getattr.cb_flags)) {
+		*seq = ncf->ncf_cb_seq;
+		spin_unlock(&fp->fi_lock);
+		return hashed;
+	}
+	spin_unlock(&fp->fi_lock);
+
+	spin_lock(&nn->deleg_lock);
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
+	spin_unlock(&nn->deleg_lock);
+	return hashed;
+}
 
-	/* set to proper status when nfsd4_cb_getattr_done runs */
-	ncf->ncf_cb_status = NFS4ERR_IO;
-	ncf->ncf_cb_bitmap0 = 0;
+static bool nfsd4_cb_sample_complete(const struct nfsd4_deleg_cb_sample *cb)
+{
+	int i;
 
-	/* ensure that wake_bit is done when RUNNING is cleared */
-	set_bit(NFSD4_CALLBACK_WAKE, &ncf->ncf_getattr.cb_flags);
+	for (i = 0; i < ARRAY_SIZE(cb->requested); i++)
+		if ((cb->present[i] & cb->requested[i]) != cb->requested[i])
+			return false;
+	return true;
+}
 
-	refcount_inc(&dp->dl_stid.sc_count);
-	nfsd4_run_cb(&ncf->ncf_getattr);
+/*
+ * Wait for the result of callback @seq, or a newer one. Returns false if
+ * the callback timed out, ended without a result, failed, or omitted an
+ * attribute it asked for.
+ */
+static bool
+nfsd4_cb_getattr_wait(struct nfs4_delegation *dp, u64 seq,
+		      struct nfsd4_deleg_cb_sample *cb)
+{
+	struct nfs4_cb_fattr *ncf = &dp->dl_cb_fattr;
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	bool done;
+
+	wait_on_bit_timeout(&ncf->ncf_getattr.cb_flags, NFSD4_CALLBACK_RUNNING,
+			    TASK_UNINTERRUPTIBLE, NFSD_CB_GETATTR_TIMEOUT);
+	spin_lock(&fp->fi_lock);
+	done = ncf->ncf_done_seq >= seq;
+	if (done)
+		*cb = ncf->ncf_sample;
+	spin_unlock(&fp->fi_lock);
+	return done && !cb->status && nfsd4_cb_sample_complete(cb);
 }
 
 static struct nfs4_client *create_client(struct xdr_netobj name,
@@ -10820,10 +10921,10 @@ static unsigned int cb_getattr_drop_unchanged(struct inode *inode,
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
@@ -10834,8 +10935,8 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 
 	if (deleg_attrs_deleg(dp->dl_type)) {
 		now = current_time(inode);
-		cb_atime = ncf->ncf_cb_atime;
-		cb_mtime = ncf->ncf_cb_mtime;
+		cb_atime = cb->atime;
+		cb_mtime = cb->mtime;
 
 		attrs.ia_atime = cb_atime;
 		attrs.ia_mtime = cb_mtime;
@@ -10929,7 +11030,7 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 		 * FMODE_NOCMTIME keeps the holder's WRITEs from moving the
 		 * change attribute. A newer delegated mtime shows them.
 		 */
-		ncf->ncf_file_modified = true;
+		dp->dl_cb_fattr.ncf_file_modified = true;
 	}
 out_unlock:
 	inode_unlock(inode);
@@ -10962,10 +11063,12 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
@@ -11002,13 +11105,15 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
@@ -11018,9 +11123,9 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
@@ -11037,12 +11142,12 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
+		ncf->ncf_cur_fsize = cb->size;
 		*pdp = dp;
 		return nfs_ok;
 	}
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 0025f34e5224..aae64a166c34 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -122,6 +122,8 @@ struct nfsd4_callback {
 struct nfsd4_callback_ops {
 	bool (*prepare)(struct nfsd4_callback *cb);
 	int (*done)(struct nfsd4_callback *cb, struct rpc_task *task);
+	/* called before RUNNING is cleared; must not sleep */
+	void (*finalize)(struct nfsd4_callback *cb);
 	void (*release)(struct nfsd4_callback *cb);
 	uint32_t opcode;
 };
@@ -201,17 +203,38 @@ struct nfs4_cpntf_state {
  */
 #define NFSD_COPY_INITIAL_TTL 10
 
+/* A complete CB_GETATTR result, published under fi_lock */
+struct nfsd4_deleg_cb_sample {
+	u64			seq;		/* issue sequence of its callback */
+	u64			change;
+	u64			size;
+	struct timespec64	atime;
+	struct timespec64	mtime;
+	u32			requested[3];	/* bitmap the callback encoded */
+	u32			present[3];	/* bitmap the reply returned */
+	int			status;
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
 	u64 ncf_initial_cinfo;
 	u64 ncf_cur_fsize;

-- 
2.56.1

