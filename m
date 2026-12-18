Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598713;
	b=5IFzEty0zQcC40dnebO2KQwXWm2uKAHyQYSd6XxtiTK4Az6+eTglCgHgiSMxukwzXFVo
	 Nu0dEgOz8ZynwldZ+DPwj+9xq+f/BWtjfV8wT/lzejuBCGfDC08l5jQ/y0vpYpxmE6nbD
	 XQ+ytDZCy3FdpEfrsoAUWYh18a3XtF9vGy4FOLPmRcxdDrE2oVL7H2EtpRgDAqmMS1+ah
	 h1iWwm8EeqkHFhk6CaOZcPmmEZpKq1XAggcMmVPJTDaqG/oy9msMnxP+SndVPW0OUyVhH
	 ChgoW6Q1SNNiW3/oFnow59Z2HtMbzcq8Xrkpz8qU4YGt9pbPDmWm3qBwisyckO1pjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598713;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o7ErjMEEjvfPoA8cR+Rx0ICOb5lV7PPCnHGeCdrEXwo=;
	b=Z/kyrr9uppkObucQMM3knlbLbpdDKbVlF/U0UBx905OLnLFnerpokX3LU/Hl2GzEl0lM
	 ycjxPATwYzqjqaZGB8VCiE5tJKx6qxJ8IsrE1H2HRdRzLrtbn3xHeVjumDgzBJ2Yr7k6+
	 WYbStz5gXr18R0GPbfm6004YiFdfbkQZadgp+i3hKMPiuUN8ZGBhwPbvyhkvc7PHR6eWh
	 CkP91QLqLCqUKfpBkfqBAqCaoXaIWIfA3WxtWxL8RKMya0Q3AA85dAG2XEK1XUy1qaM+i
	 G62+6XJ7wDwk6wK8rNS0eiq3cvHTTYENDHfNge1APawsfrEQwZxHuUhRy+oJZzpoysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWUhwWKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5101E606A332;
	Fri, 18 Dec 2026 12:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWUhwWKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A46D1F000D9;
	Fri, 18 Dec 2026 12:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598713;
	bh=o7ErjMEEjvfPoA8cR+Rx0ICOb5lV7PPCnHGeCdrEXwo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WWUhwWKJ0EnMF9gHRsb6ppl8mpCaR7vvw4izNNa/ztxzSC6l5TO9mikGMS97KE+A8
	 GVuTYwm/6vwntqBfwjkQnq3mrTdqWmtpgIJWxB5+z+GI9KSEg0igPL+xa3ZD5E/uAo
	 mPSsEripyO06C8n6iXZGb6W0sQwW2ED9qoft8UA3jkIHYvKMQHSFonjYlWxqYJJtem
	 sszkY8R1YoKv7bRsVgt3iBzH685pLBPw63gcs2bnuGajx8YmbUaG22KYS+3QzGJyxO
	 gmoNu+VhattdzU1m1xhjQNpboAfd0nTnFRdspQDV3BHm6l2McRnGdnOEqBAtJI+2tv
	 p30MlCtc0Uplg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:13 -0500
Subject: [PATCH v4 08/13] nfsd: order the dl_written test after clearing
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
Message-Id: <20261218-delegts-wt-v4-8-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15575; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=nYSpggNWg2BoofDXxTrCwy5YFPFCCHCu8MMUo+fIJCg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3v94S1Yb5gOuKZJYsPf4i8Q5/NVR//tDDzo
 F5WR3iFGiqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7wAKCRAADmhBGVaC
 FWAvD/4maipBWjfOXvFMSDqRQ1UQaaC2MGGYjVJctJxL3FQs2aY8eLqY3xmEJHiectK+L34eRt5
 USXGyQ8XjRd+solpb01KpWSKVyJNAtdJhrl4WurbdCGEKM4D1gmvuLjjN9RMJ2gAiGnNfhko1Sq
 h4B7+qk5PsbIQSUt6uJTLHgoIS7W6r2CmWep92HrakpHL+PJ7f5RQ0RALMESqcf5g0pYBME28Gz
 zXbBsLSZhvnYl0Wqcw1y/+huvJ8zfrJ9zM8Sfxyk2X0ANY/CWl9lUjnj1UsjW4C1iZ6lRqR/JCR
 RZrPTl4xNW5DljNE8Qp79ervx5q6ud+bf62svXiuDSYkoXiPiN611qL23wmnOqhqDCULfNesdU4
 IWS23FFYWzVA5UxMyuy6UfzBP9w7hy9HTK0k+5XvcfrIkT8YetVxKdMxkGct/3nLruNoxS2+h+X
 D69WFR3fK99XWQCUSMTWQBjoJIjypD15CQ+2pmMbqD7HhOY8Y4ShzjPqvUaBqaS9N6vcGWwy/n/
 ytm297hMHuzADg24C4eNEPdWvedgWG75qtAPnbpn9U0efM33ddF2H9uQ1Ewz3OsDvpAx+rNyiVg
 ANT/h+XGk61vDsHOT06FcbardEY7Mxx5VaHubtdgiUTXVQ4RP61y4nNlNT8VfJARvyj2yiisMr5
 Be3iDhUKcenSsrw==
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
it. The grant adds the lease before it sets FMODE_NOCMTIME, so test it
again after writing, and mark the delegation if it is set now, even if
the WRITE marked one before: that one can have been returned and another
granted on the same file. Finalizing can test dl_written before this
second mark, so if FMODE_NOCMTIME has been cleared by then, the WRITE
sets the times itself. Test it under flc_lock: while the lease just
marked is listed, no other delegation can be granted on the file and set
FMODE_NOCMTIME again in between. A WRITE with no data changes nothing
and marks nothing. Put a full barrier between the store and the load on
both sides. Don't store dl_written when it's already set, so that
concurrent writes don't keep dirtying the delegation. A delegation both
granted and returned during one WRITE, between its two tests of
FMODE_NOCMTIME, can still leave the times unset; that takes a holder
returning a delegation with its own WRITE outstanding.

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
 fs/nfsd/nfs4proc.c  | 82 ++++++++++++++++++++++++++++++++++++++++++++---------
 fs/nfsd/nfs4state.c | 81 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h     |  5 ++++
 3 files changed, 155 insertions(+), 13 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 55bd499bd377..67c2d50df319 100644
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
@@ -1570,6 +1572,39 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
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
+ * before the operation looks, and the operation sets them.
+ */
+static void nfsd4_data_change_begin(struct nfsd_file *nf)
+{
+	if (READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME)
+		nfsd4_deleg_file_written(nf->nf_file);
+}
+
+/*
+ * After the data change, mark again whenever FMODE_NOCMTIME is set: a
+ * delegation granted during the change can have set it after the
+ * operation looked, and kept the change from setting the times, and the
+ * delegation marked before can have been returned and another granted on
+ * the same file. Finalizing that delegation can test the mark before this
+ * sets it, so if FMODE_NOCMTIME has been cleared since, set the times
+ * here.
+ */
+static void nfsd4_data_change_end(struct nfsd_file *nf)
+{
+	struct file *f = nf->nf_file;
+
+	if (!(READ_ONCE(f->f_mode) & FMODE_NOCMTIME))
+		return;
+	if (nfsd4_deleg_file_written(f))
+		nfsd_update_cmtime_attr(f, 0);
+}
 
 static __be32
 nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
@@ -1577,7 +1612,6 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 {
 	struct nfsd4_write *write = &u->write;
 	stateid_t *stateid = &write->wr_stateid;
-	struct nfs4_stid *stid = NULL;
 	struct nfsd_file *nf = NULL;
 	__be32 status = nfs_ok;
 	unsigned long cnt;
@@ -1590,20 +1624,21 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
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
+	if (write->wr_buflen)
+		nfsd4_data_change_begin(nf);
 
 	write->wr_how_written = write->wr_stable_how;
 	status = nfsd_vfs_write(rqstp, &cstate->current_fh, nf,
 				write->wr_offset, &write->wr_payload,
 				&cnt, nfsd4_iocb_flags(write->wr_how_written),
 				(__be32 *)write->wr_verifier.data);
+	if (write->wr_buflen)
+		nfsd4_data_change_end(nf);
 	nfsd_file_put(nf);
 
 	write->wr_bytes_written = cnt;
@@ -1673,6 +1708,19 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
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
@@ -1680,6 +1728,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	struct nfsd4_clone *clone = &u->clone;
 	struct nfsd_file *src, *dst;
 	bool sync_failed = false;
+	bool nocmtime;
 	errseq_t since;
 	__be32 status;
 	int host_err;
@@ -1689,6 +1738,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	if (status)
 		goto out;
 
+	nocmtime = nfsd4_file_nocmtime(dst);
 	host_err = nfsd_clone_file_range(src->nf_file, clone->cl_src_pos,
 					 dst->nf_file, clone->cl_dst_pos,
 					 clone->cl_count, &since);
@@ -1711,7 +1761,8 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	}
 	status = nfserrno(host_err);
 
-	if (!status && (READ_ONCE(dst->nf_file->f_mode) & FMODE_NOCMTIME) != 0)
+	/* A failed CLONE may have remapped part of the range */
+	if (nocmtime || nfsd4_file_nocmtime(dst))
 		nfsd_update_cmtime_attr(dst->nf_file, 0);
 
 	nfsd_file_put(dst);
@@ -2531,7 +2582,9 @@ static int nfsd4_do_async_copy(void *data)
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
@@ -2612,8 +2665,7 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		 * the callback stateid zeroed.
 		 */
 		dup_copy_fields(copy, &async_copy->cp_copy);
-		if ((READ_ONCE(copy->nf_dst->nf_file->f_mode) &
-			       FMODE_NOCMTIME) != 0)
+		if (nfsd4_file_nocmtime(copy->nf_dst))
 			async_copy->cp_copy.attr_update = true;
 		memcpy(async_copy->cp_cb_offload.co_referring_sessionid.data,
 		       cstate->session->se_sessionid.data,
@@ -2643,11 +2695,12 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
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
@@ -2824,10 +2877,13 @@ nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	if (status != nfs_ok)
 		return status;
 
+	/* ALLOCATE and DEALLOCATE change the file, as a WRITE does */
+	nfsd4_data_change_begin(nf);
 	status = nfsd4_vfs_fallocate(rqstp, &cstate->current_fh, nf->nf_file,
 				     fallocate->falloc_offset,
 				     fallocate->falloc_length,
 				     flags);
+	nfsd4_data_change_end(nf);
 	nfsd_file_put(nf);
 	return status;
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index a58f68491d57..40b2908a80c0 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1496,6 +1496,13 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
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
@@ -1531,6 +1538,80 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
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
+ * again after writing if they find it set then: a delegation granted
+ * during the write can set it after the writer looked, and keep the write
+ * from setting the times. The grant adds the lease before it sets
+ * FMODE_NOCMTIME. If FMODE_NOCMTIME is clear after the mark, finalizing
+ * may have missed it, and a writer that has written sets the times
+ * itself. Test it under flc_lock: while the lease marked is listed, no
+ * other delegation can be granted on the file and set FMODE_NOCMTIME
+ * again.
+ *
+ * Look for the delegation through its lease, not through fi_delegations.
+ * Unhashing takes a delegation off fi_delegations before
+ * nfsd4_finalize_deleg_timestamps() clears FMODE_NOCMTIME, but the lease
+ * is only removed after that, so a write through @f finds the delegation
+ * for as long as the write can find FMODE_NOCMTIME set.
+ *
+ * Return: true if FMODE_NOCMTIME was clear after the mark.
+ */
+bool nfsd4_deleg_file_written(struct file *f)
+{
+	struct file_lock_context *ctx;
+	struct file_lease *fl;
+	bool cleared;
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
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		for_each_file_lock(fl, &ctx->flc_lease) {
+			struct nfs4_delegation *dp = fl->c.flc_owner;
+
+			if (fl->fl_lmops != &nfsd_lease_mng_ops ||
+			    fl->c.flc_file != f)
+				continue;
+			/*
+			 * A write delegation's lease is the only nfsd lease
+			 * on the file. Don't dirty the delegation on every
+			 * write.
+			 */
+			if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG &&
+			    !READ_ONCE(dp->dl_written))
+				WRITE_ONCE(dp->dl_written, true);
+			break;
+		}
+	}
+	/*
+	 * Order the mark before testing FMODE_NOCMTIME, here and in the
+	 * write. Pairs with the smp_mb() in
+	 * nfsd4_finalize_deleg_timestamps().
+	 */
+	smp_mb();
+	cleared = !(READ_ONCE(f->f_mode) & FMODE_NOCMTIME);
+	if (ctx)
+		spin_unlock(&ctx->flc_lock);
+	return cleared;
+}
+
 static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp,
 				    enum nfsd4_freeze freeze)
 {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 746ad0e1e740..a0e4ba8e785d 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1006,6 +1006,7 @@ int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb,
 void nfsd4_stop_copies(struct net *net, struct list_head *to_stop);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
+bool nfsd4_deleg_file_written(struct file *f);
 #else
 static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1033,6 +1034,10 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 static inline void nfsd_net_cb_shutdown(struct nfsd_net *nn)
 {
 }
+static inline bool nfsd4_deleg_file_written(struct file *f)
+{
+	return false;
+}
 #endif
 
 /* grace period management */

-- 
2.56.1

