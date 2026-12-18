Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598707;
	b=sjlpKn3AmgDpwFwaLuiqYE4CVxWIkxzkEuRb10ieISW686CyAGkn9acC/xlPvX59/Rv2
	 F9XxXFEVVtSnjR21OAgjPGFXR0HXFCsPncYOZNaoVLbRgX1CtBTStXzeXiQWaCm94RMmL
	 PMI+SQ2VlcK/e9Hi9+Ik0C5jh2lnQFgCFLIlhfZZV2XoUgACMbhoGk1j13HoHBgf2k0km
	 UKCjzCEZJS2AHA+cEWMnSNgbuWTNT+aSlfq+Z4jv30Srg3NdraOmcjwRV/xLJEUrcS2Mi
	 Rsm18Ye2ynBeHCCCMZ/vS4BZE/IhKeNjbwfAxj2HgpAthMywXMhFbYGkRQ/TuWmrK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598707;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P2e7aHSPmKnBn9SiI8HRZ/P9soeITJIkNyWJ9y34sE0=;
	b=2di05g8DZadIuloKc1HFps+t7zC+VCxfvj7NiKzWPdZAC8vaEmf0EMIBlImFGsJwszJh
	 C/6gOpAEQyQar3JMNmvPeMmnLvgLoSSiZoHfNxpX908GvA9npC+vKjwA7oB23gUmT99A2
	 u+9AWZwDuXPGvtfp1567UVaZMpIA10hvduHdxDsxA2S1czFF5bIrR504BAIZjlNmpKUu7
	 Iq/TtEjMkxLsDG+a3AMlCH813a/8O7vJLoMG1V0Tv5o6Ll6n/a9jHnhlHW6/U+VKAJLps
	 AG048XqJ5RL16g+8jBDzUOil7SeZXqkJ0p3W1R6B+m0Wh2KOHW10I9PgOSWycvi72+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+vWIUWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1771606A6A6;
	Fri, 18 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+vWIUWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F061F000D9;
	Fri, 18 Dec 2026 12:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598707;
	bh=P2e7aHSPmKnBn9SiI8HRZ/P9soeITJIkNyWJ9y34sE0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A+vWIUWeb4wP/p4yoWVv9eNtMNjnviTQHNK1/HMNPhdwQkQN+bjHqom2J/ltJnZA6
	 3kLmIQUEgOIAXEBzCbUnurkzEMc5QDyJaVduFnj6l7CAAEvBLqZN1w6tTFZx2TIhty
	 Pu32gp27vhYkFWN4+cZi7a2eqWBRF4PLofwmv4mj3t16V7fDUBj4xRpM7y73T1Tmev
	 Tbb+eKbg8dQNU4yQ/FGwPm/Ri+boqgI7PGQ9MVj47sMx/I9q1jGqzd6/gqBEFtQpNk
	 xHQ5r+p1VsVrYICWNqE5LoQezmnZCBPcPcYpgvlYHUm3QNuMNjPEww5IMtKfv70kqE
	 WvtwQtpfKPfCQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:07 -0500
Subject: [PATCH v4 02/13] nfsd: don't close an export's cached files while
 it's frozen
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
Message-Id: <20261218-delegts-wt-v4-2-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3764; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=4t8rYJ3XKS41JQRAJBR3TwVOCKkAzngV8PIqmOqq1to=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3tXMGn51bVrne8cnxmmwa3sxKUiArxG51T3
 PRVfLkV77+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7QAKCRAADmhBGVaC
 FQY8EACm97fK3BzaKxyD33nccvgrqU3565uvpNI3AcAe9NFhtHVFgpEH31Vt1mSmpwVTaEkw8fH
 20rpf9Y9CRNcfp6t+RexnQHAa2DGPjzXPTj9L2aR2q4mSaPUhMXp30Qdh36kEODzTphYy3HaErC
 NxKVE5wfS08hPRpbp0MJwGFqq58YSWmyKD/7tOFSFJZx6TSC/sspuMN8G0l63Di5G+70bpWKgX1
 D1FvWiCCOqWbNCb/3MyuYcEa0b5sYafNKVqZdMrSZBf1BPIICh/FAoDkPXWh9sDcY/78azBblIR
 rRMWnwbr1PiiHIhP1c/qUGNBa5Z5woIX2bi04uXgGx0ryzs9V3TTTeCU4P7YTEnl2lfu2TH6Ow5
 B0DmI+dVtQVIOe3JWm9TWQhqf1XQbWH9Gtj7032XqbP3MFsfb5LeCft5egFOLrC6R+VP9/M5sc9
 Z4FNlxigGHS6z0Kkxb9MpcJ7gJ2Hw5NnGpN+slmFHKjRsY/kQ3t1+xCaXStOEnSl4akOlqAZHLn
 rIgG8fhNHG2MnJZgjHVV/S/bpnGwB3UuGHPem1r6WW9SYKpq53YpM/37fsSbZ64O8zQI7mHPj3s
 wrxS7aQJFlMwE9rT6vLTgklYU3ZNigsEKKwVpSVauLaE0I6t8LHrOh6Pn0EWH/Y+cnzDGDMLDmp
 5ghAn8HqxHWekaQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

NFSD_CMD_UNLOCK_EXPORT closes the export's cached files in
nfsd_file_close_export() before revoking its state. Closing a file can
drop the last reference to an unlinked inode, and the final iput then
waits for a frozen filesystem to thaw, holding nfsd_mutex.

Hold freeze protection while closing the files, and return -EBUSY if
it can't be had, without revoking anything.

Fixes: 9870b5cb9218 ("NFSD: Close cached file handles when revoking export state")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/filecache.c | 18 +++++++++++++++---
 fs/nfsd/filecache.h |  2 +-
 fs/nfsd/nfsctl.c    |  5 +++--
 3 files changed, 19 insertions(+), 6 deletions(-)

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
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 4784648b6ebe..f368d6474aa7 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2957,8 +2957,9 @@ int nfsd_nl_unlock_export_doit(struct sk_buff *skb, struct genl_info *info)
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd_file_close_export(net, &path);
-		nfsd4_revoke_export_states(nn, &path);
+		error = nfsd_file_close_export(net, &path);
+		if (!error)
+			nfsd4_revoke_export_states(nn, &path);
 	} else
 		error = -EINVAL;
 	mutex_unlock(&nn->nfsd_mutex);

-- 
2.56.1

