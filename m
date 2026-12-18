Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598009;
	b=xJ7ZMf8e6awWhbn5qMcp9hPuBWRDhTmKicCqZGj+Vt4x1YpCikoTOom8ZojkoL9ea0M7
	 e54AKPoqnVI+lEJ0eMOS9VJC1ce5omdsK8sALm+0YuCdo3bnpu5gXSJwkJb1iX5H9V7P6
	 XIShzRSCEyyqv2z77K95ZxXJ9LRpi+w+nQ1r01TI6xkdqpYpVISVr1P4DXlmVS8o6109u
	 2E7n/Nz22twzhePyTF08VJdBa2B3GOcET7YwYW0uDXncLpOYqynEhjhPLo6FHPMvh1Lb9
	 NSAYJyzuZgCbMv/YCjEa2TvRKNUOmaBT3Y9YmuDplEvn/2B5XvvUJAeUKL2HVNGNr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598009;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h9TleXIPRqJVmq2GUW2XqHzpGKpAsyuvJtkgWyk7CBs=;
	b=k19IDbvRsdOf+dCUCUAzMKou2Jsst6oV09LLPRtQQHnJHohX17whBKjQ++lmdL8SgQk1
	 NX3RjDseFxzGXEi0ERVqt0mptGbiBE26ZRBeIO1S37pk7VoCID1qTx+kXCfSLjJNmFSRu
	 KLqqtkQ2NaQ4yPqFTooc/pb/6ztPWoQv7kGzYk2lCNu+qmSddLyMwfzvJdbkFpAispErX
	 3FG0e4K2K8gP5iIiLIUIBQ80oT2LcaZwD6Dh3BGfYZ6ppxxFGIKuHUhSAaT3Gn4PcgFvK
	 OQKW7kQhyCE0Vi3hWHYpHKesUCkDXdPmIdD9RBQuSpjfpe9cC2Z3tifRGQHHDhhK3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQSE49QA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3C9606A32D;
	Fri, 18 Dec 2026 12:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQSE49QA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6091F008B0;
	Fri, 18 Dec 2026 12:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598009;
	bh=h9TleXIPRqJVmq2GUW2XqHzpGKpAsyuvJtkgWyk7CBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fQSE49QAgq1UguVxMMjdSYXDsInewYUVtnicZLCoYjCDf+06nXrc8DBS2fsPmmSAu
	 amfmpXwl5/NHbVB/lkDng/bi3sq5gLLFOm0FDBipmPBxbr0LWnqurpa/rdsGH+tslp
	 i+0v6N1s8/1yXDZolRAstI9pXec8U+/EUx6MSgeUMg7Qellsw0DbER2+EwDH8pvgus
	 pifv/J4Bz4H0DJuYmLucBut8sTbunNk+X/K/ImzsHs8oV1sZ5TddggzXY9wvCDPBa1
	 SHhIaCvQTqMEOdE9iUaZ7Jew0d9djTu1wICbrtI6/VhSZBjc0eh4lMWvfsYfgG5TB1
	 9+ByftUrZWV8A==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:21 -0500
Subject: [PATCH v3 12/26] NFS: send explicit timestamps to the server under
 a delegated mtime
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
Message-Id: <20261218-nfs-write-congestion-v3-12-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4364; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=efRKJMjYtp97FDOrB+aaNUKoTBNCuHJuhssw9n6sQww=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsmbkm93iJzutcptpMTMkI6QZx+Ks2jroHUi
 2BCHpsSInuJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJgAKCRAADmhBGVaC
 FUFBEADMR1k7a6UC1jTFb5QJFCdYchiWtUL0Y/fjAlUWXbOhICBmgMb1oTdXygeqQUZLHrfaDK5
 6er7WpN43AP/aePc+bTzQhYRQMiYpDXVBlSoagUqPB20DevHjnkJ+piVsU73WZXfin4dhNKKvQE
 BEDuXMUFRJdYqWCXJB2wTupLtj052ejPcDXPL8kRJNKPwakXRdDUCKsZroUGnmdaTfXA28LP+5P
 P9vvPnWWyAZUKR6sFH2UwqaMi84ACVNqibGOarOST8SLtRlJ2DEvhZxeLl3dXcMjSFgjghFmhFn
 8uo2YJ7du9lY8RcRef59+cJC6Ot5C1IXZTRBoj5gHRAFWJBsa4dHeD8dP4JC7IRNLMBX7MCWqS2
 vvTqROAJaPdO1vdKCQCmyWqjaYkPDyWcEO0YzkIHZPAY6O8GkaruwTFVSdTtGBh7D/KrGRE9G7x
 /JKrYwo0coeIVlydcUA7Fo96RY07b2ulzhMwczG6NLM3ylRfjnPiDDKmBKVQkVBJfC2EGDRs5xu
 NrLth1LhCc7OdP0Zhmn65menu7K7dUhwQ5FG5TtN1dSK43/qK3wwphYj4BbBDFN+GuuJSqrryIu
 bPfqH51Y+rSb+pTlMLv9QC8KOVFGEzlKHzVBBUngsPrlzWi2kNR0594VeUjNc4q3TOgPxjpH3Fd
 flGvBo4l6cGUr8Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When the client holds a delegated mtime and the file's owner sets an
explicit time with utimensat(), nfs_setattr() applies the time only to
the client's inode and removes it from the SETATTR. The server learns
of it later, from a CB_GETATTR reply or from the TIME_DELEG_ACCESS and
TIME_DELEG_MODIFY attributes that the client sends when it returns the
delegation. But RFC 9754, section 5, has the server apply those times
only when they are later than the times it already has, and not later
than its own clock. Since commit 3952f1cbcbc4 ("nfsd: fix SETATTR
updates for delegated timestamps"), knfsd does this. A time in the past
is lost, and a time in the future is clamped to the server's current
time.

So "touch -t 196001010101 f", "cp -p", tar extraction and similar
operations on a newly created file can leave the creation time on the
server. generic/258 fails this way when the server grants
OPEN_DELEGATE_WRITE_ATTRS_DELEG.

Stamp the current time locally, as before, but send an explicit time
to the server in the SETATTR, as nfs_setattr() already does when the
caller doesn't own the file, and as it does for an explicit atime under
a delegated atime. The SETATTR asks for the new times in its GETATTR,
and nfs_setattr_update_inode() applies them. nfs_setattr() writes back
dirty data before it sends the SETATTR, so earlier writes can't change
the mtime that was set.

Remove nfs_set_timestamps_to_ts(), which has no other callers.

Fixes: aba41e90aade ("NFSv4.2: fix setattr caching of TIME_[MODIFY|ACCESS]_SET when timestamps are delegated")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c | 46 ++++++++++++----------------------------------
 1 file changed, 12 insertions(+), 34 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 037a1a78a06a..808ebe7cbc86 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -663,24 +663,6 @@ void nfs_delegated_ctime_raise(struct inode *inode,
 }
 EXPORT_SYMBOL_GPL(nfs_delegated_ctime_raise);
 
-static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *attr)
-{
-	unsigned int cache_flags = 0;
-
-	if (attr->ia_valid & ATTR_MTIME_SET) {
-		/* The stamp is always after the old ctime */
-		inode_set_ctime_to_ts(inode, nfs_delegated_stamp(inode));
-		inode_set_mtime_to_ts(inode, attr->ia_mtime);
-		inode_maybe_inc_iversion(inode, true);
-		cache_flags |= NFS_INO_INVALID_CTIME | NFS_INO_INVALID_MTIME;
-	}
-	if (attr->ia_valid & ATTR_ATIME) {
-		inode_set_atime_to_ts(inode, attr->ia_atime);
-		cache_flags |= NFS_INO_INVALID_ATIME;
-	}
-	NFS_I(inode)->cache_validity &= ~cache_flags;
-}
-
 static void nfs_update_atime(struct inode *inode)
 {
 	inode_update_time(inode, FS_UPD_ATIME, 0);
@@ -732,8 +714,6 @@ nfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	struct nfs_fattr *fattr;
 	loff_t oldsize;
 	int error = 0;
-	kuid_t task_uid = current_fsuid();
-	kuid_t owner_uid = inode->i_uid;
 
 	nfs_inc_stats(inode, NFSIOS_VFSSETATTR);
 
@@ -756,21 +736,19 @@ nfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			attr->ia_valid &= ~ATTR_SIZE;
 	}
 
-	if (nfs_have_delegated_mtime(inode) && attr->ia_valid & ATTR_MTIME) {
+	if (nfs_have_delegated_mtime(inode) && attr->ia_valid & ATTR_MTIME &&
+	    !(attr->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET))) {
+		/*
+		 * Stamp the current time locally. An explicit time goes to
+		 * the server in the SETATTR instead: the server moves
+		 * delegated timestamps only forward, and not past its own
+		 * clock, so a time set only here could be lost.
+		 */
 		spin_lock(&inode->i_lock);
-		if (attr->ia_valid & ATTR_MTIME_SET) {
-			if (uid_eq(task_uid, owner_uid)) {
-				nfs_set_timestamps_to_ts(inode, attr);
-				attr->ia_valid &= ~(ATTR_MTIME|ATTR_MTIME_SET|
-						ATTR_ATIME|ATTR_ATIME_SET);
-			}
-		} else {
-			if (attr->ia_valid & ATTR_MTIME)
-				nfs_update_mtime(inode);
-			if (attr->ia_valid & ATTR_ATIME)
-				nfs_update_atime(inode);
-			attr->ia_valid &= ~(ATTR_MTIME|ATTR_ATIME);
-		}
+		nfs_update_mtime(inode);
+		if (attr->ia_valid & ATTR_ATIME)
+			nfs_update_atime(inode);
+		attr->ia_valid &= ~(ATTR_MTIME|ATTR_ATIME);
 		spin_unlock(&inode->i_lock);
 	} else if (nfs_have_delegated_atime(inode) &&
 		   attr->ia_valid & ATTR_ATIME &&

-- 
2.56.1

