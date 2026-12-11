Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998033;
	b=fBTAy9TmrHu2mUwaHC/dTZtTDuzw26Vozsx/t/ul6CaPxQewlPNpZeAKz0QXmfnb2/7n
	 GBS+FKUyhDO72J+P3yKCKP9BT1BTUe6xszxR8OHCF2LI7FVM4VeDZui3tHbdw2BsVuWd9
	 07pFKFFEs6kfpGDoZ6AgooQHcmgV4svVS9CrZKJVdiQ5jKZbnTKGv4lSbnVnG8yhRfvSd
	 abTyqrRvqNU46rEUE6oREEMvJGCpE9bUTxLyfuwxS9VtxeS0iyDgudSDJ8tiGCfDCK+sW
	 /9JGq0/p8iGhPF9et7LNJ/j+5Hg/f3kHO2dMPNnksnk4ORMKyjRXHa1kAm2Au9Vk/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ProX/G1OxJZLROtuMeHAQywE6wFWgr4n9XKPOyblyhg=;
	b=WL7j9mQCZTof+eo6DkYR6ohfc95QGiPozsWDYfHSur5rYB+DXG7WpFlVfTlAlfr4zD72
	 kbWNJWEsSN4lI7jAcwrx0ch5fZmESfFjRgCBaf4lXcFJachCd9gjaCpyRK7lcLDAvSHC/
	 roYXQ9QSCYA0MSIdaQG4CxwGNVwe/Ds+JWROc7vy7K9A+/xSl4CE/lXx6CJOR58vaTNhF
	 HCdgiTFwoAo/yi8zrIef/toP07tkmczLP0FYuPtm6jbK28gJKaO3cGCfX1yAxr9XX5GQp
	 KnyZCXl/uWS0P+cUHaXMmfs4j1GJikz8qw0sAoJE9BI6cYf5jABBMqijBxSROtyVS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VM6whAZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA480606A33C;
	Fri, 11 Dec 2026 14:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VM6whAZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64B71F00A13;
	Fri, 11 Dec 2026 14:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998032;
	bh=ProX/G1OxJZLROtuMeHAQywE6wFWgr4n9XKPOyblyhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VM6whAZcqcgE8Z9vtiQ8hZoKaQM9C1ktdBLAPmT4Yd30S2WTWhpE+QFb6J17HhCoX
	 xsvcO+k9L4fO8RIB287dYS9cfswDLaewYEFHIEGlY3tjSLKGErCmP4NppyWLMVgMqB
	 j2mTBEox92/Cqa2g0+hBjaELElNXH34VkDXP1TulNZKJMhCJCd12fkOzgIzDTcqPRr
	 I1tHepCosIV9Kbk8bdKzrv6TZrRrbW0o/Br9Gm4qxA1fIYojlHExaI8lcr0LCaEXa5
	 020XChd+gbPSkm2xbOFmBgDOzYx0ebHTbycGk/gjOTMtotYXEhd6iFshMZ0OMzJtHX
	 aULv97AsXOFag==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:21 -0500
Subject: [PATCH v2 15/23] NFS: discard the data of an unlinked file instead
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
Message-Id: <20261211-nfs-write-congestion-v2-15-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7781; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=p+5cGxlaIMMENscKejpirAJF/AC6bGKBd8/A2m263Eo=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN9HXA/9E6TwvQLw/DUVjWJfHanvaUvVUHHh
 o/SHN2mZOSJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfQAKCRAADmhBGVaC
 FcL6D/wMfyhSxYbNIgfi4tPXR1CkUrxe0IKXRQPX3qv5T4/00AeDexwVSe3V2l/OODL+KVCPqh8
 8LFmOTG3mfR/ewK1KPtjP4jDiCa+FHWB9w121oHv6AgAfnvSW0/H4XfzABUYJZSQQZv1WFdxUPs
 67OS+jHtU4y7t2Mf2VcBLV5UCMkgTLTOqbJ9kj/mWmOAdXDTaUvk1vkF+SF4I31+Q9UD84TrdAl
 XFgQ0P8IO18Cmkj4Eks8P6IeZaLC2iV/lf0pyRZLvvOQ4ie3xr2xnM1XSOm+uQKLhOLhsPS0Bp1
 DlBF3BFnBvuehFTSJu1LFRneq4UTn2NHs5ucv6tPhuwcfml5FKSnJJUMvXsSJdfoymgkpL4Zw1q
 TdPGPhXwGEe0lpj5RRtINj3bETJl9Fm/s6JBvCUW9r2i9qeQfG0Ks/hJRsaJx4nhxOZtGS0PQ5E
 fznZv99RHFci1QjNs2ioUSrnpydRWcu2rq6wmhztY/JxkuJ/zrq9JkUUPOxt1ofHE/B9LhxtHBg
 HWyuw0Rj/6ttUcOjHu/aib8A5x/3Rb4NolZTrHOKF33PgsFxCqKpl9wNubvs/6NWo1PokylDjdK
 tNJqKhaozcWwbCLiQsOAeBLYkEBm/sZmILxyz3+ffdaY4PulkDwZL8WkBkxCYsUUTarUM5OzDFI
 sAsoEiT9SdhTL3w==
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
  that the client holds a write delegation, and that only unopened
  contexts hold the dentry (nfs_can_discard_unlinked());
- holds the delegation with the new hold_delegation rpc op, and
  silly-renames as before if that fails;
- sends the REMOVE, which doesn't return the held delegation and so
  doesn't write back;
- ends the hold with return_held_delegation, which returns the
  delegation, and then discards the cached writes if the REMOVE
  succeeded and the server took the DELEGRETURN with NFS4_OK.

Neither the discard nor the return waits for the I/O already in flight.
It finishes on its own and releases the open contexts it pins. knfsd
keeps an unlinked file reachable while an open stateid holds it; a
server that doesn't can fail those requests, which affects only data
nobody can read.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/dir.c | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 104 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948..a13ca04b02d9 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2578,6 +2578,88 @@ static int nfs_safe_remove(struct dentry *dentry)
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
+	if (!S_ISREG(inode->i_mode) || inode->i_nlink != 1 ||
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
@@ -2585,6 +2667,8 @@ static int nfs_safe_remove(struct dentry *dentry)
  */
 int nfs_unlink(struct inode *dir, struct dentry *dentry)
 {
+	struct inode *inode = d_inode(dentry);
+	bool discard = false;
 	int error;
 
 	dfprintk(VFS, "NFS: unlink(%s/%llu, %pd)\n", dir->i_sb->s_id,
@@ -2594,11 +2678,14 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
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
@@ -2614,7 +2701,19 @@ int nfs_unlink(struct inode *dir, struct dentry *dentry)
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

