Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453170;
	b=FRfEJTYtI9gA61SNYnaKIPrlpLjGWad2jGCVFGK2OvJXnsSnEurr6UbTRuZi0YjveR0y
	 sjkd2SlwoQkGZ3hxkgF96Hs2qySkCkabMklaAEYt/0RYrnLC0X5dt3MN9V+QFN/jmShGL
	 S9RHtLEbQsAMpVRIA4GZ5AWejCSosGpWD72HyVgL5luenxPtZZ2ZZ/piThiBB6HrBXM1S
	 +AHigvpzwz5wOs96pSpOFmRhOmbvdryI4Fy9/BXrrHrdrTOn+yj9HWvAM310pcfB5BGBX
	 RVV3VeiANagx+oAP4lvKAfGZ6LD/+X5i+TpW/72KPvXCUZV8m6SYAnI52eWe3CvF9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453170;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zt0GzZjPR+dxDOQGxCuWZJle1xbfP4NbHJZ++ivjfEI=;
	b=ocFKd2ocqJoVFNBlkAv2zrVcRjLw4X+63Eq4fwAR0b4K4MGHMNRj94XZXpFiUDUz2O9S
	 XCR2T7HvesKyj8FQsGlwM8ZFEyPt8fIkNW7A5LhvE/wdixT5R/MRxFdeDUZ4WmX9Mv+kG
	 33EsJnBepImSMLK0Nkj86aYvA+oc7DVzTUIj95MlIV+w94iWcQ1kOgSdKrJyt5yba4i8H
	 exK1jarDK7iTsQnIjXkRtSeOqIcphfb3dc3GzV0VeEavIGFhSLZTgBiVbFWnLPAy6iL3O
	 0HaztPNcSpsy7tBOqC/W73TUaYStk6b+mLifVT7gquu7nZ/G3ML1zvHHDZc6WyAYmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKf+CnVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326D606A6AD;
	Wed, 16 Dec 2026 20:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKf+CnVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758DA1F0157D;
	Wed, 16 Dec 2026 20:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453169;
	bh=zt0GzZjPR+dxDOQGxCuWZJle1xbfP4NbHJZ++ivjfEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CKf+CnVY0SMnXNuMPgvzc3SVpD0EWoK1UoW5t3BwpWP8YqNKCkiHrCrIJdO1101xQ
	 F1QE7yB+X7wPvHpU3b12pggx7uL8H5hw1iIkX3TWS2JB4O/FOKMbojGFyuxGcQYhWq
	 F5T/r7Fp9Fki+IPb0o6+AMYWKyBlwHqVkZW1FfHkPQDMvCvFA+9rNu4gNKCluOoY65
	 zVGmmWB8pelWF7a2OsqMZyNGqoUmA5s0dse7u/ChX277DYE2icZDsDJL4pYTUGBlbk
	 b3YixXn5PWQMVdvcTE1DGA1jRVUVOetnpfYy2N9092z4+sijMlfJMLzKNciTmUmydH
	 syudViSs0IZ5Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 16 Dec 2026 15:32:20 -0500
Subject: [PATCH 5/7] nfsd: ignore a stale holder time after the holder's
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
Message-Id: <20261216-delegts-wt-v1-5-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
In-Reply-To: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=13317; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=d5lsjBi2Tf35EO2hGkS3uHqDwNVJzMWy/d+nEHvZ80Y=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVp+NKxIg7uDNfCbvzaeYAueQ0Iw7zB1I2IW
 XOLM8qHO2+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1aQAKCRAADmhBGVaC
 FVXjD/0V4CSTTgjUfTohYLC3mkXifE6AK1xKzL/I+TEFZKAvqxRVSBGFcGWVBpfV9u7zydLa1oj
 pfzoS6nGV3/en32z/Yyc8h/Qk6aqzD7FK/JaswtI8KMRSVDHANt8gWNjxSoagAvfg8lzxK4Xo61
 bZb8M9so+hB+1gNHTMV6e748YaLjqifC2Rx/5KiM95MohqWpsdv4liMvpVLWLcwcFiVKB/bniQ4
 kHQhVXkHEq+YXWtDIxr7YXQeBEP2EqF0zlwEwA6vfo7kxwQA0scyvMNwgTVREgyDysAkdj/k1nL
 ockSpMqOvK7jY1vk3efY3A7t1iNq7mvK17s83usSEoVLD6XhazBD59t1jaHYdOvcOKyH4J6Hvfg
 0jD7jMEfoUC3Qesq8uDjhGPlAZ/xh1o9CIBlGDw8LNxcVRtsBulCYZj7rwdBdbeqL4n/Vz0xM75
 KtruG1a3fv3fRkqU8nN6u1oIpDIUeXJpj7wX0OERA5yWf4bMnJ2+X+OMi7EP89np3vro57uJo9N
 Pv4ESMQfkFjlSAtPORIFFxf3KPOVrmliNkgbrUOgKv3pyVLhA5oufLFjYYuQM4BHcqTbVT2L8XD
 g3UHQPXjyVoeiks8S4V/3DSqtn3hl0MHvm48W8MygdMOT0+6QZtZd8WWrwbSPxMkd0o94L1Jz/T
 TsJPUA+Zmpxv6pA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A plain SETATTR of time_access or time_modify, by the holder of a
timestamp delegation (e.g. root running touch -d), can move a time
back. The Linux client takes the new time into its own copy only once
it processes the reply, so a CB_GETATTR answered before that carries
the older, later time. Holder times are vetted against the grant-time
values, which the stale time is later than, so it is applied over the
set and undoes it. A SETATTR of delegated times sent before the reply
arrives does the same.

Note the set on the holder's delegation, with the time the inode holds
after it, read under inode_lock so that it is the truncated time the
set applied, and the last one if sets race, along with the issue
sequence of the last CB_GETATTR. For NFSD4_DELEG_LAG (five seconds)
after the set, ignore a holder time later than the set's, from a
CB_GETATTR or from a SETATTR of delegated times. An answer at or before
the set's time ends the lag early, but only if it answers a CB_GETATTR
issued after the set: an answer to an earlier one shows nothing about
the set, and a SETATTR of delegated times has no order with the plain
SETATTR, which can be on another slot. An answer to a CB_GETATTR issued
at or before the set, later than the set's time, is ignored even after
the lag ends, as a GETATTR can wait on such a callback across the set.
atime and mtime lag separately.

A plain SETATTR that sets a time to the server's time is noted the same
way. A CB_GETATTR answered before it carries a time that the set has
replaced, which vetting would also accept, and the set replaces any
earlier set's lag rather than leaving it to drop the times that follow.

The delegation is found through its nfs4_file, under fi_lock, which
also guards the lag. The CB_GETATTR path checks for a lag again under
the exclusive inode_lock, so a set noted after its first check still
keeps its time from being applied. A delegation whose holder never set
its times takes no lock for any of this.

The lag also ignores a newer time that is the holder's own: if the
holder takes the set's reply, writes again and sends its times within
the lag, with no CB_GETATTR in between to end it, its newer mtime is
dropped. When the holder returns the delegation, NFSD then stamps the
current time if the holder wrote, unless an earlier SETATTR of delegated
times applied an mtime, in which case the file keeps the set's time.
That takes a backward set, a write and a return within five seconds,
after a delegated time SETATTR; without the lag, any CB_GETATTR answered
across a backward set undoes it.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  |  10 +++-
 fs/nfsd/nfs4state.c | 154 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h     |  23 ++++++++
 3 files changed, 185 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 4b433794e6dc..f87a3d582505 100644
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
 
@@ -1399,12 +1399,16 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		iattr.ia_mtime = setattr->sa_deleg_mtime;
 		if (nfsd4_vet_deleg_time(&iattr.ia_mtime, &dp->dl_mtime, &now)) {
 			iattr.ia_valid |= ATTR_MTIME | ATTR_MTIME_SET | ATTR_CTIME;
-			deleg_mtime = true;
 			iattr.ia_ctime = iattr.ia_mtime;
 			if (nfsd4_vet_deleg_time(&iattr.ia_ctime, &dp->dl_ctime, &now))
 				iattr.ia_valid |= ATTR_CTIME_SET;
 		}
 	}
+	/* A time not sent has no bit to drop, and with seq 0 ends no lag */
+	iattr.ia_valid = nfsd4_deleg_drop_lagging(dp, inode, iattr.ia_valid,
+						  &setattr->sa_deleg_atime,
+						  &setattr->sa_deleg_mtime, 0);
+	deleg_mtime = iattr.ia_valid & ATTR_MTIME;
 	if (!iattr.ia_valid)
 		return nfs_ok;
 
@@ -1533,6 +1537,8 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			status = nfserrno(attrs.na_paclerr);
 		if (status)
 			goto out;
+		nfsd4_deleg_times_set(cstate->clp, &cstate->current_fh,
+				      &setattr->sa_iattr);
 		/*
 		 * A failure inside nfsd_setattr() may follow a partial
 		 * update. nfsd_setattr() can't report which parts were
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index f8174d81f81a..6ca98928a0fa 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -10868,6 +10868,151 @@ bool nfsd4_vet_deleg_time(struct timespec64 *req, const struct timespec64 *orig,
 	return true;
 }
 
+static void nfsd4_deleg_lag_start(struct nfsd4_deleg_lag *lag,
+				  const struct timespec64 *set, u64 cb_seq)
+{
+	lag->set = *set;
+	WRITE_ONCE(lag->cb_seq, cb_seq);
+	lag->until = jiffies + NFSD4_DELEG_LAG;
+	WRITE_ONCE(lag->active, true);
+}
+
+/*
+ * Can @lag drop a holder time? Only while it lasts, or if a CB_GETATTR
+ * was issued before its set. Read without fi_lock, so that a delegation
+ * whose holder never set its times takes no lock to apply them.
+ */
+static bool nfsd4_deleg_lag_started(const struct nfsd4_deleg_lag *lag)
+{
+	return READ_ONCE(lag->active) || READ_ONCE(lag->cb_seq);
+}
+
+/**
+ * nfsd4_deleg_times_set - note a delegation holder's plain time set
+ * @clp: the client that sent the SETATTR
+ * @fhp: filehandle of the file whose times it set
+ * @iattr: the iattr that nfsd_setattr() applied
+ *
+ * A plain SETATTR of time_access or time_modify, by the holder of a
+ * timestamp delegation on the file, can move the time back (e.g. root
+ * running touch -d). The Linux client takes the new time into its own
+ * copy only once it processes the reply, so a CB_GETATTR answered before
+ * that carries the older, later time. It is later than the grant-time
+ * value, passes vetting, and would be applied over the set. So for a
+ * while after the set, ignore a holder time later than the set's (see
+ * nfsd4_deleg_drop_lagging()). A set to the server's time is noted too:
+ * a CB_GETATTR answered before it carries a time the set has replaced,
+ * and the set replaces any earlier set's lag.
+ *
+ * The time noted is the inode's, read under inode_lock: it is what the
+ * set applied, after truncation, and if sets race, what the last of them
+ * left.
+ */
+void nfsd4_deleg_times_set(struct nfs4_client *clp, struct svc_fh *fhp,
+			   const struct iattr *iattr)
+{
+	struct inode *inode = d_inode(fhp->fh_dentry);
+	struct timespec64 atime, mtime;
+	struct nfs4_delegation *dp;
+	struct nfs4_file *fp;
+
+	if (!(iattr->ia_valid & (ATTR_ATIME | ATTR_MTIME)))
+		return;
+	fp = nfsd4_file_hash_lookup(fhp);
+	if (!fp)
+		return;
+	/* No delegation for the set to lag behind */
+	if (list_empty(&fp->fi_delegations))
+		goto out;
+	inode_lock_shared(inode);
+	atime = inode_get_atime(inode);
+	mtime = inode_get_mtime(inode);
+	spin_lock(&fp->fi_lock);
+	list_for_each_entry(dp, &fp->fi_delegations, dl_perfile) {
+		if (dp->dl_stid.sc_client != clp ||
+		    !deleg_attrs_deleg(dp->dl_type))
+			continue;
+		if (iattr->ia_valid & ATTR_ATIME)
+			nfsd4_deleg_lag_start(&dp->dl_atime_lag, &atime,
+					      dp->dl_cb_fattr.ncf_issue_seq);
+		if (iattr->ia_valid & ATTR_MTIME)
+			nfsd4_deleg_lag_start(&dp->dl_mtime_lag, &mtime,
+					      dp->dl_cb_fattr.ncf_issue_seq);
+		break;
+	}
+	spin_unlock(&fp->fi_lock);
+	inode_unlock_shared(inode);
+out:
+	put_nfs4_file(fp);
+}
+
+/*
+ * Does holder time @t lag a plain set? A time later than the set's is
+ * ignored while the lag lasts. A time at or before it shows that the
+ * holder has the set, and ends the lag, but only if it answers a
+ * CB_GETATTR issued after the set. An answer to an earlier one may have
+ * been taken before the set, whatever its time, and a time later than
+ * the set's from one is ignored even after the lag has ended: a GETATTR
+ * can wait on such a callback across the set. @seq is the issue
+ * sequence of the CB_GETATTR that answered @t, or zero for a SETATTR of
+ * delegated times, which has no order with a plain SETATTR on another
+ * slot and so never ends the lag. Caller holds fi_lock.
+ */
+static bool nfsd4_deleg_time_lags(struct inode *inode,
+				  struct nfsd4_deleg_lag *lag,
+				  const struct timespec64 *t, u64 seq)
+{
+	struct timespec64 ts = timestamp_truncate(*t, inode);
+	bool later = timespec64_compare(&ts, &lag->set) > 0;
+
+	if (seq && seq <= lag->cb_seq)
+		return later;
+	if (lag->active && time_after(jiffies, lag->until))
+		WRITE_ONCE(lag->active, false);
+	if (!lag->active)
+		return false;
+	if (later)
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
+ * Both times are checked even if @valid doesn't set them, since one at or
+ * before a set's can end its lag. See nfsd4_deleg_times_set().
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
@@ -10951,6 +11096,10 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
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
@@ -11015,6 +11164,11 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 		attrs.ia_valid = cb_getattr_drop_unchanged(inode, dp, &attrs,
 							   &cb_atime, &cb_mtime,
 							   &now);
+		/* So can a plain set, noted under inode_lock */
+		attrs.ia_valid = nfsd4_deleg_drop_lagging(dp, inode,
+							  attrs.ia_valid,
+							  &cb_atime, &cb_mtime,
+							  cb->seq);
 		if (!(attrs.ia_valid & (ATTR_ATIME | ATTR_MTIME)))
 			goto out_unlock;
 	}
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index aae64a166c34..5b3d481034d3 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -240,6 +240,20 @@ struct nfs4_cb_fattr {
 	u64 ncf_cur_fsize;
 };
 
+/*
+ * A holder's plain set of a delegated time, which the holder's own times
+ * can lag behind for a while (see nfsd4_deleg_times_set()). Under fi_lock.
+ */
+struct nfsd4_deleg_lag {
+	struct timespec64	set;	/* the time the set left in the inode */
+	u64			cb_seq;	/* last CB_GETATTR issued before it */
+	unsigned long		until;	/* jiffies when the lag ends */
+	bool			active;
+};
+
+/* How long a holder time may lag the holder's plain time set */
+#define NFSD4_DELEG_LAG		(5 * HZ)
+
 /*
  * FIXME: the current backchannel encoder can't handle a send buffer longer
  *        than a single page (see bc_malloc/bc_free).
@@ -362,6 +376,9 @@ struct nfs4_delegation {
 	/* CB_GETATTR times last applied, before clamping (inode_lock) */
 	struct timespec64	dl_cb_atime;
 	struct timespec64	dl_cb_mtime;
+	/* The holder's last plain time sets */
+	struct nfsd4_deleg_lag	dl_atime_lag;
+	struct nfsd4_deleg_lag	dl_mtime_lag;
 
 	/* For dir delegations */
 	u32			dl_notify_mask;
@@ -387,6 +404,12 @@ static inline bool deleg_attrs_deleg(u32 dl_type)
 
 bool nfsd4_vet_deleg_time(struct timespec64 *cb, const struct timespec64 *orig,
 			  const struct timespec64 *now);
+void nfsd4_deleg_times_set(struct nfs4_client *clp, struct svc_fh *fhp,
+			   const struct iattr *iattr);
+unsigned int nfsd4_deleg_drop_lagging(struct nfs4_delegation *dp,
+				      struct inode *inode, unsigned int valid,
+				      const struct timespec64 *atime,
+				      const struct timespec64 *mtime, u64 seq);
 
 #define cb_to_delegation(cb) \
 	container_of(cb, struct nfs4_delegation, dl_recall)

-- 
2.56.1

