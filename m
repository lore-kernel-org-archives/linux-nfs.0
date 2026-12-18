Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598018;
	b=zPJz0YLL0x5o4ZQmZ7+oIoTBDyAaTKbTRO9Vp84EKj47wRTQ78G82K+4QvgsmD7GbNqo
	 AN0/6/VIIgN2N0TjOO8YNx1wBZWQ367/o+7R8PGlB4B8QW2DXwncdGa4i5gE9lcUzt/Ur
	 O6gbWuEe8vuuYBhR5vAu3kLbrahtqxhbR6+XsnxIfOrA0GDxT2f1sp5UHDiPk5geJ5//A
	 zXittMO7vheGrs7dQX2C24VyNF+cdd35LTbbxtgkLstjwpFZHxXYOTBDxc+XvxqXRqxnJ
	 veTUFms6p9i3IoGRDvIZTpd/Wj4zsJSpn/DvqMlYpWm9zhHQTLTnizu52uirtSeaiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598018;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FIWLnE/PB50lrrNkTHPz7VqRKUxMIIZiLU0fzJlUs00=;
	b=WZtq4AjYlbjjjtpPgpeSqBJ5CHHv7wkEKEqy8U/WHKhx4/cImW2DzCD7xZI1Q8PRXT2s
	 YLuFdo6F4zj05uaVkbJ30l2hPVuB1sAr9aghO8pbi3mwZoxf66Z8p7tg9Yn5nsQ4+jDFU
	 mOHMe3OnFxAafh+gcB20y8LOUD/MqpoAjiIOT75wotqywBGKHd8Fqc9Z4bEd8QZVLgtse
	 kENh0JJ4rPQmTBbYa2XxQj6mJ8EA4ZFyL7vonQkuGCIlHFnNcYBc8N/sbaPoylTypIJrF
	 XsUQ2WeKwajiZ6W8xA6XodEiHrI4abABkxtzMGTWvZUDjwP+GoxYvy6chI4SCmXfLzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+roLr6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29E0606A69A;
	Fri, 18 Dec 2026 12:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+roLr6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAD11F000DA;
	Fri, 18 Dec 2026 12:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598017;
	bh=FIWLnE/PB50lrrNkTHPz7VqRKUxMIIZiLU0fzJlUs00=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T+roLr6+Fl0FkvtZCE/FtLyIFK5FLQ0V6MjVaTFepzns2+xRsn6TAYnQ0GFPkLrGT
	 rScIZFYezWkVh5Jjt/hakAAWDEqevEgXMtBTM5Q0thUua7Sw4GJlvpr9X/aSIu0rsO
	 JdRdnB3DAQw0D6cxAZhIwtxSSPbIehu3IFWinMEyU9omvtoAF9rA4LQKU5hOI8ntZn
	 tuebufYZOqZSFeTzbiZVBis4E7aLr8V882lpsUpJOHnE+lMFgDH1IC/PXo9hXv+DrV
	 4IKJaq3+8y74JRCNQUPCfEp9lkpHR4YuFQcoOHiQD8+ZHOaVVmQMZzcauIj0ArP1AS
	 wZt/Z5TfwEdXw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:28 -0500
Subject: [PATCH v3 19/26] NFS: discard the data of a file that rename()
 replaces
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
Message-Id: <20261218-nfs-write-congestion-v3-19-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5166; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=kFmlvE0QkU3qC2BiZGWNURfhOHs9IqjANEpEXcKLIjI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsoV7xHTCGZwxGamXax9LQ8YCINga27IZWey
 DFnpFu5BCOJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKAAKCRAADmhBGVaC
 Fds9EACu3xGoGhVfBLzoJCYexsF7dgfLjrIxr/UQPOQI21f/oflTkIWfTsCTPMy2a1aSF+jSxoR
 clqLuB5H9MGculBP+W/g/kwNELpU7dFjb+Vf65AqdunSvH4kAmrNRCTA0ku4/a8cdyUEJ+n5nvb
 kM9Ha0VUft1BJaS5gkEnCjRcIOrlpTmFl0NTfXkcc0Udi2AmxXvXRmUnsD8zeCgCnRNs/+66cHA
 uxvmBQrWto/UFNT0RbwzgAZ29Z0h7+CUNgR1YYQvOgh0mmyWBArVqNylRpJwww39K0uqJ0/HHlj
 GMcWjZ+TIySDYNDROMGC/HEi+1xC0JqWj+y1QQkUBLCqUl3PV+3POX7EimixmyJc/RPHOGctoRI
 8rzoUCSLLtny0LNbHWeG2UNNTh3GJetbBwwETZ+fJhOLdkEQlElV6iDVAZkUy8fl6sT0hPgRBl9
 9KIcrvPpDdew4MwxkqtA4QwxlthRJQGsZkA92fYvKROrlbzwN5yDJ8bX4ZwDMFn6lJvsDIJ2OpS
 SC3eLf+Q1nF3DV1hO5HXRvD9I/Wz03oVRRJNQG4K3mrxVueaaJLJ941tsVeccxW1+YPOdmypxbj
 1+zcYv5Nvl2wPlRZqqnwlNK3i0nA3sgg3F9aXzuPidXm1PMECmFIuRp7TcG4MEZEMMmW24uMZC3
 du/J6rBSdC8FrFA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

rename() over an existing file has the same problem as unlink(): if the
target's WRITE or COMMIT requests are still queued or in flight after
the last close(), their open contexts hold references to the target's
dentry, and nfs_rename() silly-renames the target before the RENAME.

Handle it the same way. If the target is busy only because of open
contexts that no file holds, and the RENAME drops the target's last
link, hold the target's write delegation over the RENAME instead of
silly-renaming the target. Once the RENAME is done, end the hold, and
discard the target's cached writes if the RENAME succeeded. If the
delegation can't be held, the target is silly-renamed as before.

The comments on the helpers now cover RENAME as well.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/dir.c | 47 ++++++++++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 51845b058082..b4e3661b9081 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2586,15 +2586,15 @@ static int nfs_safe_remove(struct dentry *dentry)
  * close() under a write delegation may return before writeback is done, so
  * after the last close() the file's WRITE and COMMIT requests may still be
  * queued or in flight. Each request pins an open context, which holds a
- * reference to the dentry, so the dentry looks busy to unlink(), which would
- * then silly-rename it.
+ * reference to the dentry, so the dentry looks busy to unlink() and rename(),
+ * which would then silly-rename it.
  *
  * If removing this name drops the file's last link and no file is open on
  * it, nothing can read that data again, so it can be discarded instead, as
  * a local filesystem does. A write delegation makes the cached i_nlink
  * reliable, since another client can't add or remove a link without
- * recalling it, and the caller keeps the delegation until the REMOVE is done
- * (see nfs_hold_for_discard()).
+ * recalling it, and the caller keeps the delegation until the REMOVE or
+ * RENAME is done (see nfs_hold_for_discard()).
  *
  * Return: true if every reference to @dentry beyond @base comes from an open
  * context that no file holds. A reference from anyone else, such as an open()
@@ -2636,10 +2636,10 @@ static bool nfs_can_discard_unlinked(struct dentry *dentry, unsigned int base)
 
 /*
  * Hold the write delegation of a file that nfs_can_discard_unlinked()
- * approved until its REMOVE is done. Returning it first would let
+ * approved until its REMOVE or RENAME is done. Returning it first would let
  * another client link the file before the last name goes, and the file
  * would live on without the discarded data. Holding it also keeps the
- * REMOVE from returning it with a flush.
+ * REMOVE or RENAME from returning it with a flush.
  *
  * Return false if the delegation can't be held, and the caller must
  * silly-rename instead.
@@ -2878,7 +2878,10 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	unsigned long new_gencount = 0;
 	struct dentry *dentry = NULL;
 	struct rpc_task *task;
+	struct inode *held_inode = NULL;
 	bool must_unblock = false;
+	bool discard = false;
+	bool busy;
 	int error = -EBUSY;
 
 	if (flags)
@@ -2907,10 +2910,26 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			goto out;
 
 		spin_lock(&new_dentry->d_lock);
-		if (d_count(new_dentry) > 2) {
-			int err;
-
+		busy = d_count(new_dentry) > 2;
+		if (busy)
+			discard = nfs_can_discard_unlinked(new_dentry, 2);
+		if (!busy || discard) {
+			block_revalidate(new_dentry);
+			spin_unlock(&new_dentry->d_lock);
+			if (discard && !nfs_hold_for_discard(new_inode)) {
+				unblock_revalidate(new_dentry);
+				discard = false;
+			} else {
+				must_unblock = true;
+				new_gencount = NFS_I(new_inode)->attr_gencount;
+				held_inode = discard ? new_inode : NULL;
+			}
+		} else {
 			spin_unlock(&new_dentry->d_lock);
+		}
+
+		if (busy && !discard) {
+			int err;
 
 			/* copy the target dentry's name */
 			dentry = d_alloc(new_dentry->d_parent,
@@ -2925,13 +2944,7 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 			new_dentry = dentry;
 			new_inode = NULL;
-		} else {
-			block_revalidate(new_dentry);
-			must_unblock = true;
-			new_gencount = NFS_I(new_inode)->attr_gencount;
-			spin_unlock(&new_dentry->d_lock);
 		}
-
 	}
 
 	if (S_ISREG(old_inode->i_mode) &&
@@ -2942,6 +2955,8 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (IS_ERR(task)) {
 		if (must_unblock)
 			unblock_revalidate(new_dentry);
+		if (held_inode)
+			nfs_return_held(held_inode, false);
 		error = PTR_ERR(task);
 		goto out;
 	}
@@ -2954,6 +2969,8 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	} else
 		error = task->tk_status;
 	rpc_put_task(task);
+	if (held_inode)
+		nfs_return_held(held_inode, error == 0);
 	/* Ensure the inode attributes are revalidated */
 	if (error == 0) {
 		spin_lock(&old_inode->i_lock);

-- 
2.56.1

