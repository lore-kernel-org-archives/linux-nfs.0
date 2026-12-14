Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260403;
	b=5nFXHlvA9PnHgZevXjxa9ul8XP+PHcM3qOOZS9CeKJWJlWOKk+hfLKFMYzi/3hFCKsJD
	 /+mR6HNs70PYAUKOGHNrkMbPQf4I9AhM+0ud+FjNpbPEDu9BtcDyIzA9cmdrynXTqPNEk
	 IvKtcffB8uKnftcOkEmBlXa2aujiuZ3iHsvzuMCzha/+/J9Rh4NEHFTkfoPtfYc5Vfnrs
	 xB6n8z3gkxFqa8WWYV4lgJE8vmzh+49whySlnzZRUupYS7faZdevuD5fhK4MLcvoc7BYy
	 U4HqUe589GaNWpN2Cfa1xpgZxmz849dEk7RO3rcx/VZRIDwgwRbksS7aVpBYN9jApFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260403;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YbMV1prwAsLkZomkCsIHBS9uFdkxIkyYEt+cv2HN/Uc=;
	b=v84RtfRUpErJOO6w6aH4lD0dprBQL0+IugGILq3A5lG0w21UWN0HHQ5WVf6EUFsTj4Rb
	 LKwpY2u49eIR94ZWu/EfSrwej+T5ItN621hon2mPZhLk5ji/FIs7hlaw/P6N/dwSW9vpx
	 rLJwoVPnCLzsP3dNGQd81hmUS1s77ix/dL3c7XmsDo5MwqIAtXxlk0psFTDXgXqGUEXfq
	 87Su7FhJC/2eOEVZticBmrfzHCd5j2V9kZUjwdc/hE2L9iLbp5Rab9WwA01RWs/EFmXVZ
	 WO7PtV2XVpbj/RpFoTWXDvg4YnlGRfQL3oNntc4e1/dq9hzXptLo3UTNxqMxMvAVagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSCmZJyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF3E606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSCmZJyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057AE1F00936;
	Mon, 14 Dec 2026 15:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260402;
	bh=YbMV1prwAsLkZomkCsIHBS9uFdkxIkyYEt+cv2HN/Uc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TSCmZJylDMn4GqIgzk0/FP0GQHjoEagJkEvzBheQu4PK+QkpiTRONqid4qx4GEXuu
	 YSNvxQWrAbGa8SCO5GQYJickFULjWTODh/cf2XXI7z1IgqD+8uMrJ1NBLbiot1aQoP
	 4puLuDsUXWtrG0KK3wCeAqBNE+byTLrSsX/rVOZi3xs9wbytnHQBpj/E9qT3gnVY8a
	 ogGiTQpyNbbxKHGhzKY3z1bCA3enWr2BLrZ2dsUAmoFDQUEevz1S2/d1LgKY4C/p7v
	 6RnqQY4VantxD5Oun6FlCFb/sd0Vk869dY9ze+kJY04lua7e/9RqVeuA80C1C+y9y+
	 11p3u2GsqRMeA==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:37 -0500
Subject: [PATCH v5 1/6] NFSD: order the dl_written test after clearing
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
Message-Id: <20261214-localio-deleg-v5-1-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8119; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Gjr0mkhArnuA7tcc2bytCfWE4dtq7n9To9nKhjqSvis=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARsnc625mur2XuotXA0FmCgNCSDWWSSFCqQt
 ngDU/5AyymJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbAAKCRAADmhBGVaC
 FUGkD/sFhkMQHD5TEDEnljayKD1CD67jGrJldQBtgbheSsSjjXgMIIJi6ib6FwsXuEMEBQfmXmE
 QiNhMYx2LmAwaEM59SqH5v5bIzk5/0rHMzbjkcyKu8XZqjsfmeOzNSE8/idxygLQbFzm3A2zOl7
 A0/guVAA67uZMy5xw4x1VcI5Wh23AcBPDYWJIHLUQsMVCDS1gcWsip3VlFm/5ykQTupgK5B0Ay0
 RMCkDdiDZD2llNaWcwggMkONfnXrsAMp+D74u5ECeymiR0hZ8pRrpY51WVge5LRFWvqjghDCY9g
 YF7Y0UqcR1nFau0tgtT2dVsruLt5ssaS7WYvxzAO0Ys1YNiQL3KM2/omsNDgWbU535mRGo0jPI1
 yusgQN3Wo1ClpdjYP4tz6tjchdrjgfRQxxrQt5Yq6SYWM63U//SOYqz5I0VHSeiVpKQGN5Mmyq5
 IG8pe+TVtfKnhibTN1g7a41/vXNB/w+QzpKNegSduHctHESa6mZWXqSjxiHHImIrPNiltPySKE4
 W0oao8RjVmZ7S4NfiuqCQnnn2EJi37mTaaIBNk76RUSdTg0xp7nVK03OJ6SZCiepjXSyzKnnSBo
 cM175bsgaRAJ7zMLpR+CT2q5ib+mIXfhw1czYIkDnwg2ogyhs5LYEW9o8utq9pH+gc1iscmyIm2
 Rta9s88a9clHVeQ==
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
it. The grant adds the lease before it sets FMODE_NOCMTIME, so when
the WRITE found FMODE_NOCMTIME clear, test it again after writing, and
mark the delegation if it is set now. Put a full barrier between the
store and the load on both sides, and use READ_ONCE() and WRITE_ONCE()
for dl_written, which is accessed under different locks, or none. Don't
store dl_written when it's already set, so that concurrent writes don't
keep dirtying the delegation.

LAYOUTCOMMIT still marks through fi_delegations, as it has no file to
look up the lease by.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 16 ++++++++------
 fs/nfsd/nfs4state.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfsd/state.h     |  4 ++++
 3 files changed, 73 insertions(+), 8 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 3372b3472ded..188cf3e09db4 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1564,7 +1564,7 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 							      struct nfs4_delegation, dl_perfile);
 
 		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+			WRITE_ONCE(dp->dl_written, true);
 	}
 	spin_unlock(&fi->fi_lock);
 }
@@ -1575,10 +1575,10 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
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
@@ -1588,20 +1588,22 @@ nfsd4_write(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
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
+	marked = READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME;
+	if (marked)
+		nfsd4_deleg_file_written(nf->nf_file);
 
 	write->wr_how_written = write->wr_stable_how;
 	status = nfsd_vfs_write(rqstp, &cstate->current_fh, nf,
 				write->wr_offset, &write->wr_payload,
 				&cnt, nfsd4_iocb_flags(write->wr_how_written),
 				(__be32 *)write->wr_verifier.data);
+	/* A delegation granted during the write can have kept the times */
+	if (!marked && (READ_ONCE(nf->nf_file->f_mode) & FMODE_NOCMTIME))
+		nfsd4_deleg_file_written(nf->nf_file);
 	nfsd_file_put(nf);
 
 	write->wr_bytes_written = cnt;
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..85f34e992946 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1488,8 +1488,15 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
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
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */
@@ -1513,6 +1520,58 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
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
+	struct file_lock_context *ctx = locks_inode_context(file_inode(f));
+	struct file_lease *fl;
+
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
 static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp, bool may_wait)
 {
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..ba7999d2f0b1 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1003,6 +1003,7 @@ void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
+void nfsd4_deleg_file_written(struct file *f);
 #else
 static inline void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1021,6 +1022,9 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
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

