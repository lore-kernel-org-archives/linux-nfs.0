Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453170;
	b=OPr598SBsN3RPWkk8foAc7rdVss0LsyUDhVg7v3eWhFiG5WeQWolvfgrbh+iFpbe9IgJ
	 zE7XhzSP8dkLzBCu+gfsO8iXapDrLLfYxGa6sP16+I0ML6vqUxPSf0k9o8Y76m9c6gyhZ
	 x2lbTG6YZ/K4F6xsrnN/ekyQbQScmSYmaOTORwFyNz4gNhvaL4iidxXEJvzuGjB9NJtoZ
	 cs5OJ0GIMuFtYtzfeZMtSrSIPsW0X1DjZda8KjQfIF3k5r46Fl5wBR7BPhEkPnbXBekx9
	 3vQ4/7yL+r9V7E53WKUJuVeA9ZHHJqH4pqwpZDBwZ52m6eTeAL3glTXGApCYFyyL1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453170;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qZXTWH3xpM00yYDR3d8R2xMgYLMaVgfBH3kg86ABTT8=;
	b=LjdxGGBlWT+DV0PL2WCbzN2Y/wt7EjPeDxMwBBUxOSrCOH8r+u0nE3+3e3TAQbpJpGGE
	 uf2XvzqBOvjn5QIhYwvqHUBImVy3RUF/M4uEccZtqi0vyF0t7tOfMXa3TKdcOiB1E8JBV
	 VME08drXUqUXOheo3j299xyMefi+LMzP88cQM17AMkj/lSGY0RBGkdobSp9P6vQuW3kR4
	 uDu0dqMFYQFLlrFwbhj3NB8wgpx+S4ypzgp60h+lD3vHRQ9OwPYUdDmuC/IlWtrjiOhoY
	 jDT+xwJ78co3wp1su6TnQ4dt9YtJPyz8Ky9VVt1h55ahxvu0NqC2K+YShKH9fl+Q3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxNfR2J+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EA460A382B;
	Wed, 16 Dec 2026 20:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxNfR2J+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9802F1F0156C;
	Wed, 16 Dec 2026 20:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453170;
	bh=qZXTWH3xpM00yYDR3d8R2xMgYLMaVgfBH3kg86ABTT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VxNfR2J+2k6w6nSCdZHuxo/+qtzSvyZ3HlDIq4D6Xwm7dDHrbef7+eBli64USDWat
	 LNTlK14XWLtu++zh6txiwmqExLnxACGYrzXHg9bop+byGZfCUeypthSJJYB4wr8Spl
	 YsciADORXy60rPsIuhwMQ6p3Vx5uyFZ9wCBGiKs5By0skyNJF859P7NAXupjlzq/jH
	 p9BKwRIpjCq5lc8L7qA07ZFLozBnAJH3VZMZKYQOTRX0xZ989oRDUfulWyzmxP5Ha4
	 gBJIEbJKaJEGJD2uzBPdGOfQ8JaGLflAS8T6ZCvG7y27I5XNAwScQwZFV8QlyLKP5m
	 xr+9aAcebHuFQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 16 Dec 2026 15:32:21 -0500
Subject: [PATCH 6/7] nfsd: count a timestamp delegation the holder wrote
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
Message-Id: <20261216-delegts-wt-v1-6-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
In-Reply-To: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9704; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=QtsH/XIflLNrswiKyEUcqVAsR6BuzHBfVcnkAne7PWE=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVpdKLIKzGYbj0zRPk0pmvui798JHSz0qS4y
 dTnsAyZHKyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1aQAKCRAADmhBGVaC
 Fc7vD/9SRXEAoQVv/OpORbzYKOtQJgosXv+NK8naTN098M1WUDJnC73D1YvSP31bnRz8VMb8CGE
 x+lLoBn64+ujnbQIDzPPvXcSepvLgjMgrImuJxQAObC118fizO8zxunaYjTAkjm2SDPOso96x36
 xAtXIky1GF1/ko2Mj4VWgNAbxZzfv0Zf1lKgYiR2lQcazol5FRulFl0G1fgOESgeV8I6jRa3Any
 mvroASQESVixVLmxpYIT0wwjWeDSA+Fn3pV2EJzhDQ9Ugq5qcj9ffN5UZVSbYL4kCOFYuGS+G5V
 o0M+ylQEJ98jrlNBjl+DU9x+Wbvp0o6U5iCoaR3Xvycw1LjToR0e80ceIFzV8F9lpjm1x8CE72K
 gREgwBOOmtq8k7xFxjJcc3eGP+LgjJ/QSg/3xQFcp5UCKXCga7Ugd42m0fBna7TESWNx5TMZdg5
 09FYqAPvXTnb79wZRpBirIKSeLOsA3+o0hXXSd+PhIb74aeVectPbzFNN1bRY/G3d6tliv/lyeF
 PZ+Whb/ejXACowJ5GXmn7ltavnUG10YTLVt22nczGq4u22viSBpyV2IaTu4RgY+B0QYRyCV3tdp
 Ah//NGSXGNKKs4cbXeX/gzSqfYL0LnHthRhIzUCay8OGzj3MhU55OUifplGQ5SSYOm1Lq2Ie1WB
 hIy9EBqmX6+aYCQ==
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
timestamp delegation, for WRITE and LAYOUTCOMMIT. Count a delegation
with dl_written set as modified, so the change attribute other clients
see moves past the one at grant. Mark it, through the stateid, for the
other operations that change the file's data too: ALLOCATE and
DEALLOCATE, and COPY and CLONE into the file. Each is marked only once
it can change the data: ALLOCATE, DEALLOCATE and CLONE when they
succeed, and COPY once its checks pass and the copy is about to start,
as a COPY that fails part way may have changed some of the data. A
WRITE with no data changes nothing and no longer marks it. The marking
returns early, without fi_lock, when the file has no delegation. dl_written is now read without
fi_lock, so annotate its accesses.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 58 ++++++++++++++++++++++++++++++++++++++++++++---------
 fs/nfsd/nfs4state.c | 13 +++++++++++-
 2 files changed, 60 insertions(+), 11 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index f87a3d582505..fc4eb7ccd1aa 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1566,13 +1566,19 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 
 static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 {
+	/*
+	 * A delegation granted after this check isn't the one the caller's
+	 * operation was done under, so it needn't be marked.
+	 */
+	if (list_empty(&fi->fi_delegations))
+		return;
 	spin_lock(&fi->fi_lock);
 	if (!list_empty(&fi->fi_delegations)) {
 		struct nfs4_delegation *dp = list_first_entry(&fi->fi_delegations,
 							      struct nfs4_delegation, dl_perfile);
 
 		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+			WRITE_ONCE(dp->dl_written, true);
 	}
 	spin_unlock(&fi->fi_lock);
 }
@@ -1601,7 +1607,9 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		return status;
 
 	if (stid) {
-		nfsd4_file_mark_deleg_written(stid->sc_file);
+		/* A WRITE with no data changes nothing */
+		if (write->wr_buflen)
+			nfsd4_file_mark_deleg_written(stid->sc_file);
 		nfs4_put_stid(stid);
 	}
 
@@ -1621,7 +1629,8 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 static __be32
 nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		  stateid_t *src_stateid, struct nfsd_file **src,
-		  stateid_t *dst_stateid, struct nfsd_file **dst)
+		  stateid_t *dst_stateid, struct nfsd_file **dst,
+		  struct nfs4_stid **dst_stid)
 {
 	bool crossed;
 	__be32 status;
@@ -1657,7 +1666,7 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	}
 
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
-					    dst_stateid, WR_STATE, dst, NULL);
+					    dst_stateid, WR_STATE, dst, dst_stid);
 	if (status)
 		goto out_put_src;
 
@@ -1673,6 +1682,10 @@ nfsd4_verify_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 out_put_dst:
 	nfsd_file_put(*dst);
 	*dst = NULL;
+	if (*dst_stid) {
+		nfs4_put_stid(*dst_stid);
+		*dst_stid = NULL;
+	}
 out_put_src:
 	nfsd_file_put(*src);
 	*src = NULL;
@@ -1684,6 +1697,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		union nfsd4_op_u *u)
 {
 	struct nfsd4_clone *clone = &u->clone;
+	struct nfs4_stid *dst_stid = NULL;
 	struct nfsd_file *src, *dst;
 	bool sync_failed = false;
 	errseq_t since;
@@ -1691,13 +1705,18 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	int host_err;
 
 	status = nfsd4_verify_copy(rqstp, cstate, &clone->cl_src_stateid, &src,
-				   &clone->cl_dst_stateid, &dst);
+				   &clone->cl_dst_stateid, &dst, &dst_stid);
 	if (status)
 		goto out;
 
 	host_err = nfsd_clone_file_range(src->nf_file, clone->cl_src_pos,
 					 dst->nf_file, clone->cl_dst_pos,
 					 clone->cl_count, &since);
+	/* The CLONE changed the destination's data, as a WRITE does */
+	if (!host_err && dst_stid)
+		nfsd4_file_mark_deleg_written(dst_stid->sc_file);
+	if (dst_stid)
+		nfs4_put_stid(dst_stid);
 	if (!host_err && EX_ISSYNC(cstate->current_fh.fh_export)) {
 		host_err = nfsd_clone_sync_range(src->nf_file, dst->nf_file,
 						 clone->cl_dst_pos,
@@ -2126,18 +2145,22 @@ nfsd4_setup_inter_ssc(struct svc_rqst *rqstp,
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
+	/* The COPY will change the destination's data, as a WRITE does */
+	if (dst_stid)
+		nfsd4_file_mark_deleg_written(dst_stid->sc_file);
 
 	s_fh = &cstate->save_fh;
 
@@ -2149,6 +2172,8 @@ nfsd4_setup_inter_ssc(struct svc_rqst *rqstp,
 
 	status = 0;
 out:
+	if (dst_stid)
+		nfs4_put_stid(dst_stid);
 	return status;
 }
 
@@ -2198,11 +2223,12 @@ nfsd4_setup_intra_ssc(struct svc_rqst *rqstp,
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
 
@@ -2213,8 +2239,13 @@ nfsd4_setup_intra_ssc(struct svc_rqst *rqstp,
 	 */
 	if (file_inode(copy->nf_src->nf_file) ==
 	    file_inode(copy->nf_dst->nf_file))
-		return nfserr_inval;
-	return nfs_ok;
+		status = nfserr_inval;
+	/* The COPY will change the destination's data, as a WRITE does */
+	else if (dst_stid)
+		nfsd4_file_mark_deleg_written(dst_stid->sc_file);
+	if (dst_stid)
+		nfs4_put_stid(dst_stid);
+	return status;
 }
 
 static void nfsd4_cb_offload_release(struct nfsd4_callback *cb)
@@ -2744,12 +2775,13 @@ static __be32
 nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		struct nfsd4_fallocate *fallocate, int flags)
 {
+	struct nfs4_stid *stid = NULL;
 	__be32 status;
 	struct nfsd_file *nf;
 
 	status = nfs4_preprocess_stateid_op(rqstp, cstate, &cstate->current_fh,
 					    &fallocate->falloc_stateid,
-					    WR_STATE, &nf, NULL);
+					    WR_STATE, &nf, &stid);
 	if (status != nfs_ok)
 		return status;
 
@@ -2758,6 +2790,12 @@ nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 				     fallocate->falloc_length,
 				     flags);
 	nfsd_file_put(nf);
+	if (stid) {
+		/* ALLOCATE and DEALLOCATE changed the file, as a WRITE does */
+		if (status == nfs_ok)
+			nfsd4_file_mark_deleg_written(stid->sc_file);
+		nfs4_put_stid(stid);
+	}
 	return status;
 }
 
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6ca98928a0fa..58d06ed7d3fc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1489,7 +1489,7 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	spin_unlock(&f->f_lock);
 
 	/* was it never written? */
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */
@@ -11276,11 +11276,22 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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

