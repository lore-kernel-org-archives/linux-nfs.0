Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598017;
	b=qtHSfFnPn/tY/8JGFxVZRRgya6IfI6+ZWLDNFsqGkFZXIc3fM6THKuCt88+6PwWmDPgn
	 IAl6HKe+zgEOcJbSkJkSDrdNHr2JTvIJfvOThIBnjkwxfdBE49/JbVQKF6BkbjD/woyPH
	 q8xYNJ+46IGJXE7mfiw96yk5ff3g7Vq8wX5+j3iMaCBKfxh7Qpn84kVj+epfGP5A9JhFi
	 Fn9xrLSR+rUdB3qr8Mvm2alsDl6HCNQElCwa7NK4uXIZJrfMQHIi3/i7x3p7i3MHvjzqp
	 +exP4E4sv+cfbTH/gfb5/qcpiiLM8lzWOzIabQ7Umwbpuf92h81s8RD4rnV7mXd2pqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598017;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HUxRxj6vl/32Nx7wJa1flxSS3y+2gfVV4dENv0/XgJ8=;
	b=i5waXCa/kj0sFCXFq+BGK7ulARUU3Nh5PsQXLpZrWB+lzPXTDphFAdqA5fvlnRL48dSs
	 yxZYxUA+9NKuiwSpcw+hT6xIKDTE49oqVP+hu7Ak/jDCj8umUVn8J9IMK11IbfiR790L/
	 ERe2s2i3NH3aV/HHKh74d0Mdt/UiZCkvZ7hJkxKlTtvnkb/HfhDd0cATbpehcKlmGX92O
	 ot+HE36YcSdHful5R641HqcGvj2GmNPrzcYHmhtUjblOOc2KLXnuQHqbNzxyL7ddGADx6
	 ES0K166DLWFYLHJDd5TC7kNqILnSFdS0EUPvTTqZgaxHxQqxlddU1LpfKEbPUD6lKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfFuXWBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F297A606A32E;
	Fri, 18 Dec 2026 12:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfFuXWBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55881F008B5;
	Fri, 18 Dec 2026 12:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598016;
	bh=HUxRxj6vl/32Nx7wJa1flxSS3y+2gfVV4dENv0/XgJ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BfFuXWBNGP3k4FT8zCcDc8sDejqY1QHBfkB9nd91MX0fS4jXJDdAgevaX5lq+PoV1
	 HC2Yd34qPuJGfDLm2f4ifi7CA0hHyde7Lq6SsiBElHR/EUZNNpKJpOyukk4xsA/vjM
	 UD0ESeBrQ3SByunWMrOnmfJpgcVZcqv9Hg8mBXLrjgJjuVA2pkssUXgZe8p6MZKQel
	 L+Wrnb4kUkLRlnh19FgBNX2l3+izJK3c6ymPEVizBhQx4AzPq2D8qZPZUmE/4xJ5sl
	 rLtNNI6JzLX85tYIo4O30C4PyqM8+KNmmm5CaANqCewRx/KTCrlMjJIUTVYXcZubv/
	 s9KhVmf9y/yHw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:27 -0500
Subject: [PATCH v3 18/26] NFS: discard the data of an unlinked file instead
 of silly-renaming it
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
Message-Id: <20261218-nfs-write-congestion-v3-18-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15356; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=j3P35h9gC6jF6cQfXSq+lT8lz7HW3NxeHPaNvWKDhr0=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsoM483mYtcn2X9tKV9sD5bqORx48d3Ko9Af
 CMbOvPySd+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKAAKCRAADmhBGVaC
 FVBSEADK+l0aigYXfgqhc204pwcoz2X4f9EFBq+0Rx8d3fEYbxZN4QgB4Gs9lRDLN8RWp60F1sR
 GwF9G+nv7WGt47BaF//GPcwzkxkz7Tok3Jfn5w/o3d5Sp0IhI1+TB9iwb343YMxtx4EhUFEOKK6
 yjVR0zlJp8lu3ByM5ZWpMIC5amHO5JfOwwZyhiWrehxAphCXIhOXVGZFsW1gWWcuFEpQYADu6WQ
 pwdHITSUPb+MnCE5LtOfbDL8xjaJrK2BciQC4DBWWFG/NbugStCuVYvWAZBmuNVmr0yxL3NAFQE
 uKsDBvVCHNZz27cKRPySVgteB3Jm8ANUTyV2BFkuLKj+Uo9TlXACWZ5AuCQrkY0w65NTCRtEaNk
 1vm+jtgYica8B1jWjnav5BBWbVbf8buo7MWvA2TtzSwdB1nMi5Xro295kaiwzYGnCiFcBSY0Y2r
 GlCZHmBX3bCw+HbyLNzTOeJMgMoVeuzQJiJhsRVFudK+2/dt6qEvLoxIhSd0IdsS8pzbY86VxV9
 4+Rhh/G4x94B48NiXL5MdzXmXx72qmFZtBDZTzSjGN5JzFl9k/ZXpKcAO4T9aTnYnGbAZ8bnA6u
 OkskoY1SC3rc2nyST0GxVpKRRSZ2xOv4CSQkS5qwnbFsWZ/2N+BQtZ6NRY9F6xkIoIiPPZfjeNX
 Hw/B+PReq0hUYHw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

close() under a write delegation whose space_limit lets the client keep
the data cached starts writeback but doesn't wait for it, so after the
last close() the file's WRITE and COMMIT requests may still be queued or
in flight. Each request pins an open context, which holds a reference to
the dentry. unlink() sees the extra references, takes the file for open
and silly-renames it. The .nfsXXXX file goes away once writeback
finishes, but until then rmdir() of the directory fails with ENOTEMPTY,
so "rm -rf" right after writing the files fails. A later patch in this
series makes close() skip the wait under any write delegation, which
extends this to knfsd; generic/154 and generic/155 then fail this way.

If the name being removed is the file's last link and no file is open on
it, nothing can read that data again. Discard it instead, as a local
filesystem does. A file is taken as unopened if every reference to the
dentry, other than the caller's own, comes from an open context with
NFS_CONTEXT_FILE_OPEN clear. A reference from anyone else, such as an
open() that has looked up the dentry but not attached its context yet,
makes the counts differ, and the file is silly-renamed as before.

The cached i_nlink is reliable only while the client holds a write
delegation, so nfs_unlink() now:

- checks under d_lock that the file is a regular file with one link,
  as reported by the server (without numlinks support, the client makes
  up a count of 1), that the client holds a write delegation, and that
  only unopened contexts hold the dentry (nfs_can_discard_unlinked());
- holds the delegation with the new hold_delegation rpc op, and
  silly-renames as before if that fails. Once the delegation is held,
  so that no other client can change the link count, the op checks it
  again: the delegation may have replaced the one the first check saw.
  If the count has changed, or is no longer valid, the hold ends and
  the delegation is returned;
- sends the REMOVE, which doesn't return the held delegation and so
  doesn't write back;
- ends the hold with return_held_delegation, which returns the
  delegation, and then discards the cached writes if the REMOVE
  succeeded and the server took the DELEGRETURN with NFS4_OK.

A server can let another client add a link while it doesn't know of the
delegation: knfsd allows LINK during its grace period, before the
client reclaims the delegation after a reboot, and a revoked delegation
can be granted again. So a reclaim, or a new grant of a revoked
delegation, invalidates the cached link count, and if it finds the
delegation held, sets NFS_DELEGATION_HOLD_BROKEN, which keeps that hold
from discarding. The reclaim invalidates the link count before it looks
for the hold, and the hold is set under the delegation's lock before it
checks the count, so a hold taken during a reclaim sees one or the
other.

Neither the discard nor the return waits for the I/O already in flight.
It finishes on its own and releases the open contexts it pins. knfsd
keeps an unlinked file reachable while an open stateid holds it; a
server that doesn't can fail those requests, which affects only data
nobody can read.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/delegation.c |  77 +++++++++++++++++++++++++++++++++---
 fs/nfs/delegation.h |   1 +
 fs/nfs/dir.c        | 111 +++++++++++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 179 insertions(+), 10 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 57008aaad896..5af918ebeab1 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -249,6 +249,29 @@ static int nfs_delegation_claim_opens(struct inode *inode,
 	return 0;
 }
 
+/*
+ * The server may have let another client add a link to the file while it
+ * didn't know of @delegation: after a reboot, before the reclaim, since
+ * knfsd allows LINK during its grace period, or while the delegation was
+ * revoked. Whoever checks the link count must ask the server again, and a
+ * hold for a discard (see nfs4_inode_hold_delegation()) can no longer
+ * vouch for it. Called with delegation->lock held.
+ */
+static void nfs_delegation_break_hold(struct nfs_delegation *delegation)
+{
+	lockdep_assert_held(&delegation->lock);
+	if (test_bit(NFS_DELEGATION_HELD, &delegation->flags))
+		set_bit(NFS_DELEGATION_HOLD_BROKEN, &delegation->flags);
+}
+
+/* Make the next check of @inode's link count ask the server */
+static void nfs_inode_invalidate_nlink(struct inode *inode)
+{
+	spin_lock(&inode->i_lock);
+	nfs_set_cache_invalid(inode, NFS_INO_INVALID_NLINK);
+	spin_unlock(&inode->i_lock);
+}
+
 /**
  * nfs_inode_reclaim_delegation - process a delegation reclaim request
  * @inode: inode to process
@@ -275,6 +298,11 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 		return;
 	}
 
+	/*
+	 * Before the check of NFS_DELEGATION_HELD below: a hold set after
+	 * it sees the link count invalid (see nfs4_inode_hold_delegation())
+	 */
+	nfs_inode_invalidate_nlink(inode);
 	spin_lock(&delegation->lock);
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	delegation->type = type;
@@ -297,6 +325,7 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 		clear_bit(NFS_DELEGATION_DELEGTIME, &delegation->flags);
 	}
 	clear_bit(NFS_DELEGATION_NEED_RECLAIM, &delegation->flags);
+	nfs_delegation_break_hold(delegation);
 	if (test_and_clear_bit(NFS_DELEGATION_REVOKED, &delegation->flags))
 		atomic_long_inc(&NFS_SERVER(inode)->nr_active_delegations);
 	spin_unlock(&delegation->lock);
@@ -433,6 +462,7 @@ nfs_update_inplace_delegation(struct nfs_server *server,
 		if (test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
 			delegation->change_attr = update->change_attr;
 			nfs_update_delegation_cred(delegation, update->cred);
+			nfs_delegation_break_hold(delegation);
 			/* smp_mb__before_atomic() is implicit due to xchg() */
 			clear_bit(NFS_DELEGATION_REVOKED, &delegation->flags);
 			atomic_long_inc(&server->nr_active_delegations);
@@ -493,6 +523,9 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 	/* Is this an update of the existing delegation? */
 	if (nfs4_stateid_match_other(&old_delegation->stateid,
 				&delegation->stateid)) {
+		/* See nfs_delegation_break_hold() */
+		if (test_bit(NFS_DELEGATION_REVOKED, &old_delegation->flags))
+			nfs_inode_invalidate_nlink(inode);
 		spin_lock(&old_delegation->lock);
 		nfs_update_inplace_delegation(server, old_delegation,
 				delegation);
@@ -847,6 +880,19 @@ void nfs4_inode_return_delegation(struct inode *inode)
 	nfs_put_delegation(delegation);
 }
 
+/* Does the server say that @inode has exactly one link? */
+static bool nfs_inode_single_link(struct inode *inode)
+{
+	bool ret;
+
+	spin_lock(&inode->i_lock);
+	ret = inode->i_nlink == 1 &&
+	      (NFS_SERVER(inode)->fattr_valid & NFS_ATTR_FATTR_NLINK) &&
+	      !(NFS_I(inode)->cache_validity & NFS_INO_INVALID_NLINK);
+	spin_unlock(&inode->i_lock);
+	return ret;
+}
+
 /**
  * nfs4_inode_hold_delegation - keep a write delegation over a REMOVE or RENAME
  * @inode: inode of a file whose last link is about to be removed
@@ -865,7 +911,9 @@ void nfs4_inode_return_delegation(struct inode *inode)
  * This needs a server that reclaims opens by filehandle, since the return
  * comes after the file's name is gone.
  *
- * Return: true if the delegation is now held.
+ * Return: true if the delegation is now held, and the link count that the
+ * server last reported for @inode is 1. If it isn't, the hold ends at once
+ * and the delegation is returned.
  */
 bool nfs4_inode_hold_delegation(struct inode *inode)
 {
@@ -878,12 +926,30 @@ bool nfs4_inode_hold_delegation(struct inode *inode)
 	delegation = nfs4_get_valid_delegation(inode);
 	if (!delegation)
 		return false;
-	if ((delegation->type & FMODE_WRITE) &&
-	    nfs_delegation_take_return(delegation)) {
-		set_bit(NFS_DELEGATION_HELD, &delegation->flags);
-		ret = true;
+	if (delegation->type & FMODE_WRITE) {
+		spin_lock(&delegation->lock);
+		if (delegation->inode &&
+		    !test_and_set_bit(NFS_DELEGATION_RETURNING,
+				      &delegation->flags)) {
+			clear_bit(NFS_DELEGATION_HOLD_BROKEN,
+				  &delegation->flags);
+			set_bit(NFS_DELEGATION_HELD, &delegation->flags);
+			ret = true;
+		}
+		spin_unlock(&delegation->lock);
 	}
 	nfs_put_delegation(delegation);
+	/*
+	 * The caller checked the link count before the hold, perhaps under
+	 * a delegation that this one has replaced since. Check it again now
+	 * that no other client can change it. A reclaim that invalidated it
+	 * before we set NFS_DELEGATION_HELD is seen here, and one after it
+	 * sets NFS_DELEGATION_HOLD_BROKEN.
+	 */
+	if (ret && !nfs_inode_single_link(inode)) {
+		nfs4_inode_return_held_delegation(inode, false);
+		ret = false;
+	}
 	return ret;
 }
 
@@ -965,6 +1031,7 @@ void nfs4_inode_return_held_delegation(struct inode *inode, bool discard)
 	if (nfs_end_delegation_return(inode, delegation, true))
 		goto out_return_later;
 	if (test_bit(NFS_DELEGATION_RETURN_OK, &delegation->flags) &&
+	    !test_bit(NFS_DELEGATION_HOLD_BROKEN, &delegation->flags) &&
 	    !nfs_inode_is_open(inode))
 		nfs_discard_folios(inode);
 	nfs_put_delegation(delegation);
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index 79d094894dc4..26b8d83725ca 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -40,6 +40,7 @@ enum {
 	NFS_DELEGATION_DELEGTIME,
 	NFS_DELEGATION_HELD,
 	NFS_DELEGATION_RETURN_OK,
+	NFS_DELEGATION_HOLD_BROKEN,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..51845b058082 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2578,6 +2578,90 @@ static int nfs_safe_remove(struct dentry *dentry)
 	return error;
 }
 
+/**
+ * nfs_can_discard_unlinked - check whether a busy file's data can be dropped
+ * @dentry: dentry of the file that is about to lose its last link
+ * @base: references that the caller itself holds on @dentry
+ *
+ * close() under a write delegation may return before writeback is done, so
+ * after the last close() the file's WRITE and COMMIT requests may still be
+ * queued or in flight. Each request pins an open context, which holds a
+ * reference to the dentry, so the dentry looks busy to unlink(), which would
+ * then silly-rename it.
+ *
+ * If removing this name drops the file's last link and no file is open on
+ * it, nothing can read that data again, so it can be discarded instead, as
+ * a local filesystem does. A write delegation makes the cached i_nlink
+ * reliable, since another client can't add or remove a link without
+ * recalling it, and the caller keeps the delegation until the REMOVE is done
+ * (see nfs_hold_for_discard()).
+ *
+ * Return: true if every reference to @dentry beyond @base comes from an open
+ * context that no file holds. A reference from anyone else, such as an open()
+ * that has looked up the dentry but not attached its context yet, makes the
+ * counts differ, and the caller falls back to a silly-rename.
+ *
+ * The caller must hold @dentry->d_lock.
+ */
+static bool nfs_can_discard_unlinked(struct dentry *dentry, unsigned int base)
+{
+	struct inode *inode = d_inode(dentry);
+	struct nfs_inode *nfsi = NFS_I(inode);
+	struct nfs_open_context *ctx;
+	unsigned int nctx = 0;
+	bool ret = false;
+
+	lockdep_assert_held(&dentry->d_lock);
+
+	/* Without the server's link count, i_nlink is a made-up 1 */
+	if (!S_ISREG(inode->i_mode) || inode->i_nlink != 1 ||
+	    !(NFS_SERVER(inode)->fattr_valid & NFS_ATTR_FATTR_NLINK) ||
+	    (READ_ONCE(nfsi->cache_validity) & NFS_INO_INVALID_NLINK))
+		return false;
+	if (!NFS_PROTO(inode)->have_delegation(inode, FMODE_WRITE, 0))
+		return false;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(ctx, &nfsi->open_files, list) {
+		if (ctx->dentry != dentry ||
+		    test_bit(NFS_CONTEXT_FILE_OPEN, &ctx->flags))
+			goto out;
+		nctx++;
+	}
+	ret = d_count(dentry) == base + nctx;
+out:
+	rcu_read_unlock();
+	return ret;
+}
+
+/*
+ * Hold the write delegation of a file that nfs_can_discard_unlinked()
+ * approved until its REMOVE is done. Returning it first would let
+ * another client link the file before the last name goes, and the file
+ * would live on without the discarded data. Holding it also keeps the
+ * REMOVE from returning it with a flush.
+ *
+ * Return false if the delegation can't be held, and the caller must
+ * silly-rename instead.
+ */
+static bool nfs_hold_for_discard(struct inode *inode)
+{
+	return NFS_PROTO(inode)->hold_delegation &&
+	       NFS_PROTO(inode)->hold_delegation(inode);
+}
+
+/*
+ * Return a delegation that nfs_hold_for_discard() held. If the last link is
+ * gone and the server confirms that it hadn't revoked the delegation, then
+ * drop the file's cached writes, without waiting for WRITE or COMMIT
+ * requests already in flight: they finish on their own, and the open
+ * contexts they pin go with them.
+ */
+static void nfs_return_held(struct inode *inode, bool removed)
+{
+	NFS_PROTO(inode)->return_held_delegation(inode, removed);
+}
+
 /*  We do silly rename. In case sillyrename() returns -EBUSY, the inode
  *  belongs to an active ".nfs..." file and we return -EBUSY.
  *
@@ -2585,6 +2669,8 @@ static int nfs_safe_remove(struct dentry *dentry)
  */
 int nfs_unlink(struct inode *dir, struct dentry *dentry)
 {
+	struct inode *inode = d_inode(dentry);
+	bool discard = false;
 	int error;
 
 	dfprintk(VFS, "NFS: unlink(%s/%llu, %pd)\n", dir->i_sb->s_id,
@@ -2594,11 +2680,14 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
 	spin_lock(&dentry->d_lock);
 	if (d_count(dentry) > 1 && !test_bit(NFS_INO_PRESERVE_UNLINKED,
 					     &NFS_I(d_inode(dentry))->flags)) {
-		spin_unlock(&dentry->d_lock);
-		/* Start asynchronous writeout of the inode */
-		write_inode_now(d_inode(dentry), 0);
-		error = nfs_sillyrename(dir, dentry);
-		goto out;
+		discard = nfs_can_discard_unlinked(dentry, 1);
+		if (!discard) {
+			spin_unlock(&dentry->d_lock);
+			/* Start asynchronous writeout of the inode */
+			write_inode_now(d_inode(dentry), 0);
+			error = nfs_sillyrename(dir, dentry);
+			goto out;
+		}
 	}
 	/* We must prevent any concurrent open until the unlink
 	 * completes.  ->d_revalidate will wait for ->d_fsdata
@@ -2614,7 +2703,19 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
 	block_revalidate(dentry);
 
 	spin_unlock(&dentry->d_lock);
+	if (discard && !nfs_hold_for_discard(inode)) {
+		unblock_revalidate(dentry);
+		write_inode_now(inode, 0);
+		error = nfs_sillyrename(dir, dentry);
+		goto out;
+	}
+	/*
+	 * Once the open contexts let go of @dentry, an ENOENT reply makes
+	 * nfs_safe_remove() detach @inode from it, so use @inode after.
+	 */
 	error = nfs_safe_remove(dentry);
+	if (discard)
+		nfs_return_held(inode, error == 0);
 	nfs_dentry_remove_handle_error(dir, dentry, error);
 	unblock_revalidate(dentry);
 out:

-- 
2.56.1

