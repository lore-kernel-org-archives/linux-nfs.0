Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598708;
	b=bIlKGbJkbEiNJPkNAUn7HGnQV/0IAs+iEyCU+SEoA5aC4uCIlvbiaXH3sudhOPWrUoh2
	 zcUiO/y8Q+V3EK3Cst2Zo0JGo5+nWs2XHDP7gdiNWMOb3i6Po4ATenXU4PPTd0kdfKRHO
	 kR8VyzF5iyeSD4SW1aeBdXdCGL+71NZaW0/OJFv1rdv7VdXihRFftu6sd3ZOjWy4ryfrj
	 dwoOlg0oP4uXymrEfhlnhrKhYJCELyMnGSb9iAOMhDhA3blyfhPgnIk1MMpxOJKy8Jr2O
	 PVri0lDII6HQphbhQJl4tFlv09yIKgFF43haGKrSYdkxwjbzoqKWH/e23S75vpe/4iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598708;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h5PlFf3CpwGCM7/rh9FK3KwZz93MRHsLhXxadJ9nbW8=;
	b=d9vrxCSifMpNh2TbfSXUey0UEtAR89DQm08T37Jy1mOGi7npA8m6TL4SHG7fWh0yc8Fn
	 xZYVBZxai6ATiJMPYV3QJM1xKjau03vA9AaP2jwTGLWHesS5gB2xAijSnDXst9e+0b/jC
	 KBiJSHWpiOpguurh5RbFq8MC+uUlOW9M5jQ849PqSGno5zDIVPl2wdwbuxQQCXa0YFzCX
	 qM44cnlLZ8kwMAS2k/Ic7QoGKNY+ITEwFutBg2dzSbhN/DCj8NkNuT+BD7EbyoJQz2iUQ
	 NlAMSMFN12pKIsnFmlzDO8D9YYDZgBbCgmGv+i2aoLitiZ61bgEYN5vAuHrdG2EZkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRArQ1D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621D760A260C;
	Fri, 18 Dec 2026 12:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRArQ1D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D96D1F000DA;
	Fri, 18 Dec 2026 12:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598708;
	bh=h5PlFf3CpwGCM7/rh9FK3KwZz93MRHsLhXxadJ9nbW8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hRArQ1D6Ew2MlMdYONbp4g4gczrEItMw5p75+DY7MqNG2iyqP55KT82ZAOY3ienGt
	 q9rLRGnsZDq/KQaoA1FXG0rk4uQKqSU4O0TJpTZaIg3FZDHmBCagU0xhVNUr1bdhpU
	 X00UDlvLMUpvUMhNrehgPiDUqkU59m2d7e8WNdGluduItAxcvREXn0l6mEKiQk1mp5
	 rDKv0A1h5YrBxNINjJZiXJ3EQPI5F39gbUPWM2vayqg59wP9X1413B+Nc3YsFqT3ek
	 8EVGwPfN9iY81aEDXgoRd9W+WIp0S6RE29pMhbPONwcXAaanbJfE6wwydJC3gGgE+9
	 zW8gnXmZZeqeg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:08 -0500
Subject: [PATCH v4 03/13] nfsd: don't cancel a COPY that waits for another
 filesystem's thaw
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
Message-Id: <20261218-delegts-wt-v4-3-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6390; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=j4G2grMWRoB/AKYsS7h9MU8tA0tn72pUHVI8zjPOG7w=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3tH/cTU32uFgd/BmdxAaS+zYZU25m7w/3/Q
 vRDkkT+QYWJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7QAKCRAADmhBGVaC
 FUd2D/0ZPlKTvBXEVW6Gg4ssCzhL/yXCwwLQwiD5UqcEpRFHUqXasA0w/jwQnM0M3uC9BfEUZ4J
 VEH+liThWqr09pHzzxUVe4vhrrYleZd+f7XXoUUSWdjdTtm88/a8Ii1jPDjUczOhyCVDlqQ//Vu
 hM8FqrD4ryxOfvgR1NYL1jXBRdLCdl9/hdlHx6d74ne0ZONJ+Rsyyx8Nfn+9sZUv/JxpPbovMXI
 fVhVamBwZig6LE9d+TK1QNkccMM+RoNxGS0P03XfjB6HmiFcw/3dwhzq68YECYmhIGyCVPBSr4W
 0aIji6BHMe0sPiCCX+8nx1VDjTj+hGWkVn4SajOr83VxAvZttdJvK8VItMLunsRjgWJxUcR4n2j
 dViZ1dSR+We3OIbDklGDmq425keJhvL6yIr50j85ikw21B2XGV5qWhfE7zZ+F4GHr4x+msTonfm
 WSB6ChKqVqnctj2mpUO29mn+aqVgPRODQSDN6mkhH9tiVzqhY8x8m/4PGWZm4NUCQGcqS2ccEtZ
 0HdICVYTgdgBmKuzyqcuQASYZOKW8l7xvil0LUprdeJh3qnRz7jRtXccwOIoNRiNHpNido7rxAG
 lWOW4bAL77RaCvfNh+BRQXVCwwAtN9OAeiY90ngDBOoYP1lY33ALcsa8fenKMX2tIZ/6rXzHRk+
 Xy+Py4Newkag5xA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Before revoking state, unlocking a filesystem cancels the async COPYs
on it and waits for their threads, holding nfsd_mutex. Refusing to
unlock a frozen filesystem doesn't cover a COPY between two
filesystems: it can be waiting in sb_start_write() for the other one
to thaw, and stopping it then waits for that thaw.

If an async COPY on the filesystem has either file on a frozen one,
have nfsd4_cancel_copy_by_sb() cancel nothing and return -EBUSY, and
return -EBUSY from the unlock without revoking any state.

Fixes: 3daab3112f03 ("nfsd: cancel async COPY operations when admin revokes filesystem state")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfsd/nfsctl.c   | 15 ++++++++++-----
 fs/nfsd/state.h    |  5 +++--
 3 files changed, 64 insertions(+), 8 deletions(-)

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
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index f368d6474aa7..e91c08a4ba26 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -254,7 +254,8 @@ static ssize_t write_unlock_ip(struct file *file, char *buf, size_t size)
  * Refuse to unlock a frozen filesystem. Cancelling an async COPY waits
  * for its thread, which may be waiting for the thaw, and revoking state
  * can drop the last reference to an unlinked file, whose final iput
- * waits for the thaw too.
+ * waits for the thaw too. Cancelling also refuses a copy whose other
+ * file is on a frozen filesystem.
  */
 static bool nfsd_unlock_sb_frozen(struct super_block *sb)
 {
@@ -317,8 +318,10 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 	nn = net_generic(netns(file), nfsd_net_id);
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_cancel_copy_by_sb(netns(file), path.dentry->d_sb))
+			error = -EBUSY;
+		else
+			nfsd4_revoke_states(nn, path.dentry->d_sb);
 	} else {
 		error = -EINVAL;
 	}
@@ -2910,8 +2913,10 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 
 	mutex_lock(&nn->nfsd_mutex);
 	if (test_bit(NFSD_NET_UP, &nn->flags)) {
-		nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb);
-		nfsd4_revoke_states(nn, path.dentry->d_sb);
+		if (nfsd4_cancel_copy_by_sb(net, path.dentry->d_sb))
+			error = -EBUSY;
+		else
+			nfsd4_revoke_states(nn, path.dentry->d_sb);
 	} else {
 		error = -EINVAL;
 	}
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..02883b22a70f 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1000,7 +1000,7 @@ struct nfsd_file *find_any_file(struct nfs4_file *f);
 #ifdef CONFIG_NFSD_V4
 void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
 void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
-void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
+int nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
 #else
@@ -1011,8 +1011,9 @@ static inline void nfsd4_revoke_export_states(struct nfsd_net *nn,
 					      const struct path *path)
 {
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

