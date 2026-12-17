Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514035;
	b=mIXeg/RrdyPFstvYQdpK6jqx1MgMjuZFzIZ1LkPzzLNZimb3meXvJClxQtq0Nk6VYKmv
	 Mws5hvNr1Dx/30hK9oHdKKjNNZO9Vstt3OR1wqDpBsxXpo7fif2m6F+/HkxXi4OywYhqr
	 /tgCyLpfJwLpBvZ2/DJyK6zjk7G9UamfVr+dGerp/hDE/ukhU6v3ui1ht1FPsz4b2VUQd
	 XNRgUw3H7nSYfJz0EK4iKwv4ViPN45uOOChaK1cbq1rzXLF845RCjj0odKtw/Pg979O4O
	 fMAZRKgXbcRPgtkC08rikgd9deoyFezWuLfzK8dhRv8kCSE1GEGSVc/ai0KMQekm1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514035;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZengA/vdssr47OHG8OZpe0xcOgB6efnTGRPCRD8hsxk=;
	b=DFpBfbO3HJs3SfUA/sU2yLOlWsDv+pISjZ6670onwkjovDZPvhhFYvjpWAYVIVFaWSVJ
	 b9Bwi7WxItfnxArBPEYPVIcARmMS1XkqjU9l9gg4ETrAhCciv3a2f6HBJdUbOvUpBUwbt
	 1le3UlXcKnm7E7H94eX5XgLJyOkSDkyZOwy7G2K7ReK1dvZLnamepy/cyRvCyGkFkB7Dw
	 WFlnvk4aO6RkLFGRJG/wfWCVwRty7cCVSF75SVVK3kdtk8FdbS8l+y12nfHk7UjdPeR8x
	 Y1iowsq96KoDbCfxMp74NQS+vGSxiRJt3/Wr5JjK4zOJpTyRky74yQ/xpqSPxtMhS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC2HZ6PL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B7A606A683;
	Thu, 17 Dec 2026 13:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC2HZ6PL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29F91F01576;
	Thu, 17 Dec 2026 13:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514035;
	bh=ZengA/vdssr47OHG8OZpe0xcOgB6efnTGRPCRD8hsxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VC2HZ6PLhyidCg6qaoHhiUv5nMbRo3cRChfIOwi3AG9hE5fjapb/nZF+ha/7+F+WI
	 jT12kEvU+u7cnH+oQTo0X1cHouJZaSogI3Fo0JyYPxgwSxzGL1GjzJv9WlDqdFZ8Fn
	 scjrTf1ecGlVfhGejJ7jOZzJXYaKgBTSIeiRjtW/ql1CtTFQbnspHBTJTb0Re5rxph
	 zAVxewTCkmBLKN4LLMlZflT79xcsnGs7TZsL1SGMe5rNJJjUv17xeqKpDuxZ0gOnyz
	 eXu3NRwXjP2qZwV07EgjGsD6dHOizu4TOEYoTDOEmltkE5KvNtHtKIsoo3On5QJfq3
	 cx9D7pq0Fqu+g==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:26:50 -0500
Subject: [PATCH v2 6/8] nfsd: ignore a stale holder time after the holder's
 plain time set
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
Message-Id: <20261217-delegts-wt-v2-6-6806816116be@kernel.org>
References: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
In-Reply-To: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=18686; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=RVMNWTaZrwSQ7ZMb/uFluSBFLQqE4eFzhoN0yXevn4M=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+MrraMNy+qND3uJDZMKq/pf8RRuKSzx3WqD0
 4EGqNPztWyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPjKwAKCRAADmhBGVaC
 FVJND/9DyyVi7Khp0Bd/IYMBac726fkrXUY3WRRum6qVy6U9Vbq/efX+7elNmTv+xzf8Cskob0x
 +gWEM5/AnTywAMQYW95lS+A7odr16nKPyghIJwAks92Td3UCTL4tF1h1cGcugePm8nBR4+p/gS7
 NlnKiQ7cXXdv11mLCQjuOjdE4+Imje7+FOW0hpW8MAElUfzhEyjE76Ss/P0DvyOHWaXK+AdWdI+
 GrOmYUtlJ4f2cDZCBshBvhafyrZrpVWqXHru7mz2yxUtZd+puMkj76GetnuMdvE5O3ilO5dFTgH
 +pw+I+NJtBVCnzCY7eOvYctnDbOk25L/kbcMcB5Zaa4Qy5za3BYswsBvMJaNWwr6WtNnd/GlKAu
 vrgQXdAi9esI6runyewJdKFwYLpPKFvOOfqhYFwQvbSYb0PEsrrUUDYX/CZCvTvf/HvsnnB4C3o
 ETaDKsJy7LMiTagK5vYaKBrXgaXwNWjvYUlIv4IIm8GsdaypjLHKs6lr/lse4f6kzxnMInhiNAH
 U69iPjTdotn8//eaZcYRgHcYVcScLnIGQSEfz9zKiH7GkIqWAFLD8miL4PKaUBVTc95mqrDdUN7
 r/kTxl6TZFIO9dkMQCgrTHkjyaBOjrnBSZPqQNnDLMmaZ4mEIF6OMMYZPhM+BikxceE58yYDfXn
 2mzDG3hAwjdWJ3Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A plain SETATTR of time_access or time_modify, by the holder of a
timestamp delegation (e.g. root running touch -d), can move a time back
or forward. The Linux client takes the new time into its own copy only
once it processes the reply, so a CB_GETATTR answered before that
carries the older time. Holder times are vetted against the grant-time
values, which the stale time is later than, so it is applied over the
set and undoes it. A SETATTR of delegated times sent before the reply
arrives does the same.

Note the set on the holder's delegation, along with the issue sequence
of the last CB_GETATTR: mark it in progress before nfsd_setattr(), and
once that returns, whether or not it succeeded, note the time the inode
holds, read under inode_lock so that it is the truncated time the set
applied, and the last one if sets race. While a set is in progress,
ignore every holder time: one applied after the set, but before its time
is noted, would undo it. For NFSD4_DELEG_LAG (five seconds) after the
set, ignore a holder time other than the set's, from a CB_GETATTR or
from a SETATTR of delegated times: the holder's older time is later than
the set's after a backward set and earlier after a forward one, so only
the set's own time shows that the holder has the set. That time ends the
lag early, but only if it answers a CB_GETATTR issued after the set: an
answer to an earlier one shows nothing about the set, and a SETATTR of
delegated times has no order with the plain SETATTR, which can be on
another slot. An answer to a CB_GETATTR issued before the set, other
than the set's time, is ignored even after the lag ends, as a GETATTR
can wait on such a callback across the set. atime and mtime lag
separately. The lag's end is kept in 64-bit jiffies, so that it doesn't
come back when jiffies wraps on a long-held delegation.

A plain SETATTR that sets a time to the server's time is noted the same
way. A CB_GETATTR answered before it carries a time that the set has
replaced, which vetting would also accept, and the set replaces any
earlier set's lag rather than leaving it to drop the times that follow.

A successful plain set of mtime also clears dl_written. The set's time
covers the holder's earlier writes, but on DELEGRETURN NFSD replaces it
with the current time unless the holder sends a time that passes
vetting, which one at or before the grant-time mtime, after a backward
set, doesn't. A write after the set marks the delegation again. The set
also marks the file modified, as a newer delegated mtime does: it moved
mtime and ctime, but other clients' GETATTRs report the change attribute
from grant.

The delegation is found through its nfs4_file, under fi_lock, which also
guards the lag. The CB_GETATTR path and the SETATTR of delegated times
both check for a lag under the exclusive inode_lock just before they
apply the times, and a set marks itself in progress before it takes
inode_lock. So a holder time is either applied before the set, which
then overwrites it, or sees the set. A delegation whose holder never set
its times takes no lock for any of this.

The lag also ignores a newer time that is the holder's own: if the
holder takes the set's reply, writes again and sends its times within
the lag, with no CB_GETATTR in between to end it, its newer mtime is
dropped. When the holder returns the delegation, NFSD then stamps the
current time if the holder wrote after the set, unless an earlier
SETATTR of delegated times applied an mtime, in which case the file
keeps the set's time. That takes a plain set, a write and a return
within five seconds, after a delegated time SETATTR; without the lag,
any CB_GETATTR answered across a set undoes it.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  |  27 ++++++-
 fs/nfsd/nfs4state.c | 219 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h     |  29 +++++++
 3 files changed, 271 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 72a16f069c66..0be61443e4cb 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1379,7 +1379,7 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	struct iattr iattr = { };
 	struct timespec64 now;
 	struct inode *inode;
-	bool deleg_mtime = false;
+	bool deleg_mtime;
 	__be32 status;
 	int host_err;
 
@@ -1399,7 +1399,6 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		iattr.ia_mtime = setattr->sa_deleg_mtime;
 		if (nfsd4_vet_deleg_time(&iattr.ia_mtime, &dp->dl_mtime, &now)) {
 			iattr.ia_valid |= ATTR_MTIME | ATTR_MTIME_SET | ATTR_CTIME;
-			deleg_mtime = true;
 			iattr.ia_ctime = iattr.ia_mtime;
 			if (nfsd4_vet_deleg_time(&iattr.ia_ctime, &dp->dl_ctime, &now))
 				iattr.ia_valid |= ATTR_CTIME_SET;
@@ -1408,8 +1407,21 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	if (!iattr.ia_valid)
 		return nfs_ok;
 
-	iattr.ia_valid |= ATTR_FORCE;
 	inode_lock(inode);
+	/*
+	 * Under inode_lock, so that a plain set either noted itself first or
+	 * waits to overwrite these times. A time not sent has no bit to drop,
+	 * and with seq 0 ends no lag.
+	 */
+	iattr.ia_valid = nfsd4_deleg_drop_lagging(dp, inode, iattr.ia_valid,
+						  &setattr->sa_deleg_atime,
+						  &setattr->sa_deleg_mtime, 0);
+	deleg_mtime = iattr.ia_valid & ATTR_MTIME;
+	if (!iattr.ia_valid) {
+		inode_unlock(inode);
+		return nfs_ok;
+	}
+	iattr.ia_valid |= ATTR_FORCE;
 	host_err = notify_change(&nop_mnt_idmap, fhp->fh_dentry, &iattr, NULL);
 	/*
 	 * Other clients' GETATTRs report ncf_initial_cinfo rather than the
@@ -1440,7 +1452,8 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		.na_pacl	= posix_acl_dup(setattr->sa_pacl),
 		.na_dpacl	= posix_acl_dup(setattr->sa_dpacl),
 	};
-	struct nfs4_delegation *dp = NULL;
+	struct nfs4_delegation *dp = NULL, *lag_dp;
+	unsigned int valid = setattr->sa_iattr.ia_valid;
 	u32 *bmval = setattr->sa_bmval;
 	struct nfs4_stid *st = NULL;
 	u32 deleg_bits, other_bits;
@@ -1523,7 +1536,13 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			goto out;
 		save_no_wcc = cstate->current_fh.fh_no_wcc;
 		cstate->current_fh.fh_no_wcc = true;
+		/* A holder's own times can lag its plain set of them */
+		lag_dp = nfsd4_deleg_times_set_begin(cstate->clp,
+						     &cstate->current_fh, valid);
 		status = nfsd_setattr(rqstp, &cstate->current_fh, &attrs, NULL);
+		if (lag_dp)
+			nfsd4_deleg_times_set_end(lag_dp, inode, valid,
+						  status == nfs_ok);
 		cstate->current_fh.fh_no_wcc = save_no_wcc;
 		if (!status)
 			status = nfserrno(attrs.na_labelerr);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e2ca06e72211..91f25f1fce2f 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -10939,6 +10939,216 @@ bool nfsd4_vet_deleg_time(struct timespec64 *req, const struct timespec64 *orig,
 	return true;
 }
 
+/* Ignore every holder time until the set's time is noted */
+static void nfsd4_deleg_lag_begin(struct nfsd4_deleg_lag *lag, u64 cb_seq)
+{
+	WRITE_ONCE(lag->setting, lag->setting + 1);
+	WRITE_ONCE(lag->cb_seq, cb_seq);
+}
+
+static void nfsd4_deleg_lag_end(struct nfsd4_deleg_lag *lag,
+				const struct timespec64 *set, u64 cb_seq)
+{
+	lag->set = *set;
+	WRITE_ONCE(lag->cb_seq, cb_seq);
+	lag->until = get_jiffies_64() + NFSD4_DELEG_LAG;
+	WRITE_ONCE(lag->active, true);
+	WRITE_ONCE(lag->setting, lag->setting - 1);
+}
+
+/*
+ * Can @lag drop a holder time? While a set is in progress, while the lag
+ * lasts, or if a CB_GETATTR was issued before its set. Read without
+ * fi_lock, so that a delegation whose holder never set its times takes no
+ * lock to apply them. A set in progress is noted before it takes
+ * inode_lock, so a holder time applied under inode_lock after the set
+ * sees it.
+ */
+static bool nfsd4_deleg_lag_started(const struct nfsd4_deleg_lag *lag)
+{
+	return READ_ONCE(lag->setting) || READ_ONCE(lag->active) ||
+	       READ_ONCE(lag->cb_seq);
+}
+
+/**
+ * nfsd4_deleg_times_set_begin - note the start of a holder's plain time set
+ * @clp: the client that sent the SETATTR
+ * @fhp: filehandle of the file whose times it sets
+ * @valid: ia_valid of the SETATTR's iattr
+ *
+ * A plain SETATTR of time_access or time_modify, by the holder of a
+ * timestamp delegation on the file, can move the time back (e.g. root
+ * running touch -d) or forward. The Linux client takes the new time into
+ * its own copy only once it processes the reply, so a CB_GETATTR answered
+ * before that carries the older time. That time is later than the
+ * grant-time value, passes vetting, and would be applied over the set. So
+ * for a while after the set, ignore a holder time other than the set's
+ * (see nfsd4_deleg_drop_lagging()). A set to the server's time is noted
+ * too: a CB_GETATTR answered before it carries a time the set has
+ * replaced, and the set replaces any earlier set's lag.
+ *
+ * Until nfsd4_deleg_times_set_end() notes the time the set left, ignore
+ * every holder time: one applied after the set, but before its time is
+ * noted, would undo it.
+ *
+ * Return: the holder's timestamp delegation, with a reference for
+ * nfsd4_deleg_times_set_end(), or NULL if there's none.
+ */
+struct nfs4_delegation *
+nfsd4_deleg_times_set_begin(struct nfs4_client *clp, struct svc_fh *fhp,
+			    unsigned int valid)
+{
+	struct nfs4_delegation *dp, *found = NULL;
+	struct nfs4_file *fp;
+
+	if (!(valid & (ATTR_ATIME | ATTR_MTIME)))
+		return NULL;
+	fp = nfsd4_file_hash_lookup(fhp);
+	if (!fp)
+		return NULL;
+	/* No delegation for the set to lag behind */
+	if (list_empty(&fp->fi_delegations))
+		goto out;
+	spin_lock(&fp->fi_lock);
+	list_for_each_entry(dp, &fp->fi_delegations, dl_perfile) {
+		if (dp->dl_stid.sc_client != clp ||
+		    !deleg_attrs_deleg(dp->dl_type))
+			continue;
+		if (valid & ATTR_ATIME)
+			nfsd4_deleg_lag_begin(&dp->dl_atime_lag,
+					      dp->dl_cb_fattr.ncf_issue_seq);
+		if (valid & ATTR_MTIME)
+			nfsd4_deleg_lag_begin(&dp->dl_mtime_lag,
+					      dp->dl_cb_fattr.ncf_issue_seq);
+		refcount_inc(&dp->dl_stid.sc_count);
+		found = dp;
+		break;
+	}
+	spin_unlock(&fp->fi_lock);
+out:
+	put_nfs4_file(fp);
+	return found;
+}
+
+/**
+ * nfsd4_deleg_times_set_end - note the time a holder's plain set left
+ * @dp: delegation returned by nfsd4_deleg_times_set_begin()
+ * @inode: the inode whose times were set
+ * @valid: the same ia_valid passed to nfsd4_deleg_times_set_begin()
+ * @applied: the set succeeded
+ *
+ * Called whether or not the set succeeded: a failure can follow a partial
+ * update. The time noted is the inode's, read under inode_lock: it is what
+ * the set applied, after truncation, and if sets race, what the last of
+ * them left. Drops the reference on @dp.
+ *
+ * A successful set of mtime covers the holder's writes before it, so it
+ * clears dl_written: otherwise DELEGRETURN replaces the set's time with
+ * the current time unless the holder sends a time that passes vetting,
+ * which one at or before the grant-time mtime doesn't. A write after the
+ * set marks the delegation again. The set moved mtime and ctime, but other
+ * clients' GETATTRs report ncf_initial_cinfo, so mark the file modified,
+ * as a newer delegated mtime does.
+ */
+void nfsd4_deleg_times_set_end(struct nfs4_delegation *dp,
+			       struct inode *inode, unsigned int valid,
+			       bool applied)
+{
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+	struct timespec64 atime, mtime;
+
+	inode_lock_shared(inode);
+	atime = inode_get_atime(inode);
+	mtime = inode_get_mtime(inode);
+	spin_lock(&fp->fi_lock);
+	if (valid & ATTR_ATIME)
+		nfsd4_deleg_lag_end(&dp->dl_atime_lag, &atime,
+				    dp->dl_cb_fattr.ncf_issue_seq);
+	if (valid & ATTR_MTIME)
+		nfsd4_deleg_lag_end(&dp->dl_mtime_lag, &mtime,
+				    dp->dl_cb_fattr.ncf_issue_seq);
+	spin_unlock(&fp->fi_lock);
+	if (applied && (valid & ATTR_MTIME)) {
+		dp->dl_cb_fattr.ncf_file_modified = true;
+		WRITE_ONCE(dp->dl_written, false);
+	}
+	inode_unlock_shared(inode);
+	nfs4_put_stid(&dp->dl_stid);
+}
+
+/*
+ * Does holder time @t lag a plain set? Only a time equal to the set's
+ * shows that the holder has the set: the holder's older copy can be later
+ * or earlier than the set's time, as the set moved the time back or
+ * forward. So while a set is in progress, any time is ignored, and while
+ * the lag lasts, any time other than the set's. The set's time ends the
+ * lag early, but only if it answers a CB_GETATTR issued after the set. An
+ * answer to an earlier one may have been taken before the set, whatever
+ * its time, and a time other than the set's from one is ignored even after
+ * the lag has ended: a GETATTR can wait on such a callback across the set.
+ * @seq is the issue sequence of the CB_GETATTR that answered @t, or zero
+ * for a SETATTR of delegated times, which has no order with a plain
+ * SETATTR on another slot and so never ends the lag. Caller holds fi_lock.
+ */
+static bool nfsd4_deleg_time_lags(struct inode *inode,
+				  struct nfsd4_deleg_lag *lag,
+				  const struct timespec64 *t, u64 seq)
+{
+	struct timespec64 ts = timestamp_truncate(*t, inode);
+	bool differs = !timespec64_equal(&ts, &lag->set);
+
+	if (lag->setting)
+		return true;
+	if (seq && seq <= lag->cb_seq)
+		return differs;
+	if (lag->active && time_after64(get_jiffies_64(), lag->until))
+		WRITE_ONCE(lag->active, false);
+	if (!lag->active)
+		return false;
+	if (differs)
+		return true;
+	if (seq)
+		WRITE_ONCE(lag->active, false);
+	return false;
+}
+
+/**
+ * nfsd4_deleg_drop_lagging - drop holder times that lag a plain set
+ * @dp: timestamp delegation whose holder sent the times
+ * @inode: the delegated inode
+ * @valid: ia_valid of the iattr that would apply the times
+ * @atime: the holder's atime
+ * @mtime: the holder's mtime
+ * @seq: issue sequence of the CB_GETATTR that answered them, or zero
+ *
+ * Both times are checked even if @valid doesn't set them, since one equal
+ * to a set's can end its lag. See nfsd4_deleg_times_set_begin(). To keep
+ * a set from being undone, call this under inode_lock just before applying
+ * the times.
+ *
+ * Return: @valid without the times that lag a set. ctime moves only with
+ * a delegated mtime, so it goes with mtime.
+ */
+unsigned int nfsd4_deleg_drop_lagging(struct nfs4_delegation *dp,
+				      struct inode *inode, unsigned int valid,
+				      const struct timespec64 *atime,
+				      const struct timespec64 *mtime, u64 seq)
+{
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
+
+	if (!nfsd4_deleg_lag_started(&dp->dl_atime_lag) &&
+	    !nfsd4_deleg_lag_started(&dp->dl_mtime_lag))
+		return valid;
+	spin_lock(&fp->fi_lock);
+	if (nfsd4_deleg_time_lags(inode, &dp->dl_atime_lag, atime, seq))
+		valid &= ~(ATTR_ATIME | ATTR_ATIME_SET);
+	if (nfsd4_deleg_time_lags(inode, &dp->dl_mtime_lag, mtime, seq))
+		valid &= ~(ATTR_MTIME | ATTR_MTIME_SET |
+			   ATTR_CTIME | ATTR_CTIME_SET);
+	spin_unlock(&fp->fi_lock);
+	return valid;
+}
+
 /*
  * Should a vetted CB_GETATTR time be dropped rather than applied?
  * dl_atime and dl_mtime stay at their grant values, so a reply that
@@ -11022,6 +11232,10 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 			if (nfsd4_vet_deleg_time(&attrs.ia_ctime, &dp->dl_ctime, &now))
 				attrs.ia_valid |= ATTR_CTIME_SET;
 		}
+		attrs.ia_valid = nfsd4_deleg_drop_lagging(dp, inode,
+							  attrs.ia_valid,
+							  &cb_atime, &cb_mtime,
+							  cb->seq);
 		/*
 		 * The times are the holder's. The GETATTR caller whose
 		 * credentials this runs under need not own the file.
@@ -11086,6 +11300,11 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 		attrs.ia_valid = cb_getattr_drop_unchanged(inode, dp, &attrs,
 							   &cb_atime, &cb_mtime,
 							   &now);
+		/* So can a plain set, noted before it takes inode_lock */
+		attrs.ia_valid = nfsd4_deleg_drop_lagging(dp, inode,
+							  attrs.ia_valid,
+							  &cb_atime, &cb_mtime,
+							  cb->seq);
 		if (!(attrs.ia_valid & (ATTR_ATIME | ATTR_MTIME)))
 			goto out_unlock;
 	}
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 37be0f9875ac..f2e3d41d5a3a 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -240,6 +240,22 @@ struct nfs4_cb_fattr {
 	u64 ncf_cur_seq;		/* sample ncf_cur_fsize came from */
 };
 
+/*
+ * A holder's plain set of a delegated time, which the holder's own times
+ * can lag behind for a while (see nfsd4_deleg_times_set_begin()). Under
+ * fi_lock.
+ */
+struct nfsd4_deleg_lag {
+	struct timespec64	set;	 /* the time the set left in the inode */
+	u64			cb_seq;	 /* last CB_GETATTR issued before it */
+	u64			until;	 /* jiffies64 when the lag ends */
+	unsigned int		setting; /* sets whose time isn't noted yet */
+	bool			active;
+};
+
+/* How long a holder time may lag the holder's plain time set */
+#define NFSD4_DELEG_LAG		(5 * HZ)
+
 /*
  * FIXME: the current backchannel encoder can't handle a send buffer longer
  *        than a single page (see bc_malloc/bc_free).
@@ -362,6 +378,9 @@ struct nfs4_delegation {
 	/* CB_GETATTR times last applied, before clamping (inode_lock) */
 	struct timespec64	dl_cb_atime;
 	struct timespec64	dl_cb_mtime;
+	/* The holder's last plain time sets */
+	struct nfsd4_deleg_lag	dl_atime_lag;
+	struct nfsd4_deleg_lag	dl_mtime_lag;
 
 	/* For dir delegations */
 	u32			dl_notify_mask;
@@ -387,6 +406,16 @@ static inline bool deleg_attrs_deleg(u32 dl_type)
 
 bool nfsd4_vet_deleg_time(struct timespec64 *cb, const struct timespec64 *orig,
 			  const struct timespec64 *now);
+struct nfs4_delegation *
+nfsd4_deleg_times_set_begin(struct nfs4_client *clp, struct svc_fh *fhp,
+			    unsigned int valid);
+void nfsd4_deleg_times_set_end(struct nfs4_delegation *dp,
+			       struct inode *inode, unsigned int valid,
+			       bool applied);
+unsigned int nfsd4_deleg_drop_lagging(struct nfs4_delegation *dp,
+				      struct inode *inode, unsigned int valid,
+				      const struct timespec64 *atime,
+				      const struct timespec64 *mtime, u64 seq);
 
 #define cb_to_delegation(cb) \
 	container_of(cb, struct nfs4_delegation, dl_recall)

-- 
2.56.1

