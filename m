Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598716;
	b=FCUmvbpcY46Sa8/nXBc+h0a+xCjPOw1xwvhuFNiod96OlgGRA+CfLJne8p7/XYsC+6QL
	 6wc5pdW5Rho3kfCLOLJI1LBIxTqMnfEonpAaxCWKUgpzjw19GTSPiDq+qRBjp3UGuUst3
	 2YrAkK76LMHG0ZfuvSpfFaD2e9QjApUYBDhgjY/VW5AKkiCiOdjX6GzX1Wm0RUWF2TjjN
	 GdRx+YJ2qh8B4NxXzEc2HbH0gZyZK1P4Av8bYzsS3mVekZpDNMKvi4eElxLFRX6E3Duq8
	 I2joLe/odPtOBn7xLQN8DIfvAwK8rXxCmQy3uXa6rHSSVsfY5FzwYO3Mphlc/vBlo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598716;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fmScAaugBbBbIrhQGgW+4OvA91p5uIXPYgvICJ6aICw=;
	b=spyGaC48IrqF5ipTRgErfXIzx8gwwaOeo2JHalD8ObZ7mnMl1/jPuW9eeZ8vgCoyRwWC
	 +F9Zmnlu5EZ8LA65PqocwtZjujRGjn/Bh/a4tXtmfFAtnsFHjUE4cuwT6XlSXNl02f3Kp
	 QF317lYWdT40Vy+UapjjF/fWriAxZ8/4Q69qy1JCX/vymLhu47n2kfMYrHmT4w6E7NN8o
	 knshlHLmQf5icYt6GgZ+wh/MKv9Q8anbI4YDMzMMwhKCZ2lfaUh2GfaE0XijW97pEx60N
	 1F1z4RvsGUvJMPECGvypEYIfJUCIWTlnbRudViWLJrka21QKmHp2XR/75Z9IJv5xXYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX3S6I2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A452606A69C;
	Fri, 18 Dec 2026 12:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX3S6I2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620551F000E7;
	Fri, 18 Dec 2026 12:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598716;
	bh=fmScAaugBbBbIrhQGgW+4OvA91p5uIXPYgvICJ6aICw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CX3S6I2nGp5V6M6Fy/7wIflI4U4S/a/ew8IDq6TFft32fLjrJ8cer9JwzsI8TRyEe
	 mLfbVk/A04KEFxACjghcdpoFK2RXh6d3qM3STL16q6uRhucLd8W/fy+KV2vDn7nViV
	 saMo0R10YpRnQOjgoyAkWc1R64d4ZYsrj1GKAD+uBiKU0hDdWQDp6xELg27tuRZFNP
	 6wOwQYtAZ5DszBYMzDxQIGc3pM6bGro6evHyzYTsLA+rJQE+RMt7hm9Keqx4huiu3z
	 hha9WDMxaXs/yUMDKmwvkvCBpU2Gi7JhoDAll1uTudEXB3mmZg69PSTvaOgyMqAk6A
	 YErks8WmU3sUg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:16 -0500
Subject: [PATCH v4 11/13] nfsd: recall a timestamp delegation before its
 holder's plain time set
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
Message-Id: <20261218-delegts-wt-v4-11-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9756; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Hvge6KJXJ4QK4Vk8zwK1M9WzA2q9cDJZrwJm6bw/UQI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3vceCYSK1CQhSqlla26m9Mi5HlS/rcOWDF3
 YRlSL1Um9iJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7wAKCRAADmhBGVaC
 FWwsD/4jDWB7p7NkfXYrMcbzq1ZVb7TFJhmibLHiEpGaMHt8pXhG5EghqCv/EwZKbCmwtxf1fYI
 Qr9nfszkOOG9u5XAmDxYwv+7CkMrQbh+g0ngVGNRs16Eqt9w/tjiDK4zys/KGiT/OUk6PO15+fK
 +ATd3tnXbi70Ay48WhHVyUtTQ0SsT5wv4lB8j2sFV3pB8qnw5YokSzZA/USjy7HaVdKm6tIzVFs
 McjbsAq14QYGPRGLmwR2o4dvQbVUTZ3prtHMKz3+b4Dtw1HzwZWncd82Xma9SM3PNb6kQO2ALtV
 30cgczdhofMPFlXIVVCYkKbSsrSioak1ysenZGY0ykCHTlAgBTcWE6X0yYsui4316R+Z70R/uWq
 MkAKVXrDm/0T9wBpD/WBVqC6H4QMjKbsEQ8Gb4r3HdYWUBB7ExLqh3uLOpERm9cV7wYyJVvssW3
 F1aMVumSWUZWMyItv+nOCQRD0a6/9BZuOh7JE+eBkY1Z8KLJv3NuS0aaWEKeyssByT2zDZGDdJC
 xi4IdBJfCXd6poehDQulblyFyOG5uEq2P5Q8WEp9hyKd8KMS/QBE3WTY6oCVZ42cMMQb3Ug2E3E
 0e5qPkF3XSmtRkDzmGtch122L/TFlh2QGDaW+xDYob5AWS66kuv6rORts2Bh2xuHm//AC9UHF0Y
 44SojUV/XQZK+Bw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A plain SETATTR of time_access or time_modify, by the holder of a
timestamp delegation (e.g. root running touch -d on a file it doesn't
own), can move a time back or forward. The Linux client takes the new
time into its own copy only once it processes the reply, so a CB_GETATTR
answered before that carries the older time. Holder times are vetted
against the grant-time values, which the stale time is later than, so it
is applied over the set and undoes it. A SETATTR of delegated times sent
before the reply arrives does the same. NFSD can't tell when the holder
has taken the reply: the backchannel has no order with the fore channel,
and a SETATTR of delegated times can be on another slot.

The holder's own SETATTR doesn't break its lease, since
nfsd_breaker_owns_lease() lets it through. So recall the delegation from
nfsd4_setattr() before the set, as a conflicting access would. The
holder returns the delegation, sending its times with DELEGRETURN. As
nfsd_setattr() does for another client's delegation, wait up to 30ms for
the return, and then make the set, which applies with no delegation
left. If the return doesn't come in time, return NFS4ERR_DELAY, and the
holder retries the set once it has returned the delegation.
cb_getattr_update_times() already drops CB_GETATTR times once the
delegation is unhashed, and a SETATTR of delegated times sent after the
return fails on its stateid. The recall sets fi_had_conflict, as any
recall does, so no new delegation can be granted on the file before the
retry. A set to the server's time is recalled the same way: a CB_GETATTR
answered before it carries a time that the set replaced, which vetting
can also accept.

Recall only once the checks nfsd_setattr() makes for the times pass, so
that a set that would fail, such as an explicit time from a user who
doesn't own the file, recalls nothing. Don't recall for a SETATTR that
also sets delegated times: those need the delegation, so a retry after
the return could never succeed. Once the recall has been sent, a retried
SETATTR doesn't send another: dl_time is set, and the laundromat revokes
the delegation if it isn't returned. Check for a lease on the file,
without locking, before anything else, so that a plain time set on a
file without one costs no more than before.

The Linux client sends a plain time set while it holds a timestamp
delegation only when the caller doesn't own the file. It applies an
owner's set to its own copy of the times. So the cost of the recall, and
of the DELAY retry when the return takes longer than the wait, falls
mainly on root restoring other users' files, as tar or rsync -a do.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 40 +++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c | 69 ++++++++++++++++++++++++++++++++++++++++++++++++++---
 fs/nfsd/state.h     |  2 ++
 3 files changed, 108 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 67c2d50df319..286c29b6f86d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1429,6 +1429,27 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	return nfserrno(host_err);
 }
 
+/*
+ * Would nfsd_setattr() let the caller set the times in @valid? The same
+ * checks, made before a time set recalls the caller's own delegation, so
+ * that a set that will fail doesn't recall it.
+ */
+static bool nfsd4_may_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,
+				unsigned int valid)
+{
+	int accmode = NFSD_MAY_SATTR | NFSD_MAY_OWNER_OVERRIDE;
+
+	/* An explicit time takes ownership, as setattr_prepare() checks */
+	if (valid & (ATTR_ATIME_SET | ATTR_MTIME_SET)) {
+		if (!inode_owner_or_capable(&nop_mnt_idmap,
+					    d_inode(fhp->fh_dentry)))
+			return false;
+	} else {
+		accmode |= NFSD_MAY_WRITE;
+	}
+	return fh_verify(rqstp, fhp, 0, accmode) == nfs_ok;
+}
+
 static __be32
 nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	      union nfsd4_op_u *u)
@@ -1521,6 +1542,25 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 					   setattr->sa_acl, &attrs);
 		if (status)
 			goto out;
+		/*
+		 * A holder's copies of its delegated times stay stale until
+		 * it takes this reply, so have it return the delegation
+		 * before setting them. Not when the request also sets
+		 * delegated times: they need the delegation, so a retry
+		 * after the return could never succeed. As nfsd_setattr()
+		 * does for another client's delegation, wait briefly for
+		 * the return, so that a prompt holder needn't retry.
+		 */
+		if (!deleg_bits &&
+		    (setattr->sa_iattr.ia_valid & (ATTR_ATIME | ATTR_MTIME)) &&
+		    nfsd4_deleg_present(inode) &&
+		    nfsd4_may_set_times(rqstp, &cstate->current_fh,
+					setattr->sa_iattr.ia_valid) &&
+		    nfsd4_recall_own_deleg_times(cstate->clp, inode) &&
+		    !nfsd_wait_for_delegreturn(rqstp, inode)) {
+			status = nfserr_jukebox;
+			goto out;
+		}
 		save_no_wcc = cstate->current_fh.fh_no_wcc;
 		cstate->current_fh.fh_no_wcc = true;
 		status = nfsd_setattr(rqstp, &cstate->current_fh, &attrs, NULL);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 92c6e535a084..e3c22a6e01c9 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1727,7 +1727,7 @@ unhash_delegation_locked(struct nfs4_delegation *dp, unsigned short statusmask)
 		atomic_inc(&dp->dl_stid.sc_client->cl_admin_revoked);
 
 	/* Ensure that deleg break won't try to requeue it */
-	++dp->dl_time;
+	WRITE_ONCE(dp->dl_time, dp->dl_time + 1);
 	spin_lock(&fp->fi_lock);
 	list_del_init(&dp->dl_perclnt);
 	dp->dl_stid.sc_client->cl_deleg_count--;
@@ -6559,7 +6559,13 @@ nfs4_share_conflict(struct svc_fh *current_fh, unsigned int deny_type)
 	return ret;
 }
 
-static bool nfsd4_deleg_present(const struct inode *inode)
+/**
+ * nfsd4_deleg_present - check without locking for leases on a file
+ * @inode: the file
+ *
+ * Return: true if @inode may have a lease, such as a delegation's.
+ */
+bool nfsd4_deleg_present(const struct inode *inode)
 {
 	struct file_lock_context *ctx = locks_inode_context(inode);
 
@@ -6665,7 +6671,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
 	 */
 	spin_lock(&nn->deleg_lock);
 	if (delegation_hashed(dp) && dp->dl_time == 0) {
-		dp->dl_time = ktime_get_boottime_seconds();
+		WRITE_ONCE(dp->dl_time, ktime_get_boottime_seconds());
 		list_add_tail(&dp->dl_recall_lru, &nn->del_recall_lru);
 	}
 	spin_unlock(&nn->deleg_lock);
@@ -6799,6 +6805,63 @@ nfsd_break_deleg_cb(struct file_lease *fl)
 	return false;
 }
 
+/**
+ * nfsd4_recall_own_deleg_times - recall a client's own timestamp delegation
+ * @clp: the client sending a plain SETATTR of time_access or time_modify
+ * @inode: the file whose times the SETATTR sets
+ *
+ * A plain time set, by the holder of a timestamp delegation (e.g. root
+ * running touch -d), can move a time back or forward. The holder takes
+ * the new time into its own copy only once it processes the reply, so its
+ * times from a CB_GETATTR answered before that, or from a SETATTR of
+ * delegated times sent before it, are older. Vetting against the
+ * grant-time values can accept them, and they would undo the set.
+ *
+ * The holder's own SETATTR doesn't break its lease, so recall the
+ * delegation here, as a conflicting access would. The caller waits
+ * briefly for the return and then makes the set, or returns
+ * NFS4ERR_DELAY, and the holder retries the set once it has returned the
+ * delegation. Its DELEGRETURN applies its times before the set, and once
+ * the delegation is unhashed, no holder time is applied. The caller must
+ * first check that the set is permitted, so that a request that would
+ * fail recalls nothing.
+ *
+ * Return: true if @clp holds a timestamp delegation on @inode, which is
+ * now being recalled.
+ */
+bool nfsd4_recall_own_deleg_times(struct nfs4_client *clp, struct inode *inode)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct nfs4_delegation *dp;
+	struct file_lease *fl;
+	bool found = false;
+
+	if (!clp || !ctx)
+		return false;
+	spin_lock(&ctx->flc_lock);
+	for_each_file_lock(fl, &ctx->flc_lease) {
+		if (fl->fl_lmops != &nfsd_lease_mng_ops)
+			continue;
+		dp = fl->c.flc_owner;
+		if (dp->dl_stid.sc_client != clp ||
+		    !deleg_attrs_deleg(dp->dl_type))
+			continue;
+		/*
+		 * As __break_lease() does, under flc_lock. Once a recall has
+		 * been sent, dl_time is set and the laundromat revokes the
+		 * delegation if it isn't returned, so a retried SETATTR
+		 * needn't send another. Until then, as when the backchannel
+		 * was down, a retry sends it again.
+		 */
+		if (!READ_ONCE(dp->dl_time))
+			nfsd_break_deleg_cb(fl);
+		found = true;
+		break;
+	}
+	spin_unlock(&ctx->flc_lock);
+	return found;
+}
+
 /**
  * nfsd_breaker_owns_lease - Check if lease conflict was resolved
  * @fl: Lock state to check
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 07aec28a8b49..d33a2a9a58f1 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -387,6 +387,8 @@ static inline bool deleg_attrs_deleg(u32 dl_type)
 
 bool nfsd4_vet_deleg_time(struct timespec64 *cb, const struct timespec64 *orig,
 			  const struct timespec64 *now);
+bool nfsd4_deleg_present(const struct inode *inode);
+bool nfsd4_recall_own_deleg_times(struct nfs4_client *clp, struct inode *inode);
 
 #define cb_to_delegation(cb) \
 	container_of(cb, struct nfs4_delegation, dl_recall)

-- 
2.56.1

