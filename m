Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533321;
	b=dphjPtjRW1EgoN2TtUYJoXUL8AScXPkhs8sfCEQiRZ9pFmPaXM5hWwu/1+/cmgjv5Xcr
	 4+L0qCo/6AxVLcBAFwnYKoI7mjtlxiWTBuboJYSujjX8ol6lK3xqe0UuIMypakWAzqO+h
	 6QjDT6f1bNRYnWUwY2QtIFRTh4IkJz/vGlbWWiv0qYuogeJk7rDWW+7l3hTwaJ5MJOD5H
	 LfbiFqBwdtDnMLqyz+ra2lg2Cdfw96HtDw0onAsLG2FON6liHHTzbelw9aDbeqaOlcpEu
	 DzSBFVyQ12z3RELvLSmerYuNiq6IQ8lFMuW0gEr5/ldoP5lGuo260H5bM8Bb/d7RfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533321;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p5vOMUxCK4roSs36Usj24bn4SCY/X1NZ9PWylImG29I=;
	b=wA5GRyeloWTjHbvl2qYU8dXu1zWVGV8LapyRXUV8yDSEoyJQLvo2uV1LAfQvUOXHfqnZ
	 Cotgqp3f49VEw25MuEq0GhW3nth0esrPuYtFrkMA4T/rrq7Wu84QUjPsUo2YSBo4ffoxE
	 m6RKPT8noBShTpj2H7PwxMjGqSgR1R8Q91EKA9aecRVO+7bmmSzaQPHNhWpPlUDr3IkT9
	 OE7VwW23D+gxsg1QL6brbzCHMhvjeZmH95JxJlgcl2Akk6C6Ff1pKrBb9czO/lZMzzZNs
	 l6ZCmH6HrAcGL/TCjpj748TKQiobYUgYXu+5fjPhGa2cMxicg3HI7epDgA8aeg7uDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVXvXwVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D520606A33E;
	Thu, 17 Dec 2026 18:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVXvXwVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F69C1F0154D;
	Thu, 17 Dec 2026 18:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533321;
	bh=p5vOMUxCK4roSs36Usj24bn4SCY/X1NZ9PWylImG29I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NVXvXwVsLDBfluTJlXkfNnVVeT+KIQtvCc74tGSIs407p0r4/IGQU1iOmCMZpnH41
	 3CmF83+sQ9O4D7UW88vLt0IKiiUOfEGq9/PieSOiXo80ReWZWN+c04SEtA9vGg7wMo
	 YSPBSxOC5V0CPB8QjmYM7OrO8q9ix/JQ4+TeEuWKnXk8jwk1oUMzxe4zSJk9hKJdPl
	 jxOZh2aEUZVSG6D0bkB6HkOgVV5kHmtVVvDkefs/cu+oCypepwqag0vjzaC95g+Dty
	 nVefJvOGGz3kFEMiFBjh9yEPeO2Q6xfnDMBqX787HKpXVOagvlS0NZEe8cuyBKX8Fb
	 lZcE1ed02m3ww==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:48:23 -0500
Subject: [PATCH v3 7/8] nfsd: count a timestamp delegation the holder wrote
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
Message-Id: <20261217-delegts-wt-v3-7-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
In-Reply-To: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8714; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=xuojIt9e6nE5j/zdCwHhYNCtBe/aPz9a3G5q4Xc1UYw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC5/z77NdkfaRIEqyoaK0inYIX0Vw8XU68E7t
 JYmcdrDf4CJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufwAKCRAADmhBGVaC
 FbRVD/9sTKjx5cLKFxhCPYNBOUYGoQszPetTp4Nyn6qui5f28TIJe8ETyuI5LA8/lj7k2qqHNps
 ZOcVe/UA1Pj7wiAmI3RK8NV0ij9uVJJ48ZA0tJbo36t9rmHF+K6kAbX1tXC3pXvbYx8c3MXGXjs
 pYaxNNVxMQfLh66GK1E05R0QYp+oKoLeEpft0ZM68RRQNeLa0/S5JC7bT+bzTZcei24+61cehPt
 pLm/9aemATmjKJ1Rcc8c6e2obiuKQPCNPpXXJpK9DJbBV/Fd3EUMoxaEaJiCaf/8fjODi/NgQox
 oC7ova20HiDD9CdhwffBq05l7TgaY1K3jJX0UMPqSzs4HVf34h6ZNJpddwbe88C9h6fnc2thxnX
 p+m59z776F5CSMGxyht9fTJ1xsV1M5X+mdBn5wI4B9OOl6dmcaPA3K1GIXF2NZ7M/2GS+BbOGDn
 MZGgioYxY7yA6O0hzxLi1z3eXBba4lu1+H/DCWPo49+jtYudumH4YGvNzva13ZQKVQXTDSpUQhV
 U9hwUc2AjPBvpM6s93gKBMK6dWnBe+A0+dM91tpfSQTrvwOmnQgCNN4LqNh+E8LRG8quls5xYu/
 wu/W7xCW9n8UA3agcM+LUh4mnbRaRRHsHsS794EyyB17j3auUaiQhLLck4EYlbtFTencBVc1Z4J
 iO7+pM2zEGHO+HQ==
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
index 9657b6c265e2..ff5a4dea2e54 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1604,7 +1604,7 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 							      struct nfs4_delegation, dl_perfile);
 
 		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+			WRITE_ONCE(dp->dl_written, true);
 	}
 	spin_unlock(&fi->fi_lock);
 }
@@ -1759,6 +1759,19 @@ static bool nfsd4_file_nocmtime(struct nfsd_file *nf)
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
@@ -1801,7 +1814,7 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 
 	/* A failed CLONE may have remapped part of the range */
 	if (nocmtime || nfsd4_file_nocmtime(dst))
-		nfsd_update_cmtime_attr(dst->nf_file, 0);
+		nfsd4_stamp_dst(dst);
 
 	nfsd_file_put(dst);
 	nfsd_file_put(src);
@@ -2596,7 +2609,7 @@ static int nfsd4_do_async_copy(void *data)
 	/* attr_update notes FMODE_NOCMTIME set before the copy */
 	if (copy->cp_res.wr_bytes_written > 0 &&
 	    (copy->attr_update || nfsd4_file_nocmtime(copy->nf_dst)))
-		nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+		nfsd4_stamp_dst(copy->nf_dst);
 	nfsd4_send_cb_offload(async);
 	/* Drop the kthread's reference (taken in nfsd4_copy()); copy may be freed after this. */
 	nfs4_put_copy(async);
@@ -2712,7 +2725,7 @@ nfsd4_copy(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 				       copy->nf_dst->nf_file, true);
 		if (copy->cp_res.wr_bytes_written > 0 &&
 		    (nocmtime || nfsd4_file_nocmtime(copy->nf_dst)))
-			nfsd_update_cmtime_attr(copy->nf_dst->nf_file, 0);
+			nfsd4_stamp_dst(copy->nf_dst);
 	}
 out:
 	trace_nfsd_copy_done(copy, status);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 851a2d1b7a4c..6a2012df488d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1503,7 +1503,7 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	smp_mb();
 
 	/* was it never written? */
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */
@@ -2960,6 +2960,55 @@ static void nfsd4_put_leased_deleg(struct nfs4_delegation *dp)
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
@@ -11292,11 +11341,22 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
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
index d01a645e21be..ef6e0d9b472f 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1028,6 +1028,7 @@ int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 void nfsd4_deleg_file_written(struct file *f);
+void nfsd4_deleg_file_modified(struct file *f);
 #else
 static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1052,6 +1053,9 @@ static inline void nfsd_net_cb_shutdown(struct nfsd_net *nn)
 static inline void nfsd4_deleg_file_written(struct file *f)
 {
 }
+static inline void nfsd4_deleg_file_modified(struct file *f)
+{
+}
 #endif
 
 /* grace period management */

-- 
2.56.1

