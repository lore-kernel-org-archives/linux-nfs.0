Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991535;
	b=C5CamqTmB8UwQBDtT8CebK/oJrLwwh9rvW08FxvcnIkP0vF+0XuewhcJ9cpbJ5lvdZId
	 tsZAeIv3XkBWjBxUqP6hfIvSPPlNI7k0B9YNjBSwn1f4hkzmpv965LW21G5b0UT+Vj496
	 nR0fDVtqHeKH9taQ10/DIE7rLkakHL/GZh7WR253YeHyOenvvbXqUKRhYjs0X/l6tqUBK
	 FWc+q8hDHXgtKRO9aECxO7eC8TVm5VDnmcLbPrfqM/fpFSvTTAFJzxInVtLepcQN0p1Gj
	 p9Z0Am1SpF3UOnrbtFZYjwb/WQ7s9J86fmuhqB5jzZKVK4xN6Bc8Vpn54d/iY2u5k+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991535;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g7torrQRlhNeTNfLrRpq0D7xPNac1eJo0N+AhPaqY0g=;
	b=4Kmu4XtHzfE8P9LflLEpFnIyIX1CrRdd8k1VLKUsLdIJ5sGClz+luszG/trOwYtqJQML
	 hEZ7Yec6fqn3Qd1rhfEpRBtlvLQjRdkp/1Xs161Jd3327587oXsXiIdbzKgLC6gRoC5N+
	 xHjMv0/KF4gjeRb/gfuQr+YxQ7iRatD3Cw5uJ0qbBcvNb2qEINsBgturNiRUb0ffYf+R7
	 4u4G36/xAqG1AGVki2l80T/agj/CHDv4gz7ol8a7XTTlXw/48rj1zN6aybr7Nab46zr+x
	 h6OBJy8WU1gK83Hq+zQQC005VW7L9T1q3MASOHoyzChpoaKSas2mIy4SjuAvLgHfreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etwUIbaz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8606606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etwUIbaz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B0B1F00A13;
	Fri, 11 Dec 2026 12:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991534;
	bh=g7torrQRlhNeTNfLrRpq0D7xPNac1eJo0N+AhPaqY0g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=etwUIbaz3/WBmA3fvUZriziSrOKEQH/QM6K6zyRNPf65IQR1pEuaA7rs0l0CmiVp5
	 2bHtgwL2POIdDbgQdYfr7sFzYhQL6Y7ruUDNxX9WuuBsSeOqIety/XMkz1xOvT4Jv7
	 P55welJIs0IvYCWzjpHvH1yjM6B8gSIl5Bia1MeFW+IlEtYYVRhb3fMeuqioahXU8H
	 llBbSUH9To2XbYW3pXKRBB4xf81JRTRTtvw0dFL/9r/Oxrbp4sU6dqvyZld88jdg2h
	 V+obKObDlLjbflIC2SQhupoYhfXAmMPmRh6J7ahU/9Ao3M3t5G95aDQjzgyuIJQ+2J
	 IlhUARktKl4TQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 07:18:40 -0500
Subject: [PATCH v4 3/5] NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation
 written by LOCALIO writes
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
Message-Id: <20261211-localio-deleg-v4-3-6aeec7255516@kernel.org>
References: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
In-Reply-To: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6902; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=EmSaO/EQZmYCuuLkD/onq31smKLnIiVqA2PPWut5nDw=;
 b=owEBbAKT/ZANAwAKAQAOaEEZVoIVAcsmYgBrG+optx03FifS194aEizsVWu+qcW0m8yDeGnsW
 RXWiGq1ivGJAjIEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxvqKQAKCRAADmhBGVaC
 FRakD/dPKJCybq7ME9lEGgbN0ACdyDppIFMAhET4+HbSawniTwBNYtkQZqnyv0uVGlVmbbnME7q
 4m7qrtS5gKrMkoQvNq5DQSOvclPkjMPNej1TGpv9zOPcTdR7LqPmXtDkbL0E7qNcWY5ZVk/so/7
 huTE9O21RjgOAcbLGjTcE3H5T5M5CZkHoaklJbDj9aIkKd6eEKMlC13d2ubjQV7CskgqFMb+YAU
 V7TZ3ylpUQqCmkjCFTJlyPLu0IMzOC+Qjbr2So7ugUauMo/6GCTWghX8vKTqK++Qsob3GLYGKzb
 gHdC3x235YVVXB4EgMKGoMM2LcEQ1kpa+5XmL6FnfS/qL4J6RCqP7EgxI1jSnZNonx/TOXprjt3
 hi+bW4gNh/Sn1eH1lppQtMPOZQN+rIgRWDeVVBjOYebIAqgHx36JtM9lbE6tqbshwSPzrXq2AjF
 FKPGoG/xCitJTVa+B4HM6wfw2qjfzUDGSLrX3XqCp5m9Y/oEnD8N8qyWfXDeSU85J5dsaL8Y8v+
 PXu928yw+J2e7+TBTk7dJo6RH3bndwAPE/96BMT5uLQipvghVN0TCkctu+Gknf5Z9ou0dADbYld
 /PlEQGE3Slq75FceQx2YYroHxSr3qEaumKTqAieQtELsL0RU8hJAbSTQYdWISjjm4rDX5u6vGkX
 7jcf7tr2shxf0
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfsd grants a delegation with delegated timestamps by setting
FMODE_NOCMTIME on the delegation's file, so writes through that file
don't set the times. When the delegation is revoked, or returned
without the times, nfsd4_finalize_deleg_timestamps() sets them, but only
if the delegation was marked written. nfsd4_write() marks it. LOCALIO
writes go to the file directly, so nothing does, and the times are left
stale.

A LOCALIO write can go through the delegation's file. nf_may is an
unsigned char, so NFSD_MAY_LOCALIO (0x2000) doesn't survive in it, and a
LOCALIO open can share the nfsd_file of nfsd's own NFSv4 opens for the
same user. The NFS
client caches the nfsd_file in its open context, so a write delegation
granted later, by an OPEN for the same client, sets FMODE_NOCMTIME on a
file that the context keeps writing to without opening it again, and
without breaking a lease.

So mark the delegation when the write happens, not when the file is
opened. Add an nfsd_file_mark_written() LOCALIO operation, and have
nfs_local_call_write() call it before writing through a file that has
FMODE_NOCMTIME set. nfsd marks the WRITE_ATTRS_DELEG delegation whose
lease is on that file. Reads, including reads through a file opened for
writing, don't mark it.

The mark is made before the write and ordered before the VFS tests
FMODE_NOCMTIME, which nfsd4_finalize_deleg_timestamps() clears before
it tests the mark: either the write sets the times itself, or the
delegation is found written.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c           |  8 ++++++++
 fs/nfsd/localio.c          | 13 +++++++++++++
 fs/nfsd/nfs4state.c        | 36 ++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h            |  4 ++++
 include/linux/nfslocalio.h |  1 +
 5 files changed, 62 insertions(+)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 7f8d794581a3..53c32d8a2401 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -998,6 +998,14 @@ static void nfs_local_call_write(struct work_struct *work)
 
 	current->flags |= PF_LOCAL_THROTTLE | PF_MEMALLOC_NOIO;
 
+	/*
+	 * A delegation with delegated timestamps keeps writes through this
+	 * file from setting the times. Tell nfsd, so that it sets them if
+	 * the delegation is revoked or returned without them.
+	 */
+	if (unlikely(READ_ONCE(filp->f_mode) & FMODE_NOCMTIME))
+		nfs_to->nfsd_file_mark_written(iocb->localio);
+
 	file_start_write(filp);
 	n_iters = atomic_read(&iocb->n_iters);
 	for (int i = 0; i < n_iters ; i++) {
diff --git a/fs/nfsd/localio.c b/fs/nfsd/localio.c
index 4630b14e7089..bfa5e0479719 100644
--- a/fs/nfsd/localio.c
+++ b/fs/nfsd/localio.c
@@ -131,6 +131,18 @@ nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 	return localio;
 }
 
+/**
+ * nfsd_file_mark_written - say that a LOCALIO write won't set the times
+ * @nf: nfsd_file being written, which has FMODE_NOCMTIME set
+ *
+ * Called before a LOCALIO write through @nf, when its file has
+ * FMODE_NOCMTIME set because of a delegation with delegated timestamps.
+ */
+static void nfsd_file_mark_written(struct nfsd_file *nf)
+{
+	nfsd4_deleg_file_written(nf->nf_file);
+}
+
 static void nfsd_file_dio_alignment(struct nfsd_file *nf,
 				    u32 *nf_dio_mem_align,
 				    u32 *nf_dio_offset_align,
@@ -148,6 +160,7 @@ static const struct nfsd_localio_operations nfsd_localio_ops = {
 	.nfsd_file_put_local = nfsd_file_put_local,
 	.nfsd_file_file = nfsd_file_file,
 	.nfsd_file_dio_alignment = nfsd_file_dio_alignment,
+	.nfsd_file_mark_written = nfsd_file_mark_written,
 };
 
 void nfsd_localio_ops_init(void)
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 55560891b57e..6ae25c293ac9 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -4275,6 +4275,42 @@ static bool nfsd4_localio_breaker_spares(struct nfsd_localio_breaker *b,
 	/* Client IDs are only unique within one server */
 	return b->net == clp->net && same_clid(&b->clid, &clp->cl_clientid);
 }
+
+/**
+ * nfsd4_deleg_file_written - mark delegations written by a LOCALIO write
+ * @f: file about to be written, with FMODE_NOCMTIME set
+ *
+ * nfsd sets FMODE_NOCMTIME on the file of a delegation with delegated
+ * timestamps, so writes through it don't set the times. When such a
+ * delegation is revoked, or returned without the times,
+ * nfsd4_finalize_deleg_timestamps() sets them if the delegation was
+ * written. LOCALIO writes go to @f directly, not through nfsd4_write(),
+ * so the NFS client calls this before each one, whether or not opening
+ * the file broke a lease. Mark the delegation that @f belongs to.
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
+		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
+			WRITE_ONCE(dp->dl_written, true);
+	}
+	spin_unlock(&ctx->flc_lock);
+	/*
+	 * Order the mark before the write tests FMODE_NOCMTIME. Pairs with
+	 * the smp_mb() in nfsd4_finalize_deleg_timestamps().
+	 */
+	smp_mb();
+}
 #else
 static struct nfsd_localio_breaker *nfsd4_localio_breaker_find(void)
 {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 11d426c12772..67e76c1537d3 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1023,6 +1023,7 @@ void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
 				 struct nfsd_localio_breaker *b);
 void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b);
+void nfsd4_deleg_file_written(struct file *f);
 #else
 static inline void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1048,6 +1049,9 @@ static inline void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
 static inline void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b)
 {
 }
+static inline void nfsd4_deleg_file_written(struct file *f)
+{
+}
 #endif
 
 /* grace period management */
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 73bb60606251..847bd99f404f 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -83,6 +83,7 @@ struct nfsd_localio_operations {
 	struct file *(*nfsd_file_file)(struct nfsd_file *);
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,
 					u32 *, u32 *, u32 *);
+	void (*nfsd_file_mark_written)(struct nfsd_file *);
 } ____cacheline_aligned;
 
 extern void nfsd_localio_ops_init(void);

-- 
2.56.1

