Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453165;
	b=RsKATn65wY0V6r9s1wkAqCtKt77upfFHvyz3m0/ExA9tdTNVW/WO+gepX4ejUP7wbGvn
	 F3YIJh+eCX7pVNyxTfsMJIl8+vi9z9akDQKyRXMZ7FsxOmZIUQ8yzJqZ09MWRb42N5Ha3
	 637ZkxTC6CpbT9U5CN8yJxoDUapiJL4hAcjLgZ/JXuuHqvLZby0VGsHVT2weiOa2QwiiY
	 GFN2LT+wYdWP11gKiuwL73M/gP6klffOwQzJL+fhrM14f6KGH0lfMtQRvuM/TaqrAH8l1
	 r+7Hz48HP/ww56RSSvt3jZn7eitAB5Eat0KuQb4SF+coQu1x7Z53oIq5BMVUyp/5c0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453165;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CWaAy7VTyhAb3QuJyKJS3h6NloYmZeAK7KQEQxpPi/I=;
	b=yNlWnju/0ySjEPUjj82aHCja6t5KtJzOZPCUHWtAzsp8GPB1VKOvoylI6ClzHTuLFfH0
	 3fkWqdzvvKLEYaDlEjFdzDD3KDYz6gM+y3nyzxHHL+R50toYT/B8tFBACXyc+2/51jScw
	 8gM3RvWocQjuU2WJjtyj0h4o0Z0pWNOqzUJ17tlPTBKJF1nuxa1583Bq2XD05oLWGVaZA
	 W2D3Hn8RXII88EGbg+iY4zrel/Tu4nEU/3Pfoo7yHOuGaegHtIBkoe2E7MKgCDjKAewhM
	 MBh3WZhKaZlPB2ELovDPc725Z5Dge3GnuUtmBpu73RC22O7ObMh1WdQZ+EFjgNn9EbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isYKWn6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B14606A329;
	Wed, 16 Dec 2026 20:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isYKWn6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAADE1F01567;
	Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453164;
	bh=CWaAy7VTyhAb3QuJyKJS3h6NloYmZeAK7KQEQxpPi/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=isYKWn6vbC2nOlngb3VH6fmkMvrn29ziBQXZ3vyHSFgC8ZwEMasL2In3CZv/mLHP7
	 IcCR30DIuUiXlrurvpJQ4PVXGyqtinqf9nh6XwbTCwQhC5jUuGPa+2jFIKvF+j13PR
	 zb/3v8rTPT27YGFMB1sDOCLCvkXuZEqDp1H4DT8wpenA3O14MbfSiqvN/wJWze+11w
	 vtdgz2UuP2AER75Ov0EfdhD9XD7uv2ZSa7CiO5tS2NtuEV8+zhE4bl36B5lEkw2tY6
	 yVKZVJUTPfR4jfXnHylLx50E3RYFoH9NCx2i7F85BLfm6/WuC2xBkmkn2F0ImFi+jc
	 yK+XPA2lusbGA==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 16 Dec 2026 15:32:16 -0500
Subject: [PATCH 1/7] nfsd: don't wait for a frozen filesystem when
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
Message-Id: <20261216-delegts-wt-v1-1-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
In-Reply-To: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=14957; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=OP5LBo+Ule6yW4PN2oCVC45n2YVLM4nln+p54jXX6sU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVnWBMz4mzb1hy4tWfvrQkieZvWylR5aqUmp
 orcweYnTd+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1ZwAKCRAADmhBGVaC
 FS5HD/9pCeOWrlt2hR/B5eB8RwwfUiu9Up7FJgr8Hd+DL1ydb+C/d3GRm+fr8orFsxAIUSBy4QB
 EwLmkzQv30YtBakaBruMc/nOERSwIPZdhp//HExHiXowuvrUZlHBvls6z5b7nbGvJ7eAG/yoK68
 5W9GZ3BoN4dJzdktPK7jUAH21MMOwL72RODH1uzdiPY6/jRvMzVbl5NMoWOkgomnYTLF5aG+iVK
 EcE6B1IZ//DBz4Ak1U8Tof/5plfhE8Hbr+PgPI3zcdS3Wi9GxX0w+IcjZ8KUkh+E1DxBUj9q/ET
 yG6zpzgp2QySU/OQ0yma4NxBOkhpDCK0FnrTEYBnrolFqiGRRzyZeUtnl0IeVsYkpPgfZ/MPyoO
 jc9lEpuWKZ9xcav0z8YXMv/hL6xnfp986J77JdwsVKzoV+nEZNfoNgks20ibiN/HUgaS/bPvJEJ
 QNXHjo46gpq5PcZaedZetnT4cfVwIS2TCjcjMNnVvsYSRgTWT+/3QN5PRq/sv9LIsHy3qSL4m2C
 ob4l+N1QedD+Sofi3BB2UI2setXvtPxCq/QgAjeMENHdNI7LUvyrOMmlQF4nprFQdwFy0Qjk6N/
 aGrKRFR//ulojuyqYpDCbIoe5oFgAVTvyv55pKttoa5bBbV0aju6HqeIKTDKlOFH6d6kywNioD8
 6sUpEGteJRsZQNg==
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
- revoke_one_stid() holds freeze protection while it revokes each
  stateid, and returns -EBUSY without touching the stateid if it can't
  get it. That covers a freeze that starts after the up-front check.
  nfsd4_revoke_states() and nfsd4_revoke_export_states() stop at the
  first such stateid; stateids already revoked stay revoked. For open
  and lock stateids, freeze protection is taken under st_mutex, because
  OPEN takes sb_writers under st_mutex to truncate, and the other order
  could deadlock against a pending freeze.
- nfsd_file_close_export() holds freeze protection while it closes the
  export's cached files, and returns -EBUSY if it can't get it.

Holding freeze protection while revoking also lets a delegation's
timestamps be finalized normally, instead of being skipped with a
notice because the filesystem is frozen.

Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")
Fixes: 2eac189bb059 ("NFSD: Add NFSD_CMD_UNLOCK_EXPORT netlink command")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/filecache.c | 18 +++++++++++---
 fs/nfsd/filecache.h |  2 +-
 fs/nfsd/nfs4state.c | 69 +++++++++++++++++++++++++++++++++++++++++++++--------
 fs/nfsd/nfsctl.c    | 38 ++++++++++++++++++++++++-----
 fs/nfsd/state.h     | 12 ++++++----
 5 files changed, 114 insertions(+), 25 deletions(-)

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
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..fd00f6bb3edc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2109,26 +2109,52 @@ static void revoke_ol_stid(struct nfs4_client *clp,
 		spin_unlock(&clp->cl_lock);
 }
 
-static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
-			    struct nfs4_stid *stid)
+/*
+ * Revoking @stid can drop nfsd's last reference to an unlinked file, and
+ * the final iput then waits for a frozen filesystem to thaw. The caller
+ * holds nfsd_mutex, so rather than wait, revoke_one_stid() returns -EBUSY
+ * if it can't get freeze protection on @sb, @stid's filesystem, and
+ * leaves @stid alone. The caller passes @sb because @stid doesn't pin
+ * its inode: once the caller drops the locks it found @stid under, a
+ * racing DELEGRETURN can close the inode's last file.
+ *
+ * For open and lock stateids, freeze protection is taken under st_mutex.
+ * OPEN takes sb_writers under st_mutex to truncate, so taking them in
+ * the other order could deadlock against a pending freeze.
+ */
+static int revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
+			   struct nfs4_stid *stid, struct super_block *sb)
 {
 	struct nfs4_ol_stateid *stp;
 	struct nfs4_delegation *dp;
+	int ret = 0;
 
 	switch (stid->sc_type) {
 	case SC_TYPE_OPEN:
 		stp = openlockstateid(stid);
 		mutex_lock_nested(&stp->st_mutex, OPEN_STATEID_MUTEX);
-		revoke_ol_stid(clp, stp);
+		if (sb_start_write_trylock(sb)) {
+			revoke_ol_stid(clp, stp);
+			sb_end_write(sb);
+		} else {
+			ret = -EBUSY;
+		}
 		mutex_unlock(&stp->st_mutex);
 		break;
 	case SC_TYPE_LOCK:
 		stp = openlockstateid(stid);
 		mutex_lock_nested(&stp->st_mutex, LOCK_STATEID_MUTEX);
-		revoke_ol_stid(clp, stp);
+		if (sb_start_write_trylock(sb)) {
+			revoke_ol_stid(clp, stp);
+			sb_end_write(sb);
+		} else {
+			ret = -EBUSY;
+		}
 		mutex_unlock(&stp->st_mutex);
 		break;
 	case SC_TYPE_DELEG:
+		if (!sb_start_write_trylock(sb))
+			return -EBUSY;
 		/*
 		 * Extra reference guards against concurrent FREE_STATEID.
 		 */
@@ -2143,8 +2169,11 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			drop_stid_export(clp, stid);
 		} else
 			nfs4_put_stid(stid);
+		sb_end_write(sb);
 		break;
 	case SC_TYPE_LAYOUT:
+		if (!sb_start_write_trylock(sb))
+			return -EBUSY;
 		spin_lock(&clp->cl_lock);
 		if (stid->sc_status == 0) {
 			stid->sc_status |= SC_STATUS_ADMIN_REVOKED;
@@ -2154,8 +2183,10 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 		nfsd4_stop_layout_fence(layoutstateid(stid));
 		nfsd4_close_layout(layoutstateid(stid));
 		drop_stid_export(clp, stid);
+		sb_end_write(sb);
 		break;
 	}
+	return ret;
 }
 
 /**
@@ -2175,11 +2206,16 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
  *          so the walk would dereference a NULL or dangling pointer.
+ *
+ * Return: 0, or -EBUSY if the filesystem is frozen. The walk stops at
+ *         the first state it can't revoke; states revoked before then
+ *         stay revoked.
  */
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2205,10 +2241,10 @@ void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 			if (stid) {
 				atomic_inc(&clp->cl_rpc_users);
 				spin_unlock(&nn->client_lock);
-				revoke_one_stid(nn, clp, stid);
+				ret = revoke_one_stid(nn, clp, stid, sb);
 				nfs4_put_stid(stid);
 				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
+				if (!ret && clp->cl_minorversion == 0)
 					/* Allow cleanup after a lease period.
 					 * store_release ensures cleanup will
 					 * see any newly revoked states if it
@@ -2217,11 +2253,15 @@ void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 					nn->nfs40_last_revoke =
 						ktime_get_boottime_seconds();
 				put_client_no_renew_locked(clp);
+				if (ret)
+					goto out;
 				goto retry;
 			}
 		}
 	}
+out:
 	spin_unlock(&nn->client_lock);
+	return ret;
 }
 
 static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
@@ -2263,11 +2303,15 @@ static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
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
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2288,18 +2332,23 @@ void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
 			if (stid) {
 				atomic_inc(&clp->cl_rpc_users);
 				spin_unlock(&nn->client_lock);
-				revoke_one_stid(nn, clp, stid);
+				ret = revoke_one_stid(nn, clp, stid,
+						      path->dentry->d_sb);
 				nfs4_put_stid(stid);
 				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
+				if (!ret && clp->cl_minorversion == 0)
 					nn->nfs40_last_revoke =
 						ktime_get_boottime_seconds();
 				put_client_no_renew_locked(clp);
+				if (ret)
+					goto out;
 				goto retry;
 			}
 		}
 	}
+out:
 	spin_unlock(&nn->client_lock);
+	return ret;
 }
 
 static inline int
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 5d17b335f2ed..b3401a54b67e 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -250,6 +250,21 @@ static ssize_t write_unlock_ip(struct file *file, char *buf, size_t size)
 	return nlmsvc_unlock_all_by_ip(sap);
 }
 
+/*
+ * Refuse to unlock a frozen filesystem. Cancelling an async COPY waits
+ * for its thread, which may be waiting for the thaw, and revoking state
+ * can drop the last reference to an unlinked file, whose final iput
+ * waits for the thaw too. Revocation also takes freeze protection for
+ * each state, in case a freeze starts after this check.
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
@@ -295,17 +310,22 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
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
 		nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_revoke_states(nn, path.dentry->d_sb))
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
@@ -2884,17 +2904,22 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 	if (error)
 		return error;
 
+	if (nfsd_unlock_sb_frozen(path.dentry->d_sb)) {
+		error = -EBUSY;
+		goto out;
+	}
 	error = nlmsvc_unlock_all_by_sb(path.dentry->d_sb);
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
 		nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_revoke_states(nn, path.dentry->d_sb))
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
@@ -2935,8 +2960,9 @@ int nfsd_nl_unlock_export_doit(struct sk_buff *skb, struct genl_info *info)
 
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
index 7afdf6ef6727..9eb6db65d9cc 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -998,18 +998,20 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
 #ifdef CONFIG_NFSD_V4
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
-void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
+int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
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
 static inline void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 {

-- 
2.56.1

