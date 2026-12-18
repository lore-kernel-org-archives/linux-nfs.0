Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598717;
	b=LQy43w+v6sNSwb/2VSw8UKdSKJTQy7wIu8caXeF9j8SqVbA281XY0u5tkYpyPQk7eneW
	 /27NjT+4eGlcL01H5cXDM+pIF88NaAxkqseNkATFm6KJAy6X8bUQsaKc2DGEuPOJ9BaQM
	 H8D4zcfCwtNtUBLzAZfdhQnfPaLIg1kegC5r344SOURU6P1HmiRPGPDUi33nCVjEEV48i
	 7nCGlQgmlOElhy/+FaZSI0hEoNGoxJeDMh5Q/tPkPCYWAGb8ZOo7qEV6S/8sOkDU8MmBb
	 4vRrcA/6veE07wzSaMH8zrLZ+XOSccMWgVVTc40Xjsy+/0j3urfNoxM0smIf36u6lDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598717;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cTJhTMDRfCK5guBp9J8Sf/HDij/oRhdbJnoA160TRwI=;
	b=4Bc4Uer5J4ZG8lhw4+WXCaEqzThkZZbkU3JWE/Rl4n5Kt++8ARUJ/fJ3qN+htC+6yC6u
	 V9+95s6O2Qc7+PWsqblEdJaPlY8ChKVLt1KHkvsVLNdlBCN9kbeTIcv67JoQWLVunFlJl
	 9XnLVVOVHz8s2pLXuC6ZqssmyzVyK2a8Qn8s2PU8/QKSsFZPiAzUZgNAQsy7wtXKPxCWM
	 3utG/Jlfcc5jn3VijKNFCr1eSlGzYyWkJNVSIBY1icM+GD8zTFdWl/LU5NW0kFzDIv89R
	 IPQWtH4KpyEF0yEs1LR1rYiIs3XSkDB+KGhIqRaCCQRKCTSJXyathRfdbkOFXDqBFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+CA3dIL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF5F60A383C;
	Fri, 18 Dec 2026 12:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+CA3dIL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BD91F000D9;
	Fri, 18 Dec 2026 12:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598717;
	bh=cTJhTMDRfCK5guBp9J8Sf/HDij/oRhdbJnoA160TRwI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=F+CA3dILThvFioId3AF4oLkjn5ym0poDF4L/7QnQbpTj4Lnu5tHRjtGjv2xLJuYhG
	 pUMdoMkZ1RYqJrn3i7H3yW8wFq5ZQP1VFk7q+pdJcC4890WUXrLmId0vf0qXBVQHV4
	 al/JJyPlpZR/eHRxj8krKxru9r94pwYsCfrrxLpApPZCQEUwHpfswt7yQsbx3jG8Cv
	 cbYSzMchA+xgdtimAtTGob1HXRIuJvdWMLdQuRMSutIxVlobXFw2rQBoaaJGS131ew
	 kzs2RCWhZITpVcFjohPulmFvyVcfyFO34MYvAVX2hn4yI5dQwtIPMD2jIphUIE+Ijv
	 LSkFqJXLu+sOg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:17 -0500
Subject: [PATCH v4 12/13] nfsd: count a timestamp delegation the holder
 wrote through as modified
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
Message-Id: <20261218-delegts-wt-v4-12-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8666; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=i5hVv++wPYqxF/F6I8IX36sWq/2EyEKW0gyN6L4sAN8=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3v5mmOMRxQtToXaJmdmmG2GPWZUM+nyWkcz
 V5dJ4JR10OJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7wAKCRAADmhBGVaC
 FbI4D/9BUM3yfT2bEc9Ac9oyTuZvwJv+z8UBsf9nFZAm98hX+ANeO4eVN0/fj0uw01/Y96O4Zii
 rnUCD3NPgHD2iJ3K8en+2N7zsQK+p+eynIJm980//eYzLdxtLXAJ/EvJlyEYCF90+X6cFeS2db0
 7OP9eG6M3981OutPlsja5SLkeQStJ8W1VDLUkaoxmqGCfKb9fzyjmkNia/VHkxOOqfFkJb7Viq3
 Z/g4Ls/LwWHO3h8iUp6Gb08QeILEIaawBXt4hpiPWFnutNjp3LJJ86xvwykBkx8MRhYKGlridCm
 3L8E90ZX/jUdeLgz0n+Slb5EdQoi6BOqQEJMyn3XuTlnBSYhtgKW77Y2dWoyt6eV08I/aRGUsrd
 zGR1HEstNTQj20UjULGoK61wN1foFyGN26HBFaYduJ0DKRHMDInmjQCuItNVk5Ho51c/ZWmB5zb
 UT4e1YdHbXlGVwcLmjDVhOeYHkBAWJVmpI0pUKoMJY1YGvc/JoJObavRQBS1lvQuUPfM3E3e91x
 W1IQymi4TT5oCisAxdJkT0kZ/aovkBxaSLmp7/wRVhdibbzYjL+252I+r1VFWH1a4DVvVSzHHD5
 QGDmulUm+8+OCmYxmBCmNmaBpteLbPqDcmVmb7r30VlA4eemV+HyDNBivFBGZhY6dS6TU15GnaG
 0razHDnRACZfp5A==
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
clients see. So mark the delegation modified directly when they stamp,
after the data change and before the stamp. Find it through the inode's
leases, as nfsd4_deleg_getattr_conflict() does, so that it's found
whatever stateid and file the operation used, and also when it was
granted during the data change.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 21 ++++++++++++++----
 fs/nfsd/nfs4state.c | 62 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfsd/state.h     |  4 ++++
 3 files changed, 82 insertions(+), 5 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 286c29b6f86d..081863700db7 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1608,7 +1608,7 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 							      struct nfs4_delegation, dl_perfile);
 
 		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+			WRITE_ONCE(dp->dl_written, true);
 	}
 	spin_unlock(&fi->fi_lock);
 }
@@ -1761,6 +1761,19 @@ static bool nfsd4_file_nocmtime(struct nfsd_file *nf)
 	return READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME;
 }
 
+/*
+ * Stamping moves the destination's change attribute, but other clients'
+ * GETATTRs report the one from grant until a timestamp delegation counts
+ * as modified. So first mark the timestamp delegation on the file
+ * modified, whichever stateid the CLONE or COPY came with, and even if it
+ * was granted during the data change.
+ */
+static void nfsd4_stamp_dst(struct nfsd_file *nf)
+{
+	nfsd4_deleg_file_modified(nf->nf_file);
+	nfsd_update_cmtime_attr(nf->nf_file, 0);
+}
+
 static __be32
 nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		union nfsd4_op_u *u)
@@ -1803,7 +1816,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 
 	/* A failed CLONE may have remapped part of the range */
 	if (nocmtime || nfsd4_file_nocmtime(dst))
-		nfsd_update_cmtime_attr(dst->nf_file, 0);
+		nfsd4_stamp_dst(dst);
 
 	nfsd_file_put(dst);
 	nfsd_file_put(src);
@@ -2625,7 +2638,7 @@ static int nfsd4_do_async_copy(void *data)
 	/* attr_update notes FMODE_NOCMTIME set before the copy */
 	if (copy->cp_res.wr_bytes_written > 0 &&
 	    (copy->attr_update || nfsd4_file_nocmtime(copy->nf_dst)))
-		nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+		nfsd4_stamp_dst(copy->nf_dst);
 	nfsd4_send_cb_offload(async);
 	/* Drop the kthread's reference (taken in nfsd4_copy()); copy may be freed after this. */
 	nfs4_put_copy(async);
@@ -2741,7 +2754,7 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 				       copy->nf_dst->nf_file, true);
 		if (copy->cp_res.wr_bytes_written > 0 &&
 		    (nocmtime || nfsd4_file_nocmtime(copy->nf_dst)))
-			nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+			nfsd4_stamp_dst(copy->nf_dst);
 	}
 out:
 	trace_nfsd_copy_done(copy, status);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e3c22a6e01c9..89c2328719c1 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1504,7 +1504,7 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	smp_mb();
 
 	/* was it never written? */
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */
@@ -3014,6 +3014,55 @@ static void nfsd4_put_leased_deleg(struct nfs4_delegation *dp)
 	nfsd4_put_client(clp);
 }
 
+/**
+ * nfsd4_deleg_file_modified - count a file's timestamp delegation as modified
+ * @f: file whose data NFSD changed and whose times it stamps itself
+ *
+ * CLONE and COPY stamp the destination's times themselves, rather than
+ * mark its delegation written, as DELEGRETURN would replace those times.
+ * Stamping moves the inode's change attribute, but other clients' GETATTRs
+ * report ncf_initial_cinfo until the delegation counts as modified. Call
+ * this after the data change and before stamping.
+ *
+ * Look for the delegation through the inode's leases, as
+ * nfsd4_deleg_getattr_conflict() does: that finds it whatever file and
+ * stateid the operation used, and also when it was granted during the
+ * data change. A write lease excludes every other lease, so there is at
+ * most one write delegation.
+ */
+void nfsd4_deleg_file_modified(struct file *f)
+{
+	struct nfs4_delegation *dp = NULL;
+	struct file_lock_context *ctx;
+	struct file_lease *fl;
+	struct nfs4_file *fp;
+
+	/* As in nfsd4_deleg_file_written(): the grant can add the context */
+	smp_rmb();
+	ctx = locks_inode_context(file_inode(f));
+	if (!ctx)
+		return;
+	spin_lock(&ctx->flc_lock);
+	for_each_file_lock(fl, &ctx->flc_lease) {
+		struct nfs4_delegation *ldp = fl->c.flc_owner;
+
+		if (fl->fl_lmops != &nfsd_lease_mng_ops ||
+		    ldp->dl_type != OPEN_DELEGATE_WRITE_ATTRS_DELEG)
+			continue;
+		if (nfsd4_get_leased_deleg(ldp))
+			dp = ldp;
+		break;
+	}
+	spin_unlock(&ctx->flc_lock);
+	if (!dp)
+		return;
+	fp = dp->dl_stid.sc_file;
+	spin_lock(&fp->fi_lock);
+	dp->dl_cb_fattr.ncf_file_modified = true;
+	spin_unlock(&fp->fi_lock);
+	nfsd4_put_leased_deleg(dp);
+}
+
 static void
 free_client(struct nfs4_client *clp)
 {
@@ -11360,11 +11409,22 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index d33a2a9a58f1..152633c4a123 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1031,6 +1031,7 @@ void nfsd4_stop_copies(struct net *net, struct list_head *to_stop);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 bool nfsd4_deleg_file_written(struct file *f);
+void nfsd4_deleg_file_modified(struct file *f);
 #else
 static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1062,6 +1063,9 @@ static inline bool nfsd4_deleg_file_written(struct file *f)
 {
 	return false;
 }
+static inline void nfsd4_deleg_file_modified(struct file *f)
+{
+}
 #endif
 
 /* grace period management */

-- 
2.56.1

