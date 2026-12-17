Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533320;
	b=yGyEuzLp++CQkOGYSgv1nMU3LmCJ6mRG+6HTlg5t+hQdvLilJAVYVaWQYegsw+dX+bfI
	 R4SperZQQLKS0Bldiez/0s+6l/wzy+hl8BqGZq/mUOBdPd+q1DFBhmjmK5d8dHp8TkhgE
	 XJLSIx67KJCPFMPc15oKQvEX4ZfsR7K5fyuoSB/J1O+UOAyW6iY6oLP6q72jp/PajjMBm
	 n3hScZBZFBtGppiA9tcvsTw9BiptSuthfj2PDpzgl3l02z0Sq0qBH3c5uZ3r6XyKjEG/7
	 kNx0MlOcN0EMQkZj2QXGhWB6T6U7Jjr7kVdZKkRCn+tjVuMXGPawSbJddtb2KX1mFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533320;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4Ku2YLd2N8b90snw2E1EH8+aWdrRdjvcbJmcOkQhlF8=;
	b=4QFKcSF0pzxvn/v2O6tHNbdHlX7bQMRdoV4zsDiQDeLh9cOf0fgwCklOLIN4Zs75SkF0
	 ckN8plSXOTX8mIwpujuC+MluUt2O503u/LPuAFjzF7q4y5QZ7sIQlKUH9tDFzYrX3eFAp
	 p9VlO/Wk1pYG7nyOyydBubPJR1gqMNdeBxhnNnFlSpah2zNJGR7w1kKyqjw9scNo7lmd1
	 3U5UKh5QlV+ZF9yWpGN4OhMs5auO4PtMgeG6C7Ivj7KVQVThHGeHdybHTz3P1K4rkND2v
	 i3gisNpaOlONFrUO++/gScMfnPBbYGmVzCclCAWCTs+6QhCnmwJXSPf5XoSEHaQig/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZMuywuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B088260A381B;
	Thu, 17 Dec 2026 18:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZMuywuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756F21F01542;
	Thu, 17 Dec 2026 18:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533320;
	bh=4Ku2YLd2N8b90snw2E1EH8+aWdrRdjvcbJmcOkQhlF8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hZMuywuzk50DlvvmlzOAc7wqF3jZspLkiE7uFRu939gWsWiwYX3kF9Ro2xaSp03w4
	 N7MBiyKCT5s4jmjHBXLnM9lNlLz4m5X5wdExbPbd/aUDrLIXyHqhdOlAF+7IP2583x
	 lGrdVN6B//pyR/2rQcXRj5IgM7ce7n0pmYf+05zVRe9djaImTB2I3rQwLxzfsOH2Gk
	 GlvmsfQUWVRm4UtcJmPDFuPQx85tS8CaorauFOxGFJbuKyYhcFga8LPtmJ81QtHzWe
	 yROXwEtndEvWvOqvZ1IAEOl1Z6UjaKVEg9nO0lUxx8cDFDK1wV65SpWZqKTtgOXVh+
	 9XjQw3Z9AIHcQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:48:22 -0500
Subject: [PATCH v3 6/8] nfsd: recall a timestamp delegation before its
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
Message-Id: <20261217-delegts-wt-v3-6-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
In-Reply-To: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7825; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=oXlEOtVaF9tOcG+G4CI/86oHZLO9qaVbTnszQqpnvUs=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC5/f97/Gf6WmlKMx8NZQvV6wkC5Kzhwpo1nB
 0IrzSn1S7qJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufwAKCRAADmhBGVaC
 FTE8D/9XzrR5W+cmZnZ2lP5usuhC5dYibHfi36c9lm6v800oOz6ILc01EWGcuhemN/98ivG3c6m
 KWo96R14w/g5W1LjCb9om2cVZU1p9xFuCnHBdAByWOx9hIOw2HEJv5k4vUDHdpJr/ljcbSFaZNY
 vc9STlYP3DX6Nd1UeDtlPBcLJrKKFzJiIYBqmriA0brT4daURc8Hrdz/56PYayg6GAmvviGcPae
 L2bksEs87dUuDD2ZivA4H1UV5JEmcHck4FNd1GKyJCIiXWpVBBG0o+sMdW3SZAQ05KCB59IRawq
 CcWi3hXJvpRAEHQyrxXgCq4bEciG/65CfyR+BeHs6s8WBMYP7rX5kTLUR8oFuJigNcmisOSdsiS
 6oAtDfY43mQD46ZaK8sgJtLpMHbjB8w+/GYw4qanE2hjx9yE/lwgRlX5NXdSI7j2agJVOqyrQFu
 TwT239ZctxAs9nZlmF3jAgCernK/Ngr61ZKWrfj1QnkI/6rzF5VrfHXG5kq1Ed1upspoVsQEkOh
 +ZxNf2eG58hBPpQFInngrdRz6QYnMlK4kLgQEd8C4T+RQckqUMClLd3aVUL59+OPA9BYWiWFjsN
 2yQIX6lzJFJ5OpvWtvEwTMBMOQmCHsZ1A6Nh1mnfGSgqIycApekMX/m8yYRLZq3QZHtB0ET7Ul+
 aeHQGA2UGq5KPaw==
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
nfsd4_setattr() before the set, as a conflicting access would, and
return NFS4ERR_DELAY. The holder returns the delegation, sending its
times with DELEGRETURN, and then retries the set, which applies with no
delegation left. cb_getattr_update_times() already drops CB_GETATTR
times once the delegation is unhashed, and a SETATTR of delegated times
sent after the return fails on its stateid. The recall sets
fi_had_conflict, as any recall does, so no new delegation can be granted
on the file before the retry. A set to the server's time is recalled the
same way: a CB_GETATTR answered before it carries a time that the set
replaced, which vetting can also accept.

Recall only once the checks nfsd_setattr() makes for the times pass, so
that a set that would fail, such as an explicit time from a user who
doesn't own the file, recalls nothing. Don't recall for a SETATTR that
also sets delegated times: those need the delegation, so a retry after
the return could never succeed. Once the recall has been sent, a retried
SETATTR doesn't send another: dl_time is set, and the laundromat revokes
the delegation if it isn't returned.

The Linux client sends a plain time set while it holds a timestamp
delegation only when the caller doesn't own the file. It applies an
owner's set to its own copy of the times. So the cost of the recall and
the DELAY retry falls mainly on root restoring other users' files, as
tar or rsync -a do.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 36 +++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c | 57 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h     |  1 +
 3 files changed, 94 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index c4f0d7ccd551..9657b6c265e2 100644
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
@@ -1517,6 +1538,21 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		}
 
 		inode = cstate->current_fh.fh_dentry->d_inode;
+		/*
+		 * A holder's copies of its delegated times stay stale until
+		 * it takes this reply, so have it return the delegation
+		 * before setting them. Not when the request also sets
+		 * delegated times: they need the delegation, so a retry
+		 * after the return could never succeed.
+		 */
+		if (!deleg_bits &&
+		    (setattr->sa_iattr.ia_valid & (ATTR_ATIME | ATTR_MTIME)) &&
+		    nfsd4_may_set_times(rqstp, &cstate->current_fh,
+					setattr->sa_iattr.ia_valid) &&
+		    nfsd4_recall_own_deleg_times(cstate->clp, inode)) {
+			status = nfserr_jukebox;
+			goto out;
+		}
 		status = nfsd4_acl_to_attr(S_ISDIR(inode->i_mode) ? NF4DIR : NF4REG,
 					   setattr->sa_acl, &attrs);
 		if (status)
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 425fab71b3e1..851a2d1b7a4c 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -6745,6 +6745,63 @@ nfsd_break_deleg_cb(struct file_lease *fl)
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
+ * delegation here, as a conflicting access would. The caller returns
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
+	/* As break_lease() does, don't take flc_lock for no lease */
+	if (!clp || !ctx || list_empty_careful(&ctx->flc_lease))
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
index 37be0f9875ac..d01a645e21be 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -387,6 +387,7 @@ static inline bool deleg_attrs_deleg(u32 dl_type)
 
 bool nfsd4_vet_deleg_time(struct timespec64 *cb, const struct timespec64 *orig,
 			  const struct timespec64 *now);
+bool nfsd4_recall_own_deleg_times(struct nfs4_client *clp, struct inode *inode);
 
 #define cb_to_delegation(cb) \
 	container_of(cb, struct nfs4_delegation, dl_recall)

-- 
2.56.1

