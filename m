Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799494;
	b=nafbhfiO9gH8ja7D3O0sBIKz/MgbNpUhsVLcDZmeqaWC/qxmnZJ7y9c+eDcOn461uPuV
	 w/scpYr4MzRQTTPmGVUtm5aAYvspgwPaXl13P/iAx8uraGREwRQBOoKGzRpilxNNif6ve
	 Xpn4Ekdx069WlaMupUniXzYeSJ9idQtAauSQxXl+k0PlTlT0Y/UDkYnvyCFXNzeqe+5Vw
	 cXrWbzqR/7qQHBL86v1E+ds/K9qAmhJThxSlYnkfQtAlkxK2jL1bdnb2T5+bAKdaLKg1C
	 +r9obYVDdtdHCKtKCuhTfaiatUrmYN7IZ4QePtUn6C8+b28zaE+4trKyZCR/UpJgAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Vv1UlbCtwcQHBqpGfaVqgygwX+a4dXUP4UxzZQoj24=;
	b=yGM+SCWn1HNqoa/O6oidugLkk/s/DrfnztFGzIpCqK6euAnwX85dB/5OGRMTcJE5YQII
	 8rEurafNATXnNyNi++8kGuCYC/tPgt94JIYy74KWJ8d5SDwy5R9Ge3y0n+b9taUA8O+h6
	 nXu4EZdCVgOSzQredwhytmHmad8XcjFDhwXC1Y4Y+8hNlMGCMvJPzjDqzbuferWMwU0ei
	 aGSKklmQ23UDZdXF2P9bG62ohM79Gs/7CHF3qJIe/5FAVOo8RaH0MrSqRYPh9YeoLV9wF
	 eJKdRhWdrK9XyGW/Gx6aBFZ5DsMMW4wDRl+Am5/jzVW1zjWm6StYlDcSWdduF4TZZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtOSSXMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D41B606A31A
	for <linux-nfs@vger.kernel.org>; Sun, 20 Dec 2026 20:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtOSSXMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2F41F000D9;
	Sun, 20 Dec 2026 20:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799494;
	bh=7Vv1UlbCtwcQHBqpGfaVqgygwX+a4dXUP4UxzZQoj24=;
	h=From:To:Cc:Subject:Date;
	b=jtOSSXMT+zTWtHhksxsFmnY7nRE2gvzMwKr2meStVZ/jnyB4suq6YcZNyzzgbIv/T
	 VoyUMd+4M8Gl9HMpybxofQKg5p6rjYcAW0vWfajwENyBo90LbwIaZKuEmHgnrqbaci
	 6KF4TQIokxipxvPO3UNFpy1ygYDzahsLmZ0y00DZetCRgz7E6B+ckAEE2NFArvjuLs
	 Gg7LrtLB1wubdZOs6U/R8OZpkdyB4F65c8DzHKwrapoAyV/tePqzYFIGQQBGsvw+Ga
	 1//UvZqGXJSykJLMMDdxsmgb2Ca1vkxrX99ekqR+vv8AxMlbfpJO9mKcXD1b3PzE2N
	 FYWq2knhPb8gw==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH] NFSv4: stop proxying explicit utimensat times via TIME_DELEG
Date: Mon, 21 Dec 2026 04:44:43 +0800
Message-ID: <20261220204443.1696189-1-zlang@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the server grants an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754)
delegation, the client is the authority for the file's times and
passes them back at delegation return in a SETATTR carrying the
fattr4_time_deleg_access/modify attributes.  Per RFC 9754, those
attributes only carry I/O-driven time progression: the server
ignores a presented time that predates the original time, and clamps
a future time to the current server time.

nfs_setattr() routed every mtime update into this channel while a
delegated-mtime delegation was held, including explicit-time
utimensat calls (ATTR_MTIME_SET/ATTR_ATIME_SET).  Such values are
arbitrary and frequently fall outside the RFC 9754 window, so they
were silently lost at delegation return (reproduced by xfstests
generic/258): with touch -t 196001010101 the server answered
NFS4_OK to the return flush yet never applied the time, and a
future time such as 2030 was clamped to the current time instead
of being stored.

Stop caching explicit time setattrs locally.  With an explicit time,
nfs_setattr() now leaves the attributes set and falls through to the
normal SETATTR path, bringing delegated-mtime in line with
delegated-atime.  When a delegated-mtime delegation is held,
_nfs4_do_setattr() returns it first so the return flush carries the
pre-setattr I/O-driven times and cannot re-send the explicit values
through the RFC 9754 window check, where a future time would be
clamped and overwrite the value just applied.  If the return fails,
the setattr aborts with that error instead of proceeding with the
delegation still attached.  Because this is gated on
nfs_have_delegated_mtime(), plain write delegations and other
setattrs are unaffected.

Plain touch (utimensat with NULL times) and writeback are unchanged:
they are still cached locally and flushed at delegation return as
designed.

Link: https://lore.kernel.org/linux-nfs/ax67vIXN5bMM6c6y@zlang-mailbox/
Fixes: aba41e90aade ("NFSv4.2: fix setattr caching of TIME_[MODIFY|ACCESS]_SET when timestamps are delegated")
Cc: stable@vger.kernel.org
Signed-off-by: Zorro Lang <zlang@kernel.org>
---

Tested on v7.4-rc7, NFSv4.2 over XFS, fs.leases-enable=1:
 - Explicit times (1960, 2020, 2030): applied immediately on the
   server without unmount; future time (2030) is stored intact
   without clamping, and all values persist across cycle mount.
 - Plain touch (UTIME_NOW): still cached locally and flushed on
  delegation return.
 - atime-only (touch -a -t 1960) and mixed utimensat (explicit atime
   + mtime=UTIME_NOW): both reach the server as expected.
 - Writeback ordering (32K dirty write without fsync + touch -t
   1960): server observes both size=32768 and mtime=1960 with no
   delayed-writeback clobbering.
 - Wire capture: touch -t triggers DELEGRETURN (with TIME_DELEG_*
   flush) followed by a plain SETATTR (TIME_ACCESS_SET /
   TIME_MODIFY_SET); no TIME_DELEG_* flush occurs at unmount.
 - xfstests: generic/258 passes 6/6 runs (previously 3/6 and 8/9
   failures), and the nfs "-g quick" group passes with no
   regressions.

New xfstests coverage for the explicit past/future times,
atime-only, UTIME_NOW, and writeback-ordering cases above (both
generic and NFSv4.2 delegation-checked variants) is in progress.

Thanks,
Zorro

 fs/nfs/delegation.c | 23 +++++++++++++++++++----
 fs/nfs/delegation.h |  1 +
 fs/nfs/inode.c      | 42 ++++++++----------------------------------
 fs/nfs/nfs4proc.c   | 15 +++++++++++++++
 4 files changed, 43 insertions(+), 38 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f716..f6fe8ffbcd15 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -808,7 +808,7 @@ void nfs_inode_evict_delegation(struct inode *inode)
 }
 
 /**
- * nfs4_inode_return_delegation - synchronously return a delegation
+ * __nfs4_inode_return_delegation - synchronously return a delegation
  * @inode: inode to process
  *
  * This routine will always flush any dirty data to disk on the
@@ -817,21 +817,36 @@ void nfs_inode_evict_delegation(struct inode *inode)
  *
  * Returns zero on success, or a negative errno value.
  */
-void nfs4_inode_return_delegation(struct inode *inode)
+int __nfs4_inode_return_delegation(struct inode *inode)
 {
 	struct nfs_inode *nfsi = NFS_I(inode);
 	struct nfs_delegation *delegation;
+	int err;
 
 	delegation = nfs_start_delegation_return(nfsi);
 	if (!delegation)
-		return;
+		return 0;
 
 	/* Synchronous recall of any application leases */
 	break_lease(inode, O_WRONLY | O_RDWR);
 	if (S_ISREG(inode->i_mode))
 		nfs_wb_all(inode);
-	nfs_end_delegation_return(inode, delegation, true);
+	err = nfs_end_delegation_return(inode, delegation, true);
 	nfs_put_delegation(delegation);
+	return err;
+}
+
+/**
+ * nfs4_inode_return_delegation - synchronously return a delegation
+ * @inode: inode to process
+ *
+ * Wrapper that discards the return status of
+ * __nfs4_inode_return_delegation() for callers that do not care,
+ * such as nfs_rpc_ops.return_delegation.
+ */
+void nfs4_inode_return_delegation(struct inode *inode)
+{
+	__nfs4_inode_return_delegation(inode);
 }
 
 /**
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index cd6142939d34..3f763108cd56 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -46,6 +46,7 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 				  fmode_t type, const nfs4_stateid *stateid,
 				  unsigned long pagemod_limit, u32 deleg_type);
+int __nfs4_inode_return_delegation(struct inode *inode);
 void nfs4_inode_return_delegation(struct inode *inode);
 void nfs4_inode_return_delegation_on_close(struct inode *inode);
 void nfs4_inode_set_return_delegation_on_close(struct inode *inode);
diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 5a682f74d7d1..4591ff434817 100644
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
 
@@ -756,21 +736,15 @@ nfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			attr->ia_valid &= ~ATTR_SIZE;
 	}
 
-	if (nfs_have_delegated_mtime(inode) && attr->ia_valid & ATTR_MTIME) {
+	if (nfs_have_delegated_mtime(inode) &&
+	    (attr->ia_valid & ATTR_MTIME) &&
+	    !(attr->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET |
+				ATTR_TIMES_SET))) {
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
+		attr->ia_valid &= ~(ATTR_MTIME | ATTR_ATIME);
 		spin_unlock(&inode->i_lock);
 	} else if (nfs_have_delegated_atime(inode) &&
 		   attr->ia_valid & ATTR_ATIME &&
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..76cbe9f89bdc 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3347,6 +3347,21 @@ static int _nfs4_do_setattr(struct inode *inode,
 	/* Servers should only apply open mode checks for file size changes */
 	truncate = (arg->iap->ia_valid & ATTR_SIZE) ? true : false;
 	if (!truncate) {
+		/*
+		 * An explicit time setattr must reach the server as a
+		 * plain SETATTR.  If a delegated-timestamps delegation
+		 * (RFC 9754) is held, return it first so that the return
+		 * flush carries the pre-setattr I/O-driven times, instead
+		 * of re-sending the explicit values through the TIME_DELEG
+		 * window check, where a future time would be clamped and
+		 * overwrite the value just applied.
+		 */
+		if (nfs_have_delegated_mtime(inode) &&
+		    (arg->iap->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET))) {
+			status = __nfs4_inode_return_delegation(inode);
+			if (status)
+				return status;
+		}
 		nfs4_inode_make_writeable(inode);
 		goto zero_stateid;
 	}
-- 
2.56.1

