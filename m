Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998039;
	b=hH/okYMIZxld1RAC+uw25kd7VutbCY5eISbSmvg5BB7dJlFVnhNfT2puaqzRjHW1gp82
	 afkPN/X575U2ccNQUotZ8dFRIXqlSvznas0cz126RxaoqQ/WpzRwByn5ageZZWoDUCeqN
	 YzAqRFm+PxzrQlWQhSL4wJwdzz8lypwuriSH9Mjvov4AZsyum1w8KFHfQUiRFoD5EXrQx
	 nuilwbBxarV8acQhqbQA7zRTR/0OqZMEz7+WnJIO6kn2x/dr2fIdYV/PGjKxY8rZIuvXt
	 pPKyB/bZFGlBJnEXg34XL+XP5xxuZGR2b+rBEI86/eF1BbzPLrle6PLJKJMi6Ml48pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998039;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7I5mYXQOfPso8B8+maxUbziob7IhQPPxF65kvIDjhTg=;
	b=IUpqD+w8epvG/M5NzHDkqlZ0XJxouU7RuAenpYt4qaLTYYRGO3f0OvEDwD/qLtUgS00Y
	 zAypSzK4UsGkrX21OG0tbC546CUXx8XLfmNy9V539WQ6QxqlFXL4oZw3wLIO/pZfsVX8b
	 rBYg7M2yyREemygbI7keJigXCiVdB0Tyk41GM6Rf76ATJRp9CmqvAFzSZlZL0RVOnwM+k
	 FnEyP7mSUaOk5LJ2Q5LmoOJ/kiTGCNoEf1NUsDag3Psyn+uTAfUOdC7W5MtoVPeZeAw4P
	 G/4BP+kE524qz7cGSwhRbq4t7ptwPZOwfNICmTqWJmOTfkcQtSSEhwTjH90J++sJ6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy28jy7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3C9606A329;
	Fri, 11 Dec 2026 14:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy28jy7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94211F00A17;
	Fri, 11 Dec 2026 14:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998038;
	bh=7I5mYXQOfPso8B8+maxUbziob7IhQPPxF65kvIDjhTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jy28jy7Uh5PBZ/uiZiNcj5AH7TSwh7ssIlcjAS5fhMXjvtMj68maPSiIFxGmZCVcj
	 bL363EuOfhUZVtZG1//f9YuMJfzk/YW7c8OCSvHHBGy96Nkjr6tGCKKSAkSBsrAk7F
	 0EbTsXLWyADl2MVIHSk8U/vXD6kzktztZsoQZvjzNW1Vgy7a0FmzZrFrXndlBq7/Jf
	 tMq0cpoCvx/S/LzHa/QjBWzkgFcTdHMFBgPJm3E8RT51aJ+OzU90NIgqaQUYexy6rW
	 632YAyyFp6zZzNttk4AndyOBt3RCOmvfpJ1KZYWNEpBvCydXyqqnmrlEGxDmFvO8BZ
	 XBWo4YNEhkMdg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:27 -0500
Subject: [PATCH v2 21/23] NFS: don't throttle the writeback that a recall
 waits for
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
Message-Id: <20261211-nfs-write-congestion-v2-21-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10859; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=n0OTRX3KiRzdunQXMw8yoJSsoTdrEqOBgbd1om14auc=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN++gL7hhDDRXA9BJrrR6V7mGuiAXDDK4fFl
 RACHjV6N1uJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfgAKCRAADmhBGVaC
 FddWEADQLPRotPnhdpfRg++xWP0jOUurGok5CjTXlVDO7PVV8k4450QttKwalKvnVtyvfbfZ9Y3
 PyIJ33c+OvbmZb/elDJH5c2GNoJbv0QjVAGea9i9GBTPDk+ubzGozMUpfbCvZY+WvZR3P96Wmmx
 F3G1t5rzJraZX86GktTpUL02D+tQlc0v9yavwdX8PikWjn9PZz2zjz9lyTqcrgiFLJ3Ykng9FPw
 2J4jzJYpMovz3/RdGYlV6W4hRDe8nTiVrmcFc947c6RT9cPswnbfeI4bxL+qBmxKpy3sbVl3h/Z
 E8p0F5vxxpiiuz/tIFI/9ohDEnHY+WAPkjUDhn3zVA+yXXEYDKWVgpxmt09iUPGkOI3a4OeDJoA
 JvSmUbuB/PWojWUbk6CfBlE+mjgBrlt3vAF7bumD1lZGGp9jjNWPR+d5hTWnMp6Cx+FFvV8g6jx
 YPS7rqrvJMETkzhxB3QzKySyyhVRR+onuX3rTmHLOIh12StfShXtKGXNJkjgHCb8g93aXTaAW15
 HdKPc+iHEuRyqC+nUKfW+CtsqSPYaKZ+u62dgxAJV9i/g3k3gFetcQ4PhZwLqsh4Hrk4M+cet9t
 CXYmoekcVb4Qs14UaJRs4K1S9P7CU1aD7QtcOzLeydYzhiaCF8JD7LYEHsIXLsTaLv50GYc5aWn
 Yk50kEOQa2q0yuw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When the server recalls a write delegation, the other client's OPEN is
held off with NFS4ERR_DELAY until the DELEGRETURN, which now waits for
the file's writeback. That writeback is throttled like any other, so a
client that writes to the same server keeps it congested, and the
recalling client waits behind every other file's data.

So once a recalled delegation's return is deferred, have the
nfs_flush_async() work item write the file back without throttling: a
flush context marked unthrottled makes nfs_writepages() neither wait
nor stop at congestion. Its WRITEs are still charged to the client, so
other writers wait for them instead. NFS_INO_FLUSH_UNTHROTTLED on the
inode asks the work item for this, and each pass looks at it; the
delegation code clears it when the return goes ahead. A pass that is
waiting for congestion to clear when a recall comes in carries on once
it has.

NFS_DELEGATION_RECALLED marks a delegation that the server asked for,
set by nfs_async_inode_return_delegation(), which CB_RECALL and the
do_recall paths in nfs4proc.c use, and by nfs4_delegation_held() when a
CB_RECALL finds the delegation held over a REMOVE or RENAME. Returns
that nobody waits for, from the LRU, the watermark or CB_RECALL_ANY,
stay throttled, so that a burst of them can't push the data in flight
past the congestion limit. If a recall comes in while such a return is
pending, its writeback is switched over.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 28 +++++++++++-----------
 fs/nfs/delegation.c                          | 35 ++++++++++++++++++++++++++--
 fs/nfs/delegation.h                          |  1 +
 fs/nfs/nfstrace.h                            |  3 ++-
 fs/nfs/write.c                               |  8 +++++--
 include/linux/nfs_fs.h                       |  1 +
 6 files changed, 58 insertions(+), 18 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 0a5a94df2b1c..28cc078aa8f4 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -82,19 +82,21 @@ and once the server is congested it hands the remaining dirty data to a
 background work item, which is throttled as usual. When the delegation
 is returned, the data written before the last such close() is written
 back and committed before the delegation goes, so that other clients
-opening the file afterwards see it. On a mount with nocto, the
-delegation is returned without waiting. Data that the client is still
-gathering into a WRITE is not counted, and O_DIRECT writes are neither
-counted nor throttled. Writeback of a single page that the client starts
-itself, for example before it reads the page, writes to it through
-another open file, or releases it, is counted but never waits. A value
-of 0 makes each writer wait after every WRITE until all WRITEs in flight
-to that server have completed. If one folio of the page cache needs
-several WRITEs, because it is larger than wsize, the writer waits only
-after the last of them. fsync(), close() and sync() don't wait after the
-last WRITE they send, since they go on to wait for their own WRITEs
-instead, but they can wait just before it, if that WRITE finishes a
-folio whose earlier WRITEs found the server congested.
+opening the file afterwards see it. If the server recalled the
+delegation, so that another client is waiting for it, that writeback is
+not throttled. On a mount with nocto, the delegation is returned without
+waiting. Data that the client is still gathering into a WRITE is not
+counted, and O_DIRECT writes are neither counted nor throttled.
+Writeback of a single page that the client starts itself, for example
+before it reads the page, writes to it through another open file, or
+releases it, is counted but never waits. A value of 0 makes each writer
+wait after every WRITE until all WRITEs in flight to that server have
+completed. If one folio of the page cache needs several WRITEs, because
+it is larger than wsize, the writer waits only after the last of them.
+fsync(), close() and sync() don't wait after the last WRITE they send,
+since they go on to wait for their own WRITEs instead, but they can wait
+just before it, if that WRITE finishes a folio whose earlier WRITEs
+found the server congested.
 
 All mounts of one server that use the same server address, NFS version
 and minor version, transport protocol, network namespace and transport
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index df2251cd2251..3ef467ed33a4 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -672,6 +672,7 @@ static void nfs_delegation_wb_work(struct work_struct *work)
 	spin_lock(&delegation->lock);
 	delegation->return_wb = NULL;
 	clear_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
+	clear_bit(NFS_INO_FLUSH_UNTHROTTLED, &NFS_I(inode)->flags);
 	done = wb->done;
 	detached = !delegation->inode;
 	spin_unlock(&delegation->lock);
@@ -740,11 +741,32 @@ nfs_delegation_start_return_clock(struct nfs_server *server,
 	return deadline;
 }
 
-/* A CB_RECALL came in: the server's clock for revoking it is running */
+/*
+ * A CB_RECALL came in: the server's clock for revoking it is running, and
+ * another client is waiting for the return.
+ */
 static void nfs_delegation_recalled(struct nfs_server *server,
 				    struct nfs_delegation *delegation)
 {
 	nfs_delegation_start_return_clock(server, delegation);
+	set_bit(NFS_DELEGATION_RECALLED, &delegation->flags);
+}
+
+/*
+ * A recalled delegation's return has a client waiting for it, so don't
+ * throttle the writeback that the return waits for. If a recall comes in
+ * while an LRU return is pending, switch its writeback over. A pass that
+ * is waiting for congestion to clear when that happens carries on once it
+ * has. Called with delegation->lock held, and return_wb set.
+ */
+static bool nfs_delegation_unthrottle(struct inode *inode,
+				      struct nfs_delegation *delegation)
+{
+	lockdep_assert_held(&delegation->lock);
+	if (!test_bit(NFS_DELEGATION_RECALLED, &delegation->flags))
+		return false;
+	return !test_and_set_bit(NFS_INO_FLUSH_UNTHROTTLED,
+				 &NFS_I(inode)->flags);
 }
 
 /*
@@ -760,9 +782,17 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 {
 	struct nfs_delegation_wb *wb;
 	unsigned long deadline, now;
+	bool start = false;
 
-	if (test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags))
+	if (test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags)) {
+		spin_lock(&delegation->lock);
+		if (delegation->return_wb)
+			start = nfs_delegation_unthrottle(inode, delegation);
+		spin_unlock(&delegation->lock);
+		if (start)
+			nfs_flush_async_start(inode);
 		return true;
+	}
 	deadline = nfs_delegation_start_return_clock(server, delegation);
 	now = jiffies;
 	if (time_after_eq(now, deadline))
@@ -797,6 +827,7 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 	delegation->return_wb = wb;
 	/* No new opens under this delegation: it would collect more data */
 	set_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
+	nfs_delegation_unthrottle(inode, delegation);
 	/* The allocation may have slept */
 	now = jiffies;
 	queue_delayed_work(nfsiod_workqueue, &wb->work,
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index fab88b136309..91924a266b79 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -47,6 +47,7 @@ enum {
 	NFS_DELEGATION_RETURN_OK,
 	NFS_DELEGATION_RETURN_PENDING,
 	NFS_DELEGATION_RETURN_DEADLINE,
+	NFS_DELEGATION_RECALLED,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index faf83e8a075d..7d444ac8c7d3 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -47,7 +47,8 @@
 			{ BIT(NFS_INO_ODIRECT), "ODIRECT" }, \
 			{ BIT(NFS_INO_FLUSH_ASYNC), "FLUSH_ASYNC" }, \
 			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" }, \
-			{ BIT(NFS_INO_WB_NOTIFY), "WB_NOTIFY" })
+			{ BIT(NFS_INO_WB_NOTIFY), "WB_NOTIFY" }, \
+			{ BIT(NFS_INO_FLUSH_UNTHROTTLED), "FLUSH_UNTHROTTLED" })
 
 #define nfs_show_wb_flags(v) \
 	__print_flags(v, "|", \
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 7d87f28dfbf4..689087016ce2 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -843,7 +843,8 @@ static void nfs_io_completion_commit(void *inode)
 
 /*
  * A flush that stops at write congestion instead of waiting for it:
- * nfs_flush_nowait(), and the work items that finish what it leaves.
+ * nfs_flush_nowait(), and the work items that finish what it leaves. With
+ * @unthrottled, it neither waits nor stops.
  * Writeback has to go through do_writepages(), which maintains the bdi's
  * bandwidth estimate, so nfs_flush_mapping() can only hand this to
  * nfs_writepages() through the inode. It is found by task.
@@ -852,6 +853,7 @@ struct nfs_flush_ctx {
 	struct list_head	list;		/* on nfs_inode->flush_ctxs */
 	struct task_struct	*task;		/* task doing the flush */
 	int			how;		/* FLUSH_* flags to add, as wb_priority() */
+	bool			unthrottled;	/* ignore congestion */
 	struct nfs_client	*congested_clp;	/* set if the flush stopped */
 };
 
@@ -930,7 +932,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		nfs_pageio_init_write(&pgio, inode, priority, false,
 				      &nfs_async_write_completion_ops);
 		pgio.pg_io_completion = ioc;
-		pgio.pg_throttle = 1;
+		pgio.pg_throttle = !(ctx && ctx->unthrottled);
 		while ((folio = writeback_iter(mapping, wbc, folio, &err))) {
 			err = nfs_do_writepage(folio, wbc, &pgio);
 			folio_unlock(folio);
@@ -1106,6 +1108,8 @@ static void nfs_flush_async_work(struct work_struct *work)
 		 * lookup is seen by the check below.
 		 */
 		smp_mb__after_atomic();
+		/* A recalled delegation's return waits for this */
+		ctx.unthrottled = test_bit(NFS_INO_FLUSH_UNTHROTTLED, flags);
 		ret = nfs_flush_mapping(inode->i_mapping, &ctx);
 		trace_nfs_flush_async_done(inode, ret);
 		/*
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 060a32fdcf8a..114298d5203a 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -368,6 +368,7 @@ struct nfs4_copy_state {
 #define NFS_INO_FLUSH_ASYNC	(14)		/* async flush queued or running */
 #define NFS_INO_FLUSH_ASYNC_AGAIN (15)		/* async flush requested again */
 #define NFS_INO_WB_NOTIFY	(16)		/* report when writeback ends */
+#define NFS_INO_FLUSH_UNTHROTTLED (17)		/* async flush ignores congestion */
 
 static inline struct nfs_inode *NFS_I(const struct inode *inode)
 {

-- 
2.56.1

