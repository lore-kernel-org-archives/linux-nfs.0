Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514032;
	b=vYZuzuvUAZpQDPWec95Ccr1ZWA3T/WLma7EwEwUsKlvWcBSBpwA8SmS4hUj1hPv5S0Dv
	 BA04+g1jav2OqRt650qxNbBdtYqabGQV74WN7AsCZCW1EjDK0Da79rmB0cEU6Zvl3sBXj
	 8s9VngZoPc3g6M/pA13f1PhNVtJD8mwbXiEunPW5Y8SvUY6Y4jfwhFcPrPiWaiwEvcJiX
	 k/7O3mHEQWOcgjncSpWqj0avlWu3o/33p/zGddiZrPiHk+tldAyAMZ8LU+Y/ZgY1df7H5
	 9Ppc/YSbUOP10hk2yqLtaOcbCZojM6MJzAyYsT+eZyGXscSs8kXhlSRDMqLFX2r4AAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514032;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GJKtgiLKEgLbiEyoxWfboqRM/yVN4n6nytKm15R5NxA=;
	b=TdQYnS03jFtWO53+8RrN4pHMZ0KOnqKL151LpSFH2vQG7BfyHi9Hu4TWv1a+TUH3pAyt
	 Lb91bC9G+r27yzgJ5IayWCwljFheGoWht8QcCEbrgmBF9bUV5KkRWDDpU7vTJj1FrM4Gz
	 ucObJO9RM3yJ7V9IPHYIyc+jsPp35aAe9Bonqr1InWmyp+SMuE2jLbmOdW07dQ76zD8CZ
	 URdvPl7AcSyFkqxC4daYLeSiRVZaQS6U28eHgPLA5ZVN/fKfIRHpOtVlt18qiPiYt/cKW
	 IhmBvsQOtK6OdjICSfVny5r/hVvvkp7N6h1RlgncYQlO1zag6r4uF81yuUnUk2baA0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opP8izXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AC1606A687;
	Thu, 17 Dec 2026 13:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opP8izXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36D11F01567;
	Thu, 17 Dec 2026 13:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514032;
	bh=GJKtgiLKEgLbiEyoxWfboqRM/yVN4n6nytKm15R5NxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=opP8izXkW4lBwg1fM+F2UnaNlzQz8B/EdUGaKgl1CGCPPYS9J+9f041aic0NnVMW/
	 gKTZKFOlrAleAG6Blgflooaq8U0NrScEj06rXB3E4yB6NOCPVhb5y6O3OLGSZWoR9Y
	 mU0NEp8hGmCf7gLf29RW6H9xufuY2V1Yd1F9zHdcNYe9JumshzwBR85ExDeYIfcfer
	 UhX/ULWJ+RXnWyHVceYcwy4hAn+50/oxWDZYxHFde+Zyx5VDUJ8oRkkh1h3ntIdQqd
	 Tr22Er+xTDvT3YEUcQ3pJjiado0iuAiXlMDELJKZ1FO3WTMP9yK9VI+h0P5hnuNbhS
	 3/N/z00P9+jag==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:26:47 -0500
Subject: [PATCH v2 3/8] nfsd: order the dl_written test after clearing
 FMODE_NOCMTIME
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
Message-Id: <20261217-delegts-wt-v2-3-6806816116be@kernel.org>
References: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
In-Reply-To: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=14592; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=YWUn8Hun1se7qMj4E9edJmFxYlHYH3Y8ulP+zyFYwOI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+MqMNDo3piQeMDdpsZhXzFrIc5MfPrjbcKjB
 iV/88IW09+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPjKgAKCRAADmhBGVaC
 FTdVEACvD2GIagEO5Cum1GZkqRptIgeYN+RiEfE4ZmNuef7YEDR2jGsY29DcsUMObRHeUVgEe6C
 VRy90LSRC5yr8buhRD0koqH1UGHsh3C+Tk8xS4h9XaVaLZaBWXzYc3sl7U6uw5NlhoDpT0I3A82
 Vyqponj9wdhUjKVPTrUYzzKefHjB433ZCeqjaUen05ShfgRzNKN3f4qVJ71HYkgfqeU6HPI5USS
 G7t/HDVGGgc6vSGYVN5zyQX1+yr99wDkcvrgdqxAyjJjG/sFURRhpnS5KkMW3Unh4pwcBt6Y+pK
 W2jmHgvG51kv9JAiVFrBp3H1VsQW/woTJZ+QSiSeeJysl7qlMYPOdY4R9vE+aOXs3H+4Qil0yPz
 Zcsy/gSG851P3AjLAzV5lHku4r2gAHViYOA7tTXSrM3r+69yLd+amW7c9ECN34LpK+q0x1/FEZX
 sKw2X35zjBbWQSNa84G9JYaIHiSnLvKkiYiPIOVA7R0L5vc4jhfviw1VNX6iTpCcJVbJQHJMxpc
 dP7HpaaPiXdIZ71K/tr/Acj8sjTrwt++SlUMaDde0Z1c5KoFkzrf0YPU4JIjpgGFfRzWxJXG3vy
 yVkK1kIDrCsTuaWoawwcxoepa1tIogXItJ6OGflfd7JG7MN4uMjPlnr8tdK6oMtgzZjsqnlXbXr
 VpMrwHsgRmuaJ+Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfsd4_finalize_deleg_timestamps() clears FMODE_NOCMTIME and then tests
dl_written to decide whether to stamp the times. A WRITE under the
delegation marks it written and then lets the VFS test FMODE_NOCMTIME.
Three things let both sides skip the times, leaving them stale after a
write:

Each side stores and then loads the other side's variable, and the
f_lock and fi_lock critical sections around the stores only order them
as releases. A store followed by a load can be reordered, so the WRITE
can find FMODE_NOCMTIME still set while finalize finds dl_written still
false.

nfsd4_write() finds the delegation to mark on fi_delegations. Unhashing
takes the delegation off that list before __destroy_unhashed_deleg()
finalizes it, so a WRITE that already has the file from
nfs4_preprocess_stateid_op() and marks in between finds no delegation,
then finds FMODE_NOCMTIME still set.

A delegation can also be granted during a WRITE, after the WRITE found
FMODE_NOCMTIME clear and didn't mark anything, and then keep it from
setting the times.

Mark the delegation through its lease instead. Add
nfsd4_deleg_file_written(), which marks the WRITE_ATTRS_DELEG delegation
whose lease is on the file being written, and call it from nfsd4_write()
when that file has FMODE_NOCMTIME set. The lease is only removed after
finalizing, so a WRITE that started under the delegation always finds
it. The grant adds the lease before it sets FMODE_NOCMTIME, so when the
WRITE found FMODE_NOCMTIME clear, test it again after writing, and mark
the delegation if it is set now. A WRITE with no data changes nothing
and marks nothing. Put a full barrier between the store and the load on
both sides. Don't store dl_written when it's already set, so that
concurrent writes don't keep dirtying the delegation.

ALLOCATE and DEALLOCATE change the file's data as a WRITE does, but
don't mark the delegation at all. The delegation's file is one of the
open stateids' files, so they can go through it with FMODE_NOCMTIME set,
and the times are left stale after DELEGRETURN. Mark both as a WRITE is
marked, before they change the data and whatever the outcome, with
nfsd4_data_change_begin() and nfsd4_data_change_end(), which
nfsd4_write() now uses too. Only LAYOUTCOMMIT still marks the delegation
through fi_delegations.

CLONE and COPY stamp the destination's times themselves when they find
FMODE_NOCMTIME set after the data change, but a DELEGRETURN or
revocation that clears it during the change leaves the times stale too.
Marking the delegation for them would make DELEGRETURN replace the times
they stamped with the current time, so stamp instead if FMODE_NOCMTIME
was set before the change or is set after it. A failed CLONE may have
remapped part of the range, so it stamps after a failure too. A COPY
already stamps whenever it copied anything.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 74 +++++++++++++++++++++++++++++++++++++++++++----------
 fs/nfsd/nfs4state.c | 68 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h     |  4 +++
 3 files changed, 133 insertions(+), 13 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 64d350742776..72a16f069c66 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1558,6 +1558,8 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	return status;
 }
 
+#ifdef CONFIG_NFSD_PNFS
+/* LAYOUTCOMMIT marks the delegation through fi_delegations */
 static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 {
 	spin_lock(&fi->fi_lock);
@@ -1570,6 +1572,30 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 	}
 	spin_unlock(&fi->fi_lock);
 }
+#endif
+
+/*
+ * An operation that changes the data of @nf's file, found with
+ * FMODE_NOCMTIME set, marks the timestamp delegation whose file it is
+ * before it changes the data. A racing DELEGRETURN or revocation then
+ * either finds the mark and sets the times, or clears FMODE_NOCMTIME
+ * before the operation looks, and the operation sets them. Returns
+ * whether it marked, for nfsd4_data_change_end().
+ */
+static bool nfsd4_data_change_begin(struct nfsd_file *nf)
+{
+	if (!(READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME))
+		return false;
+	nfsd4_deleg_file_written(nf->nf_file);
+	return true;
+}
+
+/* A delegation granted during the operation can have kept the times */
+static void nfsd4_data_change_end(struct nfsd_file *nf, bool marked)
+{
+	if (!marked && (READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME))
+		nfsd4_deleg_file_written(nf->nf_file);
+}
 
 static __be32
 nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
@@ -1577,10 +1603,10 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 {
 	struct nfsd4_write *write = &u->write;
 	stateid_t *stateid = &write->wr_stateid;
-	struct nfs4_stid *stid = NULL;
 	struct nfsd_file *nf = NULL;
 	__be32 status = nfs_ok;
 	unsigned long cnt;
+	bool marked;
 
 	if (write->wr_offset > (u64)OFFSET_MAX ||
 	    write->wr_offset + write->wr_buflen > (u64)OFFSET_MAX)
@@ -1590,20 +1616,20 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	trace_nfsd_write_start(rqstp, &cstate->current_fh,
 			       write->wr_offset, cnt);
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
-						stateid, WR_STATE, &nf, &stid);
+						stateid, WR_STATE, &nf, NULL);
 	if (status)
 		return status;
 
-	if (stid) {
-		nfsd4_file_mark_deleg_written(stid->sc_file);
-		nfs4_put_stid(stid);
-	}
+	/* A WRITE with no data changes nothing */
+	marked = write->wr_buflen && nfsd4_data_change_begin(nf);
 
 	write->wr_how_written = write->wr_stable_how;
 	status = nfsd_vfs_write(rqstp, &cstate->current_fh, nf,
 				write->wr_offset, &write->wr_payload,
 				&cnt, nfsd4_iocb_flags(write->wr_how_written),
 				(__be32 *)write->wr_verifier.data);
+	if (write->wr_buflen)
+		nfsd4_data_change_end(nf, marked);
 	nfsd_file_put(nf);
 
 	write->wr_bytes_written = cnt;
@@ -1673,6 +1699,19 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	goto out;
 }
 
+/*
+ * NFSD stamps the destination's times for a CLONE or COPY itself, even
+ * under a timestamp delegation, as the holder can't know them. While
+ * FMODE_NOCMTIME is set the data change doesn't stamp them. A DELEGRETURN
+ * or revocation can clear it during the change, and a grant can set it
+ * after the change looked, so the caller stamps if this finds it set
+ * either before or after the change.
+ */
+static bool nfsd4_file_nocmtime(struct nfsd_file *nf)
+{
+	return READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME;
+}
+
 static __be32
 nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		union nfsd4_op_u *u)
@@ -1680,6 +1719,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	struct nfsd4_clone *clone = &u->clone;
 	struct nfsd_file *src, *dst;
 	bool sync_failed = false;
+	bool nocmtime;
 	errseq_t since;
 	__be32 status;
 	int host_err;
@@ -1689,6 +1729,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	if (status)
 		goto out;
 
+	nocmtime = nfsd4_file_nocmtime(dst);
 	host_err = nfsd_clone_file_range(src->nf_file, clone->cl_src_pos,
 					 dst->nf_file, clone->cl_dst_pos,
 					 clone->cl_count, &since);
@@ -1711,7 +1752,8 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	}
 	status = nfserrno(host_err);
 
-	if (!status && (READ_ONCE(dst->nf_file->f_mode) & FMODE_NOCMTIME) != 0)
+	/* A failed CLONE may have remapped part of the range */
+	if (nocmtime || nfsd4_file_nocmtime(dst))
 		nfsd_update_cmtime_attr(dst->nf_file, 0);
 
 	nfsd_file_put(dst);
@@ -2504,7 +2546,9 @@ static int nfsd4_do_async_copy(void *data)
 	set_bit(NFSD4_COPY_F_COMPLETED, &copy->cp_flags);
 	trace_nfsd_copy_async_done(async->cp_stid.sc_client, copy);
 	atomic_dec(&copy->cp_nn->pending_async_copies);
-	if (copy->cp_res.wr_bytes_written > 0 && copy->attr_update)
+	/* attr_update notes FMODE_NOCMTIME set before the copy */
+	if (copy->cp_res.wr_bytes_written > 0 &&
+	    (copy->attr_update || nfsd4_file_nocmtime(copy->nf_dst)))
 		nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
 	nfsd4_send_cb_offload(async);
 	/* Drop the kthread's reference (taken in nfsd4_copy()); copy may be freed after this. */
@@ -2585,8 +2629,7 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		 * the callback stateid zeroed.
 		 */
 		dup_copy_fields(copy, &async_copy->cp_copy);
-		if ((READ_ONCE(copy->nf_dst->nf_file->f_mode) &
-			       FMODE_NOCMTIME) != 0)
+		if (nfsd4_file_nocmtime(copy->nf_dst))
 			async_copy->cp_copy.attr_update = true;
 		memcpy(async_copy->cp_cb_offload.co_referring_sessionid.data,
 		       cstate->session->se_sessionid.data,
@@ -2616,11 +2659,12 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		spin_unlock(&async_copy->cp_copy.cp_clp->async_lock);
 		status = nfs_ok;
 	} else {
+		bool nocmtime = nfsd4_file_nocmtime(copy->nf_dst);
+
 		status = nfsd4_do_copy(copy, copy->nf_src->nf_file,
 				       copy->nf_dst->nf_file, true);
-		if ((READ_ONCE(copy->nf_dst->nf_file->f_mode) &
-			       FMODE_NOCMTIME) != 0 &&
-				copy->cp_res.wr_bytes_written > 0)
+		if (copy->cp_res.wr_bytes_written > 0 &&
+		    (nocmtime || nfsd4_file_nocmtime(copy->nf_dst)))
 			nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
 	}
 out:
@@ -2790,6 +2834,7 @@ nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 {
 	__be32 status;
 	struct nfsd_file *nf;
+	bool marked;
 
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
 					    &fallocate->falloc_stateid,
@@ -2797,10 +2842,13 @@ nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	if (status != nfs_ok)
 		return status;
 
+	/* ALLOCATE and DEALLOCATE change the file, as a WRITE does */
+	marked = nfsd4_data_change_begin(nf);
 	status = nfsd4_vfs_fallocate(rqstp, &cstate->current_fh, nf->nf_file,
 				     fallocate->falloc_offset,
 				     fallocate->falloc_length,
 				     flags);
+	nfsd4_data_change_end(nf, marked);
 	nfsd_file_put(nf);
 	return status;
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 734fa51a3eae..71a99974442c 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1495,6 +1495,13 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	f->f_mode &= ~FMODE_NOCMTIME;
 	spin_unlock(&f->f_lock);
 
+	/*
+	 * A write in progress either finds FMODE_NOCMTIME clear and sets
+	 * the times itself, or marked the delegation written before it
+	 * looked. Pairs with the smp_mb() in nfsd4_deleg_file_written().
+	 */
+	smp_mb();
+
 	/* was it never written? */
 	if (!dp->dl_written)
 		return;
@@ -1530,6 +1537,67 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 		file_end_write(f);
 }
 
+/**
+ * nfsd4_deleg_file_written - mark the delegation of a file being written
+ * @f: file being written, found with FMODE_NOCMTIME set
+ *
+ * nfsd sets FMODE_NOCMTIME on the file of a delegation with delegated
+ * timestamps, so writes through it don't set the times. When such a
+ * delegation is revoked, or returned without the times,
+ * nfsd4_finalize_deleg_timestamps() sets them if the delegation was
+ * written. Mark the delegation whose lease is on @f.
+ *
+ * Writers call this before writing if they find FMODE_NOCMTIME set, and
+ * otherwise test it again after writing: a delegation granted during the
+ * write can set it after the writer looked, and keep the write from
+ * setting the times. The grant adds the lease before it sets
+ * FMODE_NOCMTIME.
+ *
+ * Look for the delegation through its lease, not through fi_delegations.
+ * Unhashing takes a delegation off fi_delegations before
+ * nfsd4_finalize_deleg_timestamps() clears FMODE_NOCMTIME, but the lease
+ * is only removed after that, so a write through @f finds the delegation
+ * for as long as the write can find FMODE_NOCMTIME set.
+ */
+void nfsd4_deleg_file_written(struct file *f)
+{
+	struct file_lock_context *ctx;
+	struct file_lease *fl;
+
+	/*
+	 * Order the caller's FMODE_NOCMTIME test before looking for the
+	 * lock context. The grant can be what added the context, and a
+	 * control dependency doesn't order one load after another. Pairs
+	 * with the smp_mb() in generic_add_lease(), which the grant runs
+	 * before it sets FMODE_NOCMTIME.
+	 */
+	smp_rmb();
+	ctx = locks_inode_context(file_inode(f));
+	if (!ctx)
+		return;
+	spin_lock(&ctx->flc_lock);
+	for_each_file_lock(fl, &ctx->flc_lease) {
+		struct nfs4_delegation *dp = fl->c.flc_owner;
+
+		if (fl->fl_lmops != &nfsd_lease_mng_ops || fl->c.flc_file != f)
+			continue;
+		/*
+		 * A write delegation's lease is the only nfsd lease on the
+		 * file. Don't dirty the delegation on every write.
+		 */
+		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG &&
+		    !READ_ONCE(dp->dl_written))
+			WRITE_ONCE(dp->dl_written, true);
+		break;
+	}
+	spin_unlock(&ctx->flc_lock);
+	/*
+	 * Order the mark before the write tests FMODE_NOCMTIME. Pairs with
+	 * the smp_mb() in nfsd4_finalize_deleg_timestamps().
+	 */
+	smp_mb();
+}
+
 static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp,
 				    enum nfsd4_freeze freeze)
 {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 26502c0920af..3048dedca028 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1004,6 +1004,7 @@ int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
+void nfsd4_deleg_file_written(struct file *f);
 #else
 static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1025,6 +1026,9 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 static inline void nfsd_net_cb_shutdown(struct nfsd_net *nn)
 {
 }
+static inline void nfsd4_deleg_file_written(struct file *f)
+{
+}
 #endif
 
 /* grace period management */

-- 
2.56.1

