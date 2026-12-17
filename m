Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514036;
	b=02MLplA55fo0DEqeMCWHhfRFRHM8rKcUtHK+AuQJL7RR8uk61ciku4CB0wX/5GmnI55l
	 oETEOacnNXRRYAilmA7g9z0d63NmfUs3CVBtBI3Os1lzqXC0jg5jDZtKDSf0PbEF44MDF
	 WBtFcxgHwsHDBm0fPC4Bk08/oMlY5gFnFzcvZ5nTVviKxR9V5fxCRmwfNS4u+ST27OmBs
	 Nd9Ty/nU6mDSaJ73L14BtW/ufZ/ROO4FprfmAVYWFlbfJ6QX7WFLlYhr0FP+eCzYtY0iT
	 72tt64F2WcvdN8qZM4j3Py8qpvSwDttBr4nYqCtHl7W/swXwPRAY0ab3O5zPpprYHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514036;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+GZ08wbAalM/fTL9SKnyBWw/EpMMezLqJb5oLitV/HA=;
	b=dOSN7FCqoFT/wOVMtvn1uVzFD7XqKtiwxyI/i5n7/2OoglRlRnduP205AyoArwaa1IU8
	 ZXebR9NWKI6xA6ZDgYl4Px35vToNQNaayuQBUur73TeEi3piFm9Zfz7FTbLH0B/3+ZuLT
	 yAG9V3nQVN0+ZxPJFASH8EwQ08uGa8/3yVhkk8HMhILxvrDLHcWICprt4pZr9hphK1Suk
	 4WU93n3OakVdfzhK/FYSA6ZuQxNBwTOqJQq86dvZ9s14xvo0Q2NyI+g6CuXmIgy+gqnNf
	 YZ4jUCkeVwiZDfmMiscmIJE/Z9UuQxdWwW/aN5DH7OOVaQ+zOt9IWW7tHrflR1yDPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pn/jIOsP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F88B606A689;
	Thu, 17 Dec 2026 13:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn/jIOsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF5D1F01571;
	Thu, 17 Dec 2026 13:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514036;
	bh=+GZ08wbAalM/fTL9SKnyBWw/EpMMezLqJb5oLitV/HA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pn/jIOsPND3CZ3D+n1wiqtioLBR1bTo4ZBKbVgv7V7CQpyTZDcZTwxjxZnGoMKHaC
	 jm/bHpJQafdsCeTR8HRJ822QQTRUIKqT4oE1NN+bgJRiqTC0LoVHSENqHi9du2v9Gb
	 P3NxuCHZwtw38mKGP+XKlzCEupMWR0YAC6BcTE0J4Y1anRGmwHuQ8PZEJj30Qn1pCF
	 IcQ8o2kVc+GXAk1oDQ8oMgzmIPnm4nmPE0hXLe8M0geFFFbhYLV+ajj/AxLRr3MHI6
	 9BQuxaPsdlUsyhT9aHNtpa4tqUi3/9+v7Hevzyp/ZO5HibPGKj8tuGQ4WkXLBGKekZ
	 geEF32d8PnmFA==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:26:51 -0500
Subject: [PATCH v2 7/8] nfsd: count a timestamp delegation the holder wrote
 through as modified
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
Message-Id: <20261217-delegts-wt-v2-7-6806816116be@kernel.org>
References: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
In-Reply-To: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8827; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Qr87Xom8slt4tXwopAGgHyqhLjZnQNhHjsPgkMqMSwk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+Ms7EmE6vmkVBs+LJR5U1NHQnaM+82Y8M3Yh
 z5NiIBLZo6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPjLAAKCRAADmhBGVaC
 Fdk/D/4yOdv8mIfQrZ7B/oiRr6EzJxZDaR0TgHaTsKos37Q4cX61tyTbrTyWqHd+8nQKCUs3G40
 n7BIYODRwqLZgGCH6k0rL17jPQQR/PUMDsBOPXtLJxj9lQYGxP0iJy2WJOrcgaN9hxbjmPfOHBl
 wCBbYftxiEScMTlXDEpeWy7oroetzYvM/i2tNQN4zCW3NgEyLxSnV+jxxwmt78GI6wLq0gy6MzJ
 FBwGw2TuLRmUEI9w7yRvoh1Fj0Fy5mDk22/r6JaXv210drqtWMQhKlO2JLmOJxIzkfNENBrmLl5
 JnsKHj9ojXNhAnSFN5RVl1cpfXUraXwNlxqluLXA2HbeowwV/mpYEtVFTymBaJwifSGtovOcqam
 uNQMatks4+CZoffDt91LR2ZkKGwLHeHtacqi7Wq6He2OH90fQKat2+88tPQgSs0uoIf4SrHBY6m
 BTOEZy+6TFxuPFDdImA+1YIRC5lXRcLUtT/WYkskW7dVz+rJljJ2Bsr2Nq3RxYWY+w7tQaQDf+U
 vlWjEhrf+mwYAoHCSigMtfsD10CdkeyEyypx+EoTGklQo/5vJ0QVklf050xKg9gMICKHbBTjRrv
 Eh9krzOwc8zpAn0y31kbBai02S4D1jPe76FyaD2cax8TgbKO7YqckAapG+XDL+6eG9DwQOn5bib
 mlzrDVSLk00Afqw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When another client's GETATTR conflicts with a write delegation, NFSD
asks the holder for its change attribute and size with CB_GETATTR. Per
RFC 8881, section 10.4.3, the holder reports a change only while it
holds data the server hasn't seen: the Linux client returns the change
attribute it had at grant, plus one while it has writebacks
outstanding. Data the holder has already written is meant to show in
the server's own change attribute.

Under a timestamp delegation it doesn't. FMODE_NOCMTIME keeps the
holder's WRITEs from moving ctime, and with it the change attribute,
and NFSD reports the change attribute from grant unless a CB_GETATTR
reply showed a different change attribute or size. After the holder
writes and closes a file, which flushes its data, and keeps the
delegation, a same-size overwrite never shows: every CB_GETATTR finds
the holder flushed, and other clients see the change attribute from
grant until the delegation is returned, even as the holder's newer mtime
is applied.

NFSD already notes in dl_written that the holder wrote through a
timestamp delegation, for WRITE, ALLOCATE, DEALLOCATE and LAYOUTCOMMIT.
Count a delegation with dl_written set as modified, so the change
attribute other clients see moves past the one at grant. dl_written is
now read without fi_lock, so annotate its accesses.

CLONE and COPY don't set dl_written, as they stamp the destination's
times themselves, and DELEGRETURN would replace those with the current
time. Stamping moves the inode's change attribute, but not the one other
clients see. So mark the delegation modified directly, through the
destination stateid, once the checks pass and before the data changes,
as one that fails part way may have changed some of the data. The
marking returns early, without fi_lock, when the file has no delegation.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 62 ++++++++++++++++++++++++++++++++++++++++++++++-------
 fs/nfsd/nfs4state.c | 13 ++++++++++-
 2 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 0be61443e4cb..8ec40d0809a1 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1587,12 +1587,38 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 							      struct nfs4_delegation, dl_perfile);
 
 		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+			WRITE_ONCE(dp->dl_written, true);
 	}
 	spin_unlock(&fi->fi_lock);
 }
 #endif
 
+/*
+ * CLONE and COPY stamp the destination's times themselves, which moves its
+ * change attribute, but other clients' GETATTRs report the change
+ * attribute from grant until a timestamp delegation counts as modified.
+ * Mark it so before the data changes: one that fails part way may have
+ * changed some. An unhashed delegation answers no more GETATTRs, so
+ * fi_delegations will do.
+ */
+static void nfsd4_file_mark_deleg_modified(struct nfs4_file *fi)
+{
+	struct nfs4_delegation *dp;
+
+	/*
+	 * A delegation granted after this check isn't the one the caller's
+	 * operation was done under, so it needn't be marked.
+	 */
+	if (list_empty(&fi->fi_delegations))
+		return;
+	spin_lock(&fi->fi_lock);
+	dp = list_first_entry_or_null(&fi->fi_delegations,
+				      struct nfs4_delegation, dl_perfile);
+	if (dp && dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
+		dp->dl_cb_fattr.ncf_file_modified = true;
+	spin_unlock(&fi->fi_lock);
+}
+
 /*
  * An operation that changes the data of @nf's file, found with
  * FMODE_NOCMTIME set, marks the timestamp delegation whose file it is
@@ -1660,7 +1686,8 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 static __be32
 nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		  stateid_t *src_stateid, struct nfsd_file **src,
-		  stateid_t *dst_stateid, struct nfsd_file **dst)
+		  stateid_t *dst_stateid, struct nfsd_file **dst,
+		  struct nfs4_stid **dst_stid)
 {
 	bool crossed;
 	__be32 status;
@@ -1696,7 +1723,7 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	}
 
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
-					    dst_stateid, WR_STATE, dst, NULL);
+					    dst_stateid, WR_STATE, dst, dst_stid);
 	if (status)
 		goto out_put_src;
 
@@ -1712,6 +1739,10 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 out_put_dst:
 	nfsd_file_put(*dst);
 	*dst = NULL;
+	if (dst_stid && *dst_stid) {
+		nfs4_put_stid(*dst_stid);
+		*dst_stid = NULL;
+	}
 out_put_src:
 	nfsd_file_put(*src);
 	*src = NULL;
@@ -1736,6 +1767,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		union nfsd4_op_u *u)
 {
 	struct nfsd4_clone *clone = &u->clone;
+	struct nfs4_stid *dst_stid = NULL;
 	struct nfsd_file *src, *dst;
 	bool sync_failed = false;
 	bool nocmtime;
@@ -1744,10 +1776,14 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	int host_err;
 
 	status = nfsd4_verify_copy(rqstp, cstate, &clone->cl_src_stateid, &src,
-				   &clone->cl_dst_stateid, &dst);
+				   &clone->cl_dst_stateid, &dst, &dst_stid);
 	if (status)
 		goto out;
 
+	if (dst_stid) {
+		nfsd4_file_mark_deleg_modified(dst_stid->sc_file);
+		nfs4_put_stid(dst_stid);
+	}
 	nocmtime = nfsd4_file_nocmtime(dst);
 	host_err = nfsd_clone_file_range(src->nf_file, clone->cl_src_pos,
 					 dst->nf_file, clone->cl_dst_pos,
@@ -2231,18 +2267,21 @@ nfsd4_setup_inter_ssc(struct svc_rqst *rqstp,
 {
 	struct svc_fh *s_fh = NULL;
 	stateid_t *s_stid = &copy->cp_src_stateid;
+	struct nfs4_stid *dst_stid = NULL;
 	__be32 status = nfserr_inval;
 
 	/* Verify the destination stateid and set dst struct file*/
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
 					    &copy->cp_dst_stateid,
-					    WR_STATE, &copy->nf_dst, NULL);
+					    WR_STATE, &copy->nf_dst, &dst_stid);
 	if (status)
 		goto out;
 
 	status = nfsd4_interssc_connect(copy->cp_src, rqstp, &copy->ss_nsui);
 	if (status)
 		goto out;
+	if (dst_stid)
+		nfsd4_file_mark_deleg_modified(dst_stid->sc_file);
 
 	s_fh = &cstate->save_fh;
 
@@ -2254,6 +2293,8 @@ nfsd4_setup_inter_ssc(struct svc_rqst *rqstp,
 
 	status = 0;
 out:
+	if (dst_stid)
+		nfs4_put_stid(dst_stid);
 	return status;
 }
 
@@ -2303,11 +2344,12 @@ nfsd4_setup_intra_ssc(struct svc_rqst *rqstp,
 		      struct nfsd4_compound_state *cstate,
 		      struct nfsd4_copy *copy)
 {
+	struct nfs4_stid *dst_stid = NULL;
 	__be32 status;
 
 	status = nfsd4_verify_copy(rqstp, cstate, &copy->cp_src_stateid,
 				   &copy->nf_src, &copy->cp_dst_stateid,
-				   &copy->nf_dst);
+				   &copy->nf_dst, &dst_stid);
 	if (status)
 		return status;
 
@@ -2318,8 +2360,12 @@ nfsd4_setup_intra_ssc(struct svc_rqst *rqstp,
 	 */
 	if (file_inode(copy->nf_src->nf_file) ==
 	    file_inode(copy->nf_dst->nf_file))
-		return nfserr_inval;
-	return nfs_ok;
+		status = nfserr_inval;
+	else if (dst_stid)
+		nfsd4_file_mark_deleg_modified(dst_stid->sc_file);
+	if (dst_stid)
+		nfs4_put_stid(dst_stid);
+	return status;
 }
 
 static void nfsd4_cb_offload_release(struct nfsd4_callback *cb)
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 91f25f1fce2f..63013becb077 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1503,7 +1503,7 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	smp_mb();
 
 	/* was it never written? */
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */
@@ -11441,11 +11441,22 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
 		status = nfs_ok;
 		goto out_status;
 	}
+	/*
+	 * The holder reports a change only while it holds data the server
+	 * hasn't seen (RFC 8881, section 10.4.3). Data it has written to
+	 * the server must show in the server's own change attribute, but
+	 * under a timestamp delegation FMODE_NOCMTIME keeps that from
+	 * moving, so a timestamp delegation the holder wrote through counts
+	 * as modified too.
+	 */
 	if (!ncf->ncf_file_modified) {
 		if (ncf->ncf_initial_cinfo != cb->change)
 			ncf->ncf_file_modified = true;
 		else if (i_size_read(inode) != cb->size)
 			ncf->ncf_file_modified = true;
+		else if (deleg_attrs_deleg(dp->dl_type) &&
+			 READ_ONCE(dp->dl_written))
+			ncf->ncf_file_modified = true;
 	}
 	/*
 	 * The holder of a timestamp delegation is the authority for atime

-- 
2.56.1

