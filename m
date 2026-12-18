Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598711;
	b=sW+AyrMclvEwtxUWxVnwSUbY/Pn0eFyLx7L3LF2fn0Py4pTvE6I7z5dwQ4hqj3H9cR9v
	 3igzc+murQAFD5nKhM7UeALLCW6SPC6q4nuvLKkjw+nX4s8MQSw1hn4LlY5Dv/1rWNt08
	 jy5PfXM2RV2XrO6oDblxnLOIquaKS48XFnwAeaE0jkAHi8EA7XWE10G3kYhhdqqopDw4a
	 OeqBzCLxiR10BxP5orgYNrMYNGW3N626oVB2ckVKsrAgw61YOqs1u2o3pxndXoAIhFwNp
	 BNQjP3YuqPhnHgHU0JiGKuqQ++sXIroEmh/HT6uE9cNmOZP9/Wk2KrEm3LAUY5+NS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598711;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wrnR69bnqVDBPqL8wc5X0G1NjybJC7MX0O/VN3dX4+I=;
	b=QSiayM9YCcjFWG6pnP8Bvxvn7+PzhST3Fq6zpgXqr/uWYIskHTYjNf50GP6aIlpRYAzr
	 hUNKO45qJd+ddZ6mJIBq8GxXd8GqCZYpI5AGyGV8N4q94WioprchSETn4LRtXlh2kjQVd
	 wZQzvLkipgAzZxULUbbhXhQvdfULyaHRAYj2wfMnmMiOVK2u8bVH5xLqphLxmwZg4bfQ1
	 N9Vq3Jzu1ls3S+bxNyWbqyJ7+DzlVNmxGbba67X317F9MhM0FvHNW7ZSYdRWFzSRS7qus
	 dsv5PrkmsgrzKMiOgPksQQAMw5tGIJ8vckjeR0S+JuBWtt9Vmcg58SiWAG5YhS1xelw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj6MIA+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7547D60A3804;
	Fri, 18 Dec 2026 12:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj6MIA+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FA11F000DA;
	Fri, 18 Dec 2026 12:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598711;
	bh=wrnR69bnqVDBPqL8wc5X0G1NjybJC7MX0O/VN3dX4+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Wj6MIA+1Htb9j9V0sjmKSrYAEGc9OxuSx8ep1ijqNWRDlG3bl9od6MJKahnylo3T8
	 syAzs3AVg6cO91DRfgGYPpV0IuKfILGf5LJCLLISVmwaXyCR/atQ8Oxo7JrSt19Crr
	 xHI44GAy6lSDODjayy3U5Cs9Aq5BdxM7OGohCy0ZD8UAFvs4yQhR5qh8w4K8RCmVvo
	 k3K7kv3GFWxTF6wKL4iVq1GXYZBElt5e3NixlQVzYLUWSfhbzJzBBpn3cefUCvVzir
	 /mBDNdfhXRTZvjZiBI8gCxAwZks0X3Ht2vuQOsSMjSOkHzx0w9cWj64lJrDc8RJben
	 LEBagwPp+T/VQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:11 -0500
Subject: [PATCH v4 06/13] nfsd: stop cancelled COPYs after dropping
 nfsd_mutex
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
Message-Id: <20261218-delegts-wt-v4-6-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9728; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=QXfU7Gc19pmNUMBj2/owdE9MS+WZTiE0o1S3zO6ESrw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3utMs5x7/PijOZ4cF0KW2vv5KVTEsl48tZy
 jsWEf2c6BOJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7gAKCRAADmhBGVaC
 FbTaD/9KoBPN455Et4u/2KkfJvWuqNKIiatrc01rZM54/aGSevapVEBX+KWXnluCMyJ67ghW5uA
 wDBMoBWa/dyyDATelwFzBUhnb/4+H8vmuIDOvsViKdyqIixMD/c1CZNYEqECSRspcWXUnU1oHzB
 1RbR1KN1YuFXL4VJFoZxK0Yc7eW4C9PwBEaiS+7oq+Uz21/cIweAe2cmt941BYKX60vRjrSix2T
 VvbQ6IHTaFd4jHqkd2qoJ/vqhJYjDGAVagzRcRB82/x68eHI3axXm1+yaKdAB1D6ZbFCRh2HR8I
 +bkVwoTcTGkpvEKutlnHNKF0gY8raKLkKx0CDJdxNz6y6/jkSxvmspeAj+5GZ3jH0uWyuoE0LNA
 KOEPdAK++Ih8unLvvKrO3FCBSDX9wtaf1HHLqM7yIL9AlkYHKghp/ONTLNgPOLfVLit8s80mD/Y
 Zcuzb7P/x5HWzCKo0Ce1LD9SKUjlo0bucXnVyPPA990fACFlwORp7SxjVrXeZngLSLb5ZH7eVge
 UJqyztF6Fje6JxNiltcebbEIKaL78FWL90PORb4y4BrfjhMrjsdPvcCHZrL3d81E5nTUVniqIiS
 /pSol1TCZ01vy1qMQU2iQrd0KLzv2md8VHs8kBW+ud0Dqp2YFNjl2A/U5pGiOSvh+8OXe2/3fqb
 wjjNjTUM20rSnow==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Unlocking a filesystem cancels its async COPYs and waits for their
threads with nfsd_mutex held. It refuses if either file of a COPY is on
a frozen filesystem, but a freeze can start after that check and before
kthread_stop() returns. The copy thread then waits in
file_start_write() for the thaw, and so does the unlock, holding
nfsd_mutex. Releasing the copy's files can also drop the last reference
to an unlinked file, whose final iput waits for the thaw. Holding freeze
protection across the stop would deadlock instead: the freeze would
wait for it, and the copy thread would wait behind the freeze.

Collect the cancelled copies under nfsd_mutex as before, but stop and
release them in nfsd4_stop_copies() once the caller has dropped it. A
freeze then stalls only the task doing the unlock, until the thaw, and
the unlock still returns only once every copy on the filesystem has
stopped. The copies are now stopped after the filesystem's state is
revoked rather than before; they hold their own references to their
files.

nfsd_mutex used to keep nfsd from shutting down while the copies were
stopped. Count the cancelled copies in the nfsd_net instead, and have
nfs4_state_shutdown_net(), which runs under nfsd_mutex, wait for the
count to drop to zero before it tears down the clients. The copies hold
references on their clients and can still send them CB_OFFLOAD.

Fixes: 3daab3112f03 ("nfsd: cancel async COPY operations when admin revokes filesystem state")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/netns.h     |  2 ++
 fs/nfsd/nfs4proc.c  | 39 +++++++++++++++++++++++++++++++++------
 fs/nfsd/nfs4state.c |  8 ++++++++
 fs/nfsd/nfsctl.c    |  9 +++++++--
 fs/nfsd/state.h     | 12 ++++++++++--
 5 files changed, 60 insertions(+), 10 deletions(-)

diff --git a/fs/nfsd/netns.h b/fs/nfsd/netns.h
index 16be473f2c04..e6df5007e039 100644
--- a/fs/nfsd/netns.h
+++ b/fs/nfsd/netns.h
@@ -189,6 +189,8 @@ struct nfsd_net {
 	struct idr	s2s_cp_stateids;
 	spinlock_t	s2s_cp_lock;
 	atomic_t	pending_async_copies;
+	/* copies an unlock has cancelled but not yet stopped */
+	atomic_t	stopping_async_copies;
 
 	/*
 	 * Version information
diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 64d350742776..55bd499bd377 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1892,9 +1892,13 @@ static bool nfsd4_copy_frozen(const struct nfsd4_copy *copy)
  * nfsd4_cancel_copy_by_sb - cancel async copy operations on @sb
  * @net: net namespace containing the copy operations
  * @sb: targeted superblock
+ * @to_stop: list to move the cancelled copies to
  *
  * Cancels nothing if a copy on @sb has a file on a frozen filesystem:
- * stopping that copy would wait for the thaw.
+ * stopping that copy would wait for the thaw. Otherwise moves each copy
+ * on @sb to @to_stop, for nfsd4_stop_copies() to stop once the caller
+ * has dropped nfsd_mutex: a freeze that starts after the check can still
+ * make stopping a copy wait for the thaw.
  *
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
@@ -1902,13 +1906,13 @@ static bool nfsd4_copy_frozen(const struct nfsd4_copy *copy)
  *
  * Return: 0, or -EBUSY if a copy on @sb has a file on a frozen filesystem.
  */
-int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
+int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb,
+			    struct list_head *to_stop)
 {
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 	struct nfsd4_async_copy *copy, *tmp;
 	struct nfs4_client *clp;
 	unsigned int idhashval;
-	LIST_HEAD(to_cancel);
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 	spin_lock(&nn->client_lock);
@@ -1942,6 +1946,11 @@ int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 						 &clp->async_copies, copies) {
 				if (nfsd4_copy_on_sb(&copy->cp_copy, sb)) {
 					refcount_inc(&copy->refcount);
+					/*
+					 * nfs4_state_shutdown_net() waits for
+					 * nfsd4_stop_copies() to stop it.
+					 */
+					atomic_inc(&nn->stopping_async_copies);
 					/*
 					 * Hold a reference on the client while
 					 * nfsd4_stop_copy() runs. Unlike
@@ -1955,15 +1964,32 @@ int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 					copy->cp_copy.nfserr = nfserr_admin_revoked;
 					set_bit(NFSD4_COPY_F_CB_ERROR,
 						&copy->cp_copy.cp_flags);
-					list_move(&copy->copies, &to_cancel);
+					list_move(&copy->copies, to_stop);
 				}
 			}
 			spin_unlock(&clp->async_lock);
 		}
 	}
 	spin_unlock(&nn->client_lock);
+	return 0;
+}
 
-	list_for_each_entry_safe(copy, tmp, &to_cancel, copies) {
+/**
+ * nfsd4_stop_copies - stop the copies nfsd4_cancel_copy_by_sb() cancelled
+ * @net: net namespace containing the copy operations
+ * @to_stop: the list nfsd4_cancel_copy_by_sb() moved them to
+ *
+ * Waits for each copy's thread to exit and releases the copy. A copy
+ * can wait for a thaw of either of its filesystems, so the caller must
+ * not hold nfsd_mutex, which nfs4_state_shutdown_net() holds while it
+ * waits for this to finish.
+ */
+void nfsd4_stop_copies(struct net *net, struct list_head *to_stop)
+{
+	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
+	struct nfsd4_async_copy *copy, *tmp;
+
+	list_for_each_entry_safe(copy, tmp, to_stop, copies) {
 		struct nfs4_client *clp = copy->cp_copy.cp_clp;
 
 		list_del_init(&copy->copies);
@@ -1971,8 +1997,9 @@ int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 		/* Reaper can't reach the unlinked copy; drop the membership ref here. */
 		nfs4_put_copy(copy);
 		nfsd4_put_client(clp);
+		if (atomic_dec_and_test(&nn->stopping_async_copies))
+			wake_up_var(&nn->stopping_async_copies);
 	}
-	return 0;
 }
 
 #ifdef CONFIG_NFSD_V4_2_INTER_SSC
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e915c33a2bfc..a58f68491d57 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -10623,6 +10623,14 @@ nfs4_state_shutdown_net(struct net *net)
 	struct list_head *pos, *next, reaplist;
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 
+	/*
+	 * An unlock that cancelled copies stops them after dropping
+	 * nfsd_mutex. They hold references on their clients and files, and
+	 * may still send CB_OFFLOAD, so wait for them before tearing down.
+	 */
+	wait_var_event(&nn->stopping_async_copies,
+		       !atomic_read(&nn->stopping_async_copies));
+
 	shrinker_free(nn->nfsd_courtesy_shrinker);
 	shrinker_free(nn->nfsd_deleg_shrinker);
 	cancel_work_sync(&nn->nfsd_courtesy_work);
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 37a90caae533..968c32b07156 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -282,6 +282,7 @@ static bool nfsd_unlock_sb_frozen(struct super_block *sb)
  */
 static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 {
+	LIST_HEAD(copies);
 	struct path path;
 	char *fo_path;
 	int error;
@@ -319,13 +320,15 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 	nn = net_generic(netns(file), nfsd_net_id);
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb) ||
+		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb,
+					    &copies) ||
 		    nfsd4_revoke_states(nn, path.dentry->d_sb))
 			error = -EBUSY;
 	} else {
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
+	nfsd4_stop_copies(netns(file), &copies);
 out:
 	path_put(&path);
 	return error;
@@ -2891,6 +2894,7 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 {
 	struct net *net = genl_info_net(info);
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
+	LIST_HEAD(copies);
 	struct path path;
 	int error;
 
@@ -2913,13 +2917,14 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb) ||
+		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb, &copies) ||
 		    nfsd4_revoke_states(nn, path.dentry->d_sb))
 			error = -EBUSY;
 	} else {
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
+	nfsd4_stop_copies(net, &copies);
 out:
 	path_put(&path);
 	return error;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 0b291826e225..093be3223200 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1000,7 +1000,9 @@ struct nfsd_file *find_any_file(struct nfs4_file *f);
 #ifdef CONFIG_NFSD_V4
 int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
 int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
-int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
+int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb,
+			    struct list_head *to_stop);
+void nfsd4_stop_copies(struct net *net, struct list_head *to_stop);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 #else
@@ -1013,10 +1015,16 @@ static inline int nfsd4_revoke_export_states(struct nfsd_net *nn,
 {
 	return 0;
 }
-static inline int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
+static inline int nfsd4_cancel_copy_by_sb(struct net *net,
+					  struct super_block *sb,
+					  struct list_head *to_stop)
 {
 	return 0;
 }
+static inline void nfsd4_stop_copies(struct net *net,
+				     struct list_head *to_stop)
+{
+}
 static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 {
 	return 0;

-- 
2.56.1

