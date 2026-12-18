Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598710;
	b=MmqsK5WhG6dzhhWcLXezLUVQ9NYKJokH/Pzx1EHk+HinCeNJLrH7zscqNVYwrZgbXLUn
	 3d0X/vaw1L8UPjAPAIRq1ZQcHuTTkO76o2RKcBO18J1xUItOq/tTcP0A9AdYXDH89yXzl
	 ApHVCcXLX031IBgYZWkKL9wGR933FtdK0dbI0+QSKwt6ZkgYHOULnNnTleTz6i//EJet1
	 SAeo31t8NjoJ8J/sHeI4hFOtVk8bwtJw/llfb6rMw1yT7uq58HDiJJLZceoN/KB7G5cTu
	 vi8K3j7PnQSTO8uLPXfZm0LvTl5GjklLuJzdBiokajzdtyJA65WTi692qT7vb6FKY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598710;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Tgo3ZD71Ho17hycd7mlDvG9iZDuRlgz/fQnakrolomI=;
	b=V5wtbhfvg1I7etE+ZrJ8usESUWC05+TjkPryDwya0WKOCT5aaKj4yQy0JvJ1SDaoDKcf
	 CpESdP+KazngqhJ91jUTAJ3WDHT0LY0lTLTOeZxlvJr2BEKi/ItfRP/GPp8Fyrh8FQky1
	 ogkbuXJRu63EmWizldLvfm2eZ2dFnpGsVCf/+ZoK5aubSaA7oT/XDo8nb9EAIaE5VjZ5M
	 9fX/c6pnzK6rsd3XlPiNTai33/54awdHynd5HFF8gAF8TYtR9k6Oc31PWPq8wzqAdrSw+
	 huw/rKnBoNTDggniYqU+4Qadt6tayipRfqlBj3C1QdcGWFEnK4DaOFu+3/l7CjP+Aow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thryj47Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F38360A2631;
	Fri, 18 Dec 2026 12:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thryj47Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757001F00AEA;
	Fri, 18 Dec 2026 12:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598710;
	bh=Tgo3ZD71Ho17hycd7mlDvG9iZDuRlgz/fQnakrolomI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Thryj47ZfhD48F1EajJqe0r8OKMvRelogwjxxonTylM5hiyCdbczKVNqG+Wdp6wRh
	 o4yd7lOScehPgFJtqrMo8xAeyxSdbTPuqX+dyT0yWBxBl75y+OEsGlB+YmQD4W1u2i
	 yzcddCX3YLeGP5FlybTv89QLA54FvId9WTFR/hSeRwEQo1qGsE9nkO9PfTqYUPG+uh
	 iWBAdV++2ZmVF5sFuketLZA04VXoSa4od6uK225JCP8e5B71aXe6gmCg0+pXZdT/1o
	 3cH+nuAUlMMtp1SiZmG8WU1Zmco8XnpYuMuVNH2tIObi/S8nloNWoB8ifo7tZx3xl1
	 jqXSCAHvsSLTA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:10 -0500
Subject: [PATCH v4 05/13] nfsd: hold freeze protection while revoking each
 state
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
Message-Id: <20261218-delegts-wt-v4-5-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=14293; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=m5Te7pRparhNYom6hkpLeZ1QS5V7Jg20+JKMiH0KnV4=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3u74vmxJVEWymp2E/R07qYtc7XWYD3KyoIZ
 o0CsvDh1K6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7gAKCRAADmhBGVaC
 FTG2EACJp84PFEWnG+CFG1fwXu5JTFUKbI4WvsFrYdBxmRgaR+stB0sQMCbHSPbcQIMILKG4KGh
 SFaDG1ZEZSAh7W/eot603J2N4fPge+voDbl88VPLRF6uIgifwFkRi4yJrZqKnU4w+wQVT01aQ5j
 y/TL5w4GTspQiUxDz3y8lbTA5pGfUet7BjCa/Ja2S4O96aQSzynjA8keLE8PEZqso9q9t9jnlBL
 BdAy0xRvGPVlxdndjtgQh/dsYDcYw3+WZOqIZvltfpDhtRGDaVPHEKxqXZSAU8a8LzdkPqIhtw7
 kjHw/F/x5k79onRsxTERAO+dy3GakffyG9aH9L/anGOPnWjSnf3wtsmS/xIg+RjdT/aBYZE8yaW
 zfVQCiICYOi6HE1yZ4z9HDrNcgjN4kr3tqHBKC/ihorTF0Tm8HFID+kOj8DIucXxpglYvGXNVF0
 i+rQjq6VWMbCoj9BdD6T7i2PjllvqwUeMbbE8VYJXYLXH7mc0QKFcXhXzeZyeDfVOfS8986MOPt
 Scbr1wk5zaid4gbs0eo6sr5nCZx4Qge5ubOYmeMZyXGnaGOVqFaVo8sYOcfAv9xhUW6+NEsfTBV
 2go4Ph/22APBiCpmsYyWGnf7RmfWeH3wUFzUwiBvByYRJqhDwy+O+Q1UG+C3LIymxEKGJR8gP8n
 e1/3XhlHUaeu41Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Refusing to unlock a frozen filesystem up front doesn't cover a freeze
that starts after the check. Revoking a stateid, or putting the walk's
reference on it after, can then drop nfsd's last reference to an
unlinked file, and the final iput waits for the thaw, holding
nfsd_mutex. NFSD_CMD_UNLOCK_EXPORT takes freeze protection only while
it closes the export's cached files.

Have nfsd4_revoke_states() and nfsd4_revoke_export_states() get freeze
protection before they look up each stateid, and hold it until they
have revoked it and put their reference. If they can't get it, they
stop and return -EBUSY without a reference to put; stateids already
revoked stay revoked. While SB_FREEZE_WRITE is held, a freeze can't go
on to SB_FREEZE_FS, so the final iput can't wait for the thaw.

Only trylock st_mutex under that protection: on overlayfs, an OPEN
holding st_mutex can wait in sb_start_write() for the upper filesystem
to thaw, and waiting for st_mutex would also order sb_writers before
it, where that OPEN orders it after. If st_mutex is busy, drop freeze
protection, wait 10ms and look again, and after about a second return
-EBUSY.

Holding freeze protection while revoking also lets a delegation's
timestamps be finalized normally, instead of being skipped with a notice
because the filesystem is frozen. Finalizing uses the revoker's freeze
protection rather than taking it again.

Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")
Fixes: 2eac189bb059 ("NFSD: Add NFSD_CMD_UNLOCK_EXPORT netlink command")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 163 ++++++++++++++++++++++++++++++++++++++++------------
 fs/nfsd/nfsctl.c    |  17 +++---
 fs/nfsd/state.h     |  12 ++--
 3 files changed, 142 insertions(+), 50 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 10514dbdcbff..e915c33a2bfc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -32,6 +32,7 @@
 *
 */
 
+#include <linux/delay.h>
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/slab.h>
@@ -1507,9 +1508,9 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	 * FMODE_NOCMTIME is clear now, so nothing later sets the times.
 	 * DELEGRETURN waits for a thaw as the WRITEs did. The laundromat
 	 * and NFSD shutdown may not, so they leave the times alone while
-	 * the filesystem is frozen. A caller that already holds freeze
-	 * protection says so: taking it again could fail, or wait for a
-	 * freeze that waits for the caller.
+	 * the filesystem is frozen. Revoking state to unlock a filesystem
+	 * already holds freeze protection: taking it again could fail, or
+	 * wait for a freeze that waits for the caller.
 	 */
 	switch (freeze) {
 	case NFSD4_FREEZE_WAIT:
@@ -2132,7 +2133,25 @@ static void revoke_ol_stid(struct nfs4_client *clp,
 		spin_unlock(&clp->cl_lock);
 }
 
-static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
+/*
+ * Revoking @stid, or putting the caller's reference on it after, can drop
+ * nfsd's last reference to an unlinked file, and the final iput then waits
+ * for a frozen filesystem to thaw. The caller holds nfsd_mutex, so rather
+ * than wait, it gets freeze protection on @stid's filesystem before it
+ * looks @stid up (see revoke_walk_start()), and holds it until it has put
+ * @stid. While SB_FREEZE_WRITE is held, a freeze can't go on to
+ * SB_FREEZE_FS, so that iput can't wait for a thaw.
+ *
+ * Don't wait for st_mutex under that protection, though. A task holding
+ * st_mutex can wait for a thaw of another filesystem: on overlayfs, an
+ * OPEN's copy-up or truncate takes SB_FREEZE_WRITE on the upper one. And
+ * that would order sb_writers before st_mutex, where such an OPEN orders
+ * st_mutex before sb_writers. If st_mutex is busy, return false; the
+ * caller drops freeze protection and tries again.
+ *
+ * Return: false if @stid's st_mutex was busy and it wasn't revoked.
+ */
+static bool revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			    struct nfs4_stid *stid)
 {
 	struct nfs4_ol_stateid *stp;
@@ -2140,14 +2159,10 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 
 	switch (stid->sc_type) {
 	case SC_TYPE_OPEN:
-		stp = openlockstateid(stid);
-		mutex_lock_nested(&stp->st_mutex, OPEN_STATEID_MUTEX);
-		revoke_ol_stid(clp, stp);
-		mutex_unlock(&stp->st_mutex);
-		break;
 	case SC_TYPE_LOCK:
 		stp = openlockstateid(stid);
-		mutex_lock_nested(&stp->st_mutex, LOCK_STATEID_MUTEX);
+		if (!mutex_trylock(&stp->st_mutex))
+			return false;
 		revoke_ol_stid(clp, stp);
 		mutex_unlock(&stp->st_mutex);
 		break;
@@ -2162,7 +2177,7 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 			dp = NULL;
 		spin_unlock(&nn->deleg_lock);
 		if (dp) {
-			revoke_delegation(dp, NFSD4_FREEZE_TRY);
+			revoke_delegation(dp, NFSD4_FREEZE_HELD);
 			drop_stid_export(clp, stid);
 		} else
 			nfs4_put_stid(stid);
@@ -2179,6 +2194,46 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 		drop_stid_export(clp, stid);
 		break;
 	}
+	return true;
+}
+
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
+/* Wait up to a second, in all, for a state's busy st_mutex */
+#define REVOKE_BUSY_WAIT_MS	10
+#define REVOKE_BUSY_TRIES	100
+
+/*
+ * Revoke @stid, found under freeze protection on @sb, and put it and the
+ * protection. If its st_mutex was busy, wait a little, with nothing held
+ * but nfsd_mutex, so that the caller can look it up again.
+ *
+ * Return: false if the caller has waited too long for a busy state.
+ */
+static bool revoke_walk_one(struct nfsd_net *nn, struct nfs4_client *clp,
+			    struct nfs4_stid *stid, struct super_block *sb,
+			    unsigned int *busy)
+{
+	bool revoked = revoke_one_stid(nn, clp, stid);
+
+	nfs4_put_stid(stid);
+	sb_end_write(sb);
+	if (revoked) {
+		*busy = 0;
+		return true;
+	}
+	if (++*busy > REVOKE_BUSY_TRIES)
+		return false;
+	msleep(REVOKE_BUSY_WAIT_MS);
+	return true;
 }
 
 /**
@@ -2198,11 +2253,17 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
  * Context: Caller must hold nn->nfsd_mutex with NFSD_NET_UP set.  Outside
  *          that window nn->conf_id_hashtbl is unallocated or freed,
  *          so the walk would dereference a NULL or dangling pointer.
+ *
+ * Return: 0, or -EBUSY if the filesystem is frozen, or if a state stays
+ *         busy for about a second. The walk stops then; states revoked
+ *         before then stay revoked.
  */
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
+	unsigned int busy = 0;
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2224,27 +2285,39 @@ void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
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
+			if (!stid) {
+				sb_end_write(sb);
+				continue;
+			}
+			atomic_inc(&clp->cl_rpc_users);
+			spin_unlock(&nn->client_lock);
+			if (!revoke_walk_one(nn, clp, stid, sb, &busy)) {
 				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
-					/* Allow cleanup after a lease period.
-					 * store_release ensures cleanup will
-					 * see any newly revoked states if it
-					 * sees the time updated.
-					 */
-					nn->nfs40_last_revoke =
-						ktime_get_boottime_seconds();
 				put_client_no_renew_locked(clp);
-				goto retry;
+				ret = -EBUSY;
+				goto out;
 			}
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
@@ -2286,11 +2359,17 @@ static struct nfs4_stid *find_one_export_stid(struct nfs4_client *clp,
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
+	unsigned int busy = 0;
 	unsigned int idhashval;
 	unsigned int sc_types;
+	int ret = 0;
 
 	lockdep_assert_held(&nn->nfsd_mutex);
 
@@ -2307,22 +2386,34 @@ void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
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
+			if (!stid) {
+				sb_end_write(sb);
+				continue;
+			}
+			atomic_inc(&clp->cl_rpc_users);
+			spin_unlock(&nn->client_lock);
+			if (!revoke_walk_one(nn, clp, stid, sb, &busy)) {
 				spin_lock(&nn->client_lock);
-				if (clp->cl_minorversion == 0)
-					nn->nfs40_last_revoke =
-						ktime_get_boottime_seconds();
 				put_client_no_renew_locked(clp);
-				goto retry;
+				ret = -EBUSY;
+				goto out;
 			}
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
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index e91c08a4ba26..37a90caae533 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -254,8 +254,9 @@ static ssize_t write_unlock_ip(struct file *file, char *buf, size_t size)
  * Refuse to unlock a frozen filesystem. Cancelling an async COPY waits
  * for its thread, which may be waiting for the thaw, and revoking state
  * can drop the last reference to an unlinked file, whose final iput
- * waits for the thaw too. Cancelling also refuses a copy whose other
- * file is on a frozen filesystem.
+ * waits for the thaw too. Revocation also takes freeze protection for
+ * each state, in case a freeze starts after this check, and cancelling
+ * refuses a copy whose other file is on a frozen filesystem.
  */
 static bool nfsd_unlock_sb_frozen(struct super_block *sb)
 {
@@ -318,10 +319,9 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 	nn = net_generic(netns(file), nfsd_net_id);
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb))
+		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb) ||
+		    nfsd4_revoke_states(nn, path.dentry->d_sb))
 			error = -EBUSY;
-		else
-			nfsd4_revoke_states(nn, path.dentry->d_sb);
 	} else {
 		error = -EINVAL;
 	}
@@ -2913,10 +2913,9 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb))
+		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb) ||
+		    nfsd4_revoke_states(nn, path.dentry->d_sb))
 			error = -EBUSY;
-		else
-			nfsd4_revoke_states(nn, path.dentry->d_sb);
 	} else {
 		error = -EINVAL;
 	}
@@ -2964,7 +2963,7 @@ int nfsd_nl_unlock_export_doit(struct sk_buff *skb, struct genl_info *info)
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
 		error = nfsd_file_close_export(net, &path);
 		if (!error)
-			nfsd4_revoke_export_states(nn, &path);
+			error = nfsd4_revoke_export_states(nn, &path);
 	} else
 		error = -EINVAL;
 	mutex_unlock(&nn->nfsd_mutex);
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 02883b22a70f..0b291826e225 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -998,18 +998,20 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
 #ifdef CONFIG_NFSD_V4
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
-void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
+int nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
+int nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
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
 static inline int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb)
 {

-- 
2.56.1

