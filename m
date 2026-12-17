Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533315;
	b=qdvdw6lQTwlNssEjbNg775TasGcLwz57CMWXULxCmmDgTbVUWSuBt6V9DhOuj59DHyIC
	 nAjnvAVsX/Z9vr+TOkr3cfTxBPkt4M2HR3rRDZAJis8StV0ui9IDdIAFIbS+FquKeOgVi
	 0x9grOqd+CZdKAiRpCLkraMIG32ZzIiCjQFXOi3iA4ze7yNOSxpFEPTwTKI5Vjp0wlTIx
	 JMeOeu7LsqgJdHtoZSCl7RXJ43Y17qxgwDNYHbYNRv3rqU19VTtwsOfqRpuE3xxftBud9
	 V13txjIfkcLT4Q1kuHi1KU63taRLsxZlVVit+U7aFG4QZVXoFaHMaeMEqTw83BF8iGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533315;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IEYpWuE8ofdbN29LBjDZuSkXDo3I2I7w3XDEGNTY4pc=;
	b=SGKnyjBNxhOlMJPYmMUl+0aQXTRRkth8VRkL6qQJtLujFxutM4oySGPJ1DdWqibRIHUa
	 uug1a9v1xqsIpGVxq93t8JeHix2FSoV0yQr4X+84ojQzmixW1WKx7qZoopIvDLsbSkp2I
	 3S53fKVjMO/WkIre/dAAs5bpCAEcOemvRsRCv5ZJ1YEnZcY1SZN3KySDcXlmFfDp095uk
	 qksSQz06uNae54PtETl+R33IWu2WmUyOo58XYbxMHYHIqbr3yoYrp7aFIkvqgtbDDglZI
	 Thiht07H7uA6IxHpDaAv8U6n5NThbxh3/2ipPlfRj3ISN7+KuQUJlIMZiP83ZiS1C5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PCceB/Jb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27503606A69F;
	Thu, 17 Dec 2026 18:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCceB/Jb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5AB1F00AF2;
	Thu, 17 Dec 2026 18:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533314;
	bh=IEYpWuE8ofdbN29LBjDZuSkXDo3I2I7w3XDEGNTY4pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PCceB/JbOuovPeo/1NsnGVfsDvXhUP9USHVaFE+9XctZKR2JmIdAUapUzFP1ZviIH
	 cMOgGdpiB9/H7mxug5RblnHDhiJgUQ3ZKia1xqXH1oN5QhYcVK6CGPj75d/b5Fenuu
	 q6ux6WCVP7AvLwmzYck1BQuuAu1Lp/oWgd4FhWH8hrYcU0B8XckCiezp0A3/O/g2ky
	 jgoHFgUfdVNhJTgnqAXXpR8wLLR5Y9Bb18kvXNfH/4b3IbvbOV2qr4Lsqy5Ef8BLXg
	 37/xo4jzHJh5I3Wf07yMIDSrfmVkvySNwWgL4HnYSR3E9qHIvn2Gx8NRH6Jie4JE/i
	 GNIkspRoKBSgQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:48:17 -0500
Subject: [PATCH v3 1/8] nfsd: don't wait for a frozen filesystem when
 unlocking it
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
Message-Id: <20261217-delegts-wt-v3-1-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
In-Reply-To: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=23763; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=O06rNAyE0TaRf0FM1r0OG/gRwfebjKarafzfBv6qoxQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC5+yzl8MwEpns5kKQfvPm+TUE6EyzQQleWmx
 UdxD2SBbZqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufgAKCRAADmhBGVaC
 FeduEAC33yF+hTYKiCTUCV2c+KVKDdW4PhgHtVd6TMQePHd5ro+qunR07GdVXc7xfZhJzlcbNCS
 Ab62pxEJMGaxNYWkwvUWLWW/eVB5LbxzcbouN1+VBACB9tZfDf4o+Wg2jGFWVMQgFfrkEHo+Sje
 NKp9HJ41rfRl/m3BiLAH+/dXuWoFP9nyYN8TCO6Snutgnc88szJRnhqVod1Q3OjfR2Ilmi8GOZR
 cl3wYHMAo1J1qL7T3nb08Cnt8j+de9h5xypQRFKAWcVlZ45V7q2eQI0s7zz38l6YQ4tISXedJlP
 X4x0bkWuVkU9syOEZnYtWWE1zL4ivlduwnKcbEmjlCFEHB8judAlW1wnwTZyYhxVArRL8Ns4ljX
 XH9EnlCovQkxdJYM21YEN2wG4OPfmwpcqxM1gZ+QOHa0e0a2JdpBuX1LhVT2LAlSjYkM5eGi28o
 3HjQpmnrIumVe0iJJ7tPih5bCNz6BiwXDVoVdOdmFr9ICdtl0xPUQLLcxlxhPFyAtlsy9eVEsFo
 C7cSDcwi9HM7eTwF997Q6K0Q92dA/CgkZEBAOT7h7Rqe4vL8BXujkNcLDOIri+wBQau3xHg1JMK
 tG5AqMMvp16zSKw/uTcyyLdWpJCpDh0etEne+4PgOT9qBa+LKaKoIab44+35Kv5dri6QSeI7h1C
 NV87SvULt3/kSyg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Revoking an open stateid can drop nfsd's last reference to an unlinked
file. nfsd closes files with __fput_sync(), so the final iput runs in
the revoking task, and ext4_evict_inode() waits in sb_start_intwrite()
for the filesystem to thaw. Writing a path to
/proc/fs/nfsd/unlock_filesystem while that path's filesystem is frozen
then blocks until it thaws, holding nfsd_mutex and the stateid's
st_mutex:

  ext4_evict_inode
  evict
  __fput
  nfsd_file_free
  release_all_access
  revoke_ol_stid
  revoke_one_stid
  nfsd4_revoke_states
  write_unlock_fs

NFSD_CMD_UNLOCK_FILESYSTEM blocks the same way. NFSD_CMD_UNLOCK_EXPORT
also closes cached files directly, in nfsd_file_close_export(). Before
revoking anything, unlock_filesystem cancels async COPYs on the
filesystem and waits for their threads, which may themselves be waiting
in sb_start_write() for the thaw.

Return -EBUSY instead when the filesystem is frozen:

- unlock_filesystem refuses up front if it can't get freeze
  protection, before touching locks, COPYs or state.
- nfsd4_revoke_states() and nfsd4_revoke_export_states() get freeze
  protection before they look up each stateid, and hold it until they
  have revoked it and put their reference, either of which can drop the
  last reference to an unlinked file. That covers a freeze that starts
  after the up-front check. If they can't get it, they stop and return
  -EBUSY without a reference to put; stateids already revoked stay
  revoked. While SB_FREEZE_WRITE is held, a freeze can't go on to
  SB_FREEZE_FS, so neither the final iput nor a task holding st_mutex,
  which takes at most SB_FREEZE_FS under it (an OPEN's truncate, the
  final fput of a CLOSE), can wait for the thaw.
- nfsd_file_close_export() holds freeze protection while it closes the
  export's cached files, and returns -EBUSY if it can't get it.
- nfsd4_cancel_copy_by_sb() cancels nothing, and returns -EBUSY, if an
  async COPY on the filesystem has its other file on a frozen one: a
  COPY between two filesystems can be waiting for the other's thaw.

Holding freeze protection while revoking also lets a delegation's
timestamps be finalized normally, instead of being skipped with a notice
because the filesystem is frozen. Finalizing uses the revoker's freeze
protection rather than taking it again, which would fail once a freeze
is pending.

Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")
Fixes: 2eac189bb059 ("NFSD: Add NFSD_CMD_UNLOCK_EXPORT netlink command")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/filecache.c |  18 +++++-
 fs/nfsd/filecache.h |   2 +-
 fs/nfsd/nfs4proc.c  |  52 ++++++++++++++++-
 fs/nfsd/nfs4state.c | 165 +++++++++++++++++++++++++++++++++++++---------------
 fs/nfsd/nfsctl.c    |  43 +++++++++++---
 fs/nfsd/state.h     |  17 +++---
 6 files changed, 230 insertions(+), 67 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 1dd1eea41f6e..c07ba9fb8656 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -772,13 +772,24 @@ nfsd_file_close_inode_sync(struct inode *inode)
  * Called from the NFSD_CMD_UNLOCK_EXPORT handler before revoking
  * NFSv4 state, to ensure that cached file handles do not hold the
  * filesystem busy.
+ *
+ * Closing a file can drop the last reference to an unlinked inode, and
+ * the final iput then waits for a frozen filesystem to thaw. The caller
+ * holds nfsd_mutex, so rather than wait, this gives up if it can't get
+ * freeze protection.
+ *
+ * Return: 0, or -EBUSY if the filesystem is frozen.
  */
-void nfsd_file_close_export(struct net *net, const struct path *path)
+int nfsd_file_close_export(struct net *net, const struct path *path)
 {
+	struct super_block *sb = path->dentry->d_sb;
 	struct rhashtable_iter iter;
 	struct nfsd_file *nf;
 	LIST_HEAD(dispose);
 
+	if (!sb_start_write_trylock(sb))
+		return -EBUSY;
+
 	rhltable_walk_enter(&nfsd_file_rhltable, &iter);
 	do {
 		rhashtable_walk_start(&iter);
@@ -788,8 +799,7 @@ void nfsd_file_close_export(struct net *net, const struct path *path)
 			if (nf->nf_net == net &&
 			    test_bit(NFSD_FILE_GC, &nf->nf_flags) &&
 			    nf->nf_file &&
-			    file_inode(nf->nf_file)->i_sb ==
-					path->dentry->d_sb &&
+			    file_inode(nf->nf_file)->i_sb == sb &&
 			    is_subdir(nf->nf_file->f_path.dentry,
 				      path->dentry))
 				nfsd_file_cond_queue(nf, &dispose);
@@ -801,6 +811,8 @@ void nfsd_file_close_export(struct net *net, const struct path *path)
 	rhashtable_walk_exit(&iter);
 
 	nfsd_file_dispose_list(&dispose);
+	sb_end_write(sb);
+	return 0;
 }
 
 static int
diff --git a/fs/nfsd/filecache.h b/fs/nfsd/filecache.h
index 0ad569277eba..8fdc2719747a 100644
--- a/fs/nfsd/filecache.h
+++ b/fs/nfsd/filecache.h
@@ -74,7 +74,7 @@ struct net *nfsd_file_put_local(struct nfsd_file __rcu **nf);
 struct nfsd_file *nfsd_file_get(struct nfsd_file *nf);
 struct file *nfsd_file_file(struct nfsd_file *nf);
 void nfsd_file_close_inode_sync(struct inode *inode);
-void nfsd_file_close_export(struct net *net, const struct path *path);
+int nfsd_file_close_export(struct net *net, const struct path *path);
 void nfsd_file_net_dispose(struct nfsd_net *nn);
 bool nfsd_file_is_cached(struct inode *inode);
 __be32 nfsd_file_acquire_gc(struct svc_rqst *rqstp, struct svc_fh *fhp,
diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 4b433794e6dc..64d350742776 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1865,16 +1865,44 @@ static bool nfsd4_copy_on_sb(const struct nfsd4_copy *copy,
 	return false;
 }
 
+/*
+ * Is either file of @copy on a frozen filesystem? A copy between two
+ * filesystems can write to a frozen one while the one being unlocked
+ * isn't, and stopping it would wait for that thaw. Doesn't sleep.
+ */
+static bool nfsd4_copy_frozen(const struct nfsd4_copy *copy)
+{
+	struct nfsd_file *nfs[] = { copy->nf_src, copy->nf_dst };
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(nfs); i++) {
+		struct super_block *sb;
+
+		if (!nfs[i])
+			continue;
+		sb = file_inode(nfs[i]->nf_file)->i_sb;
+		if (!sb_start_write_trylock(sb))
+			return true;
+		sb_end_write(sb);
+	}
+	return false;
+}
+
 /**
  * nfsd4_cancel_copy_by_sb - cancel async copy operations on @sb
  * @net: net namespace containing the copy operations
  * @sb: targeted superblock
  *
+ * Cancels nothing if a copy on @sb has a file on a frozen filesystem:
+ * stopping that copy would wait for the thaw.
+ *
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
  *          so the walk would dereference a NULL or dangling pointer.
+ *
+ * Return: 0, or -EBUSY if a copy on @sb has a file on a frozen filesystem.
  */
-void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
+int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 {
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 	struct nfsd4_async_copy *copy, *tmp;
@@ -1887,6 +1915,27 @@ void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 	for (idhashval = 0; idhashval < CLIENT_HASH_SIZE; idhashval++) {
 		struct list_head *head = &nn->conf_id_hashtbl[idhashval];
 
+		list_for_each_entry(clp, head, cl_idhash) {
+			bool frozen = false;
+
+			spin_lock(&clp->async_lock);
+			list_for_each_entry(copy, &clp->async_copies, copies) {
+				if (nfsd4_copy_on_sb(&copy->cp_copy, sb) &&
+				    nfsd4_copy_frozen(&copy->cp_copy)) {
+					frozen = true;
+					break;
+				}
+			}
+			spin_unlock(&clp->async_lock);
+			if (frozen) {
+				spin_unlock(&nn->client_lock);
+				return -EBUSY;
+			}
+		}
+	}
+	for (idhashval = 0; idhashval < CLIENT_HASH_SIZE; idhashval++) {
+		struct list_head *head = &nn->conf_id_hashtbl[idhashval];
+
 		list_for_each_entry(clp, head, cl_idhash) {
 			spin_lock(&clp->async_lock);
 			list_for_each_entry_safe(copy, tmp,
@@ -1923,6 +1972,7 @@ void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 		nfs4_put_copy(copy);
 		nfsd4_put_client(clp);
 	}
+	return 0;
 }
 
 #ifdef CONFIG_NFSD_V4_2_INTER_SSC
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..734fa51a3eae 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1477,8 +1477,15 @@ static void __nfsd_update_cmtime_attr(struct file *f, unsigned int flags)
 		nfsd_cmtime_notice(inode, ret);
 }
 
+/* How nfsd4_finalize_deleg_timestamps() gets freeze protection */
+enum nfsd4_freeze {
+	NFSD4_FREEZE_TRY,	/* leave the times alone while frozen */
+	NFSD4_FREEZE_WAIT,	/* wait for a thaw */
+	NFSD4_FREEZE_HELD,	/* the caller holds it */
+};
+
 static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct file *f,
-					    bool may_wait)
+					    enum nfsd4_freeze freeze)
 {
 	/* don't do anything if FMODE_NOCMTIME isn't set */
 	if ((READ_ONCE(f->f_mode) & FMODE_NOCMTIME) == 0)
@@ -1500,42 +1507,54 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	 * FMODE_NOCMTIME is clear now, so nothing later sets the times.
 	 * DELEGRETURN waits for a thaw as the WRITEs did. The laundromat
 	 * and NFSD shutdown may not, so they leave the times alone while
-	 * the filesystem is frozen.
+	 * the filesystem is frozen. Revoking state to unlock a filesystem
+	 * already holds freeze protection: taking it again could fail, or
+	 * wait for a freeze that waits for the caller.
 	 */
-	if (may_wait) {
+	switch (freeze) {
+	case NFSD4_FREEZE_WAIT:
 		file_start_write(f);
-	} else if (!file_start_write_trylock(f)) {
-		nfsd_cmtime_notice(file_inode(f), -EBUSY);
-		return;
+		break;
+	case NFSD4_FREEZE_TRY:
+		if (!file_start_write_trylock(f)) {
+			nfsd_cmtime_notice(file_inode(f), -EBUSY);
+			return;
+		}
+		break;
+	case NFSD4_FREEZE_HELD:
+		break;
 	}
 	/* Stamp everything to "now" */
 	__nfsd_update_cmtime_attr(f, ATTR_ATIME);
-	file_end_write(f);
+	if (freeze != NFSD4_FREEZE_HELD)
+		file_end_write(f);
 }
 
-static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp, bool may_wait)
+static void nfs4_unlock_deleg_lease(struct nfs4_delegation *dp,
+				    enum nfsd4_freeze freeze)
 {
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
 	struct nfsd_file *nf = rcu_dereference_protected(fp->fi_deleg_file, 1);
 
 	WARN_ON_ONCE(!fp->fi_delegees);
 
-	nfsd4_finalize_deleg_timestamps(dp, nf->nf_file, may_wait);
+	nfsd4_finalize_deleg_timestamps(dp, nf->nf_file, freeze);
 	kernel_setlease(nf->nf_file, F_UNLCK, NULL, (void **)&dp);
 	nfsd_fsnotify_recalc_mask(nf);
 	put_deleg_file(fp);
 }
 
-static void __destroy_unhashed_deleg(struct nfs4_delegation *dp, bool may_wait)
+static void __destroy_unhashed_deleg(struct nfs4_delegation *dp,
+				     enum nfsd4_freeze freeze)
 {
 	put_clnt_odstate(dp->dl_clnt_odstate);
-	nfs4_unlock_deleg_lease(dp, may_wait);
+	nfs4_unlock_deleg_lease(dp, freeze);
 	nfs4_put_stid(&dp->dl_stid);
 }
 
 static void destroy_unhashed_deleg(struct nfs4_delegation *dp)
 {
-	__destroy_unhashed_deleg(dp, false);
+	__destroy_unhashed_deleg(dp, NFSD4_FREEZE_TRY);
 }
 
 /**
@@ -1646,12 +1665,15 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
 	unhashed = unhash_delegation_locked(dp, SC_STATUS_CLOSED);
 	spin_unlock(&nn->deleg_lock);
 	if (unhashed)
-		__destroy_unhashed_deleg(dp, may_wait);
+		__destroy_unhashed_deleg(dp, may_wait ? NFSD4_FREEZE_WAIT :
+							NFSD4_FREEZE_TRY);
 }
 
 /**
  * revoke_delegation - dispose of a delegation the server has revoked
  * @dp: delegation to dispose of
+ * @freeze: NFSD4_FREEZE_HELD if the caller holds freeze protection on
+ *	    @dp's filesystem, else NFSD4_FREEZE_TRY
  *
  * The caller holds a reference on @dp, which this function consumes.
  * On NFSv4.1 and newer, @dp's sc_status must already carry
@@ -1667,7 +1689,8 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
  * Context: Takes and releases the client's cl_lock; may sleep after
  *          dropping it.
  */
-static void revoke_delegation(struct nfs4_delegation *dp)
+static void revoke_delegation(struct nfs4_delegation *dp,
+			      enum nfsd4_freeze freeze)
 {
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
 
@@ -1693,14 +1716,14 @@ static void revoke_delegation(struct nfs4_delegation *dp)
 		dp->dl_stid.sc_status |= SC_STATUS_CLOSED;
 		spin_unlock(&clp->cl_lock);
 		nfs4_put_stid(&dp->dl_stid);
-		destroy_unhashed_deleg(dp);
+		__destroy_unhashed_deleg(dp, freeze);
 		return;
 	}
 	list_add(&dp->dl_recall_lru, &clp->cl_revoked);
 	dp->dl_stid.sc_status |= SC_STATUS_FREEABLE;
 out:
 	spin_unlock(&clp->cl_lock);
-	destroy_unhashed_deleg(dp);
+	__destroy_unhashed_deleg(dp, freeze);
 }
 
 /*
@@ -2109,6 +2132,17 @@ static void revoke_ol_stid(struct nfs4_client *clp,
 		spin_unlock(&clp->cl_lock);
 }
 
+/*
+ * Revoking @stid, or putting the caller's reference on it after, can drop
+ * nfsd's last reference to an unlinked file, and the final iput then waits
+ * for a frozen filesystem to thaw. The caller holds nfsd_mutex, so rather
+ * than wait, it gets freeze protection on @stid's filesystem before it
+ * looks @stid up (see revoke_walk_start()), and holds it until it has put
+ * @stid. While SB_FREEZE_WRITE is held, a freeze can't go on to
+ * SB_FREEZE_FS. Neither that iput nor a task holding st_mutex, which takes
+ * at most SB_FREEZE_FS under it (an OPEN's truncate, the final fput of a
+ * CLOSE), can then wait for a thaw.
+ */
 static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			    struct nfs4_stid *stid)
 {
@@ -2139,7 +2173,7 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			dp = NULL;
 		spin_unlock(&nn->deleg_lock);
 		if (dp) {
-			revoke_delegation(dp);
+			revoke_delegation(dp, NFSD4_FREEZE_HELD);
 			drop_stid_export(clp, stid);
 		} else
 			nfs4_put_stid(stid);
@@ -2158,6 +2192,16 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 	}
 }
 
+/*
+ * Get freeze protection on @sb for revoking one state, before looking the
+ * state up, so that a failure leaves no reference to put. Doesn't sleep:
+ * the caller holds client_lock.
+ */
+static bool revoke_walk_start(struct super_block *sb)
+{
+	return sb_start_write_trylock(sb);
+}
+
 /**
  * nfsd4_revoke_states - revoke all nfsv4 states associated with given filesystem
  * @nn:   used to identify instance of nfsd (there is one per net namespace)
@@ -2175,11 +2219,15 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
  *          so the walk would dereference a NULL or dangling pointer.
+ *
+ * Return: 0, or -EBUSY if the filesystem is frozen. The walk stops when
+ *         a freeze starts; states revoked before then stay revoked.
  */
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2201,27 +2249,36 @@ void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 			 */
 			if (is_client_expired(clp))
 				continue;
+			if (!revoke_walk_start(sb)) {
+				ret = -EBUSY;
+				goto out;
+			}
 			stid = find_one_sb_stid(clp, sb, sc_types);
-			if (stid) {
-				atomic_inc(&clp->cl_rpc_users);
-				spin_unlock(&nn->client_lock);
-				revoke_one_stid(nn, clp, stid);
-				nfs4_put_stid(stid);
-				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
-					/* Allow cleanup after a lease period.
-					 * store_release ensures cleanup will
-					 * see any newly revoked states if it
-					 * sees the time updated.
-					 */
-					nn->nfs40_last_revoke =
-						ktime_get_boottime_seconds();
-				put_client_no_renew_locked(clp);
-				goto retry;
+			if (!stid) {
+				sb_end_write(sb);
+				continue;
 			}
+			atomic_inc(&clp->cl_rpc_users);
+			spin_unlock(&nn->client_lock);
+			revoke_one_stid(nn, clp, stid);
+			nfs4_put_stid(stid);
+			sb_end_write(sb);
+			spin_lock(&nn->client_lock);
+			if (clp->cl_minorversion == 0)
+				/* Allow cleanup after a lease period.
+				 * store_release ensures cleanup will
+				 * see any newly revoked states if it
+				 * sees the time updated.
+				 */
+				nn->nfs40_last_revoke =
+					ktime_get_boottime_seconds();
+			put_client_no_renew_locked(clp);
+			goto retry;
 		}
 	}
+out:
 	spin_unlock(&nn->client_lock);
+	return ret;
 }
 
 static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
@@ -2263,11 +2320,16 @@ static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
  *          so the walk would dereference a NULL or dangling pointer.
+ *
+ * Return: 0, or -EBUSY if the filesystem is frozen, as for
+ *         nfsd4_revoke_states().
  */
-void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
+int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
 {
+	struct super_block *sb = path->dentry->d_sb;
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2284,22 +2346,31 @@ void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
 			/* Skip or pin clp as in nfsd4_revoke_states(). */
 			if (is_client_expired(clp))
 				continue;
+			if (!revoke_walk_start(sb)) {
+				ret = -EBUSY;
+				goto out;
+			}
 			stid = find_one_export_stid(clp, path, sc_types);
-			if (stid) {
-				atomic_inc(&clp->cl_rpc_users);
-				spin_unlock(&nn->client_lock);
-				revoke_one_stid(nn, clp, stid);
-				nfs4_put_stid(stid);
-				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
-					nn->nfs40_last_revoke =
-						ktime_get_boottime_seconds();
-				put_client_no_renew_locked(clp);
-				goto retry;
+			if (!stid) {
+				sb_end_write(sb);
+				continue;
 			}
+			atomic_inc(&clp->cl_rpc_users);
+			spin_unlock(&nn->client_lock);
+			revoke_one_stid(nn, clp, stid);
+			nfs4_put_stid(stid);
+			sb_end_write(sb);
+			spin_lock(&nn->client_lock);
+			if (clp->cl_minorversion == 0)
+				nn->nfs40_last_revoke =
+					ktime_get_boottime_seconds();
+			put_client_no_renew_locked(clp);
+			goto retry;
 		}
 	}
+out:
 	spin_unlock(&nn->client_lock);
+	return ret;
 }
 
 static inline int
@@ -8129,7 +8200,7 @@ nfs4_laundromat(struct nfsd_net *nn)
 					dl_recall_lru);
 		clp = dp->dl_stid.sc_client;
 		list_del_init(&dp->dl_recall_lru);
-		revoke_delegation(dp);
+		revoke_delegation(dp, NFSD4_FREEZE_TRY);
 		put_client_no_renew(clp);
 	}
 
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 5d17b335f2ed..37a90caae533 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -250,6 +250,22 @@ static ssize_t write_unlock_ip(struct file *file, char *buf, size_t size)
 	return nlmsvc_unlock_all_by_ip(sap);
 }
 
+/*
+ * Refuse to unlock a frozen filesystem. Cancelling an async COPY waits
+ * for its thread, which may be waiting for the thaw, and revoking state
+ * can drop the last reference to an unlinked file, whose final iput
+ * waits for the thaw too. Revocation also takes freeze protection for
+ * each state, in case a freeze starts after this check, and cancelling
+ * refuses a copy whose other file is on a frozen filesystem.
+ */
+static bool nfsd_unlock_sb_frozen(struct super_block *sb)
+{
+	if (!sb_start_write_trylock(sb))
+		return true;
+	sb_end_write(sb);
+	return false;
+}
+
 /*
  * write_unlock_fs - Release all locks on a local file system
  *
@@ -295,17 +311,22 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 	 * 2.  Is that directory a mount point, or
 	 * 3.  Is that directory the root of an exported file system?
 	 */
+	if (nfsd_unlock_sb_frozen(path.dentry->d_sb)) {
+		error = -EBUSY;
+		goto out;
+	}
 	error = nlmsvc_unlock_all_by_sb(path.dentry->d_sb);
 	nn = net_generic(netns(file), nfsd_net_id);
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb) ||
+		    nfsd4_revoke_states(nn, path.dentry->d_sb))
+			error = -EBUSY;
 	} else {
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
-
+out:
 	path_put(&path);
 	return error;
 }
@@ -2884,17 +2905,22 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 	if (error)
 		return error;
 
+	if (nfsd_unlock_sb_frozen(path.dentry->d_sb)) {
+		error = -EBUSY;
+		goto out;
+	}
 	error = nlmsvc_unlock_all_by_sb(path.dentry->d_sb);
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb) ||
+		    nfsd4_revoke_states(nn, path.dentry->d_sb))
+			error = -EBUSY;
 	} else {
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
-
+out:
 	path_put(&path);
 	return error;
 }
@@ -2935,8 +2961,9 @@ int nfsd_nl_unlock_export_doit(struct sk_buff *skb, struct genl_info *info)
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd_file_close_export(net, &path);
-		nfsd4_revoke_export_states(nn, &path);
+		error = nfsd_file_close_export(net, &path);
+		if (!error)
+			error = nfsd4_revoke_export_states(nn, &path);
 	} else
 		error = -EINVAL;
 	mutex_unlock(&nn->nfsd_mutex);
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..0b291826e225 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -998,21 +998,24 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
 #ifdef CONFIG_NFSD_V4
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
-void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
-void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
+int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
+int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 #else
-static inline void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
+static inline int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
+	return 0;
 }
-static inline void nfsd4_revoke_export_states(struct nfsd_net *nn,
-					      const struct path *path)
+static inline int nfsd4_revoke_export_states(struct nfsd_net *nn,
+					     const struct path *path)
 {
+	return 0;
 }
-static inline void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
+static inline int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 {
+	return 0;
 }
 static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 {

-- 
2.56.1

