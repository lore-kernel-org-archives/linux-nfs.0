Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998033;
	b=1RhJ84tBPnxkV2J9NFVYg2+WEkxI9RfHmgPE39TwIqlWJawF+ViyZTqtnUccMTHeGvvj
	 IUKtCjWQdRmrNwQEMBM784n1BrWJEjjpHsF7h3RFmhe69CsVZ4v8NYI4F70kqb24ofKUu
	 ebub1mzG1cFnG9W2ZNkmkCdQIbvMAbOIjGfsraTsHgZBL6Vqwhonc/E8s7bZoMTvQ9VYq
	 DqssTy7Vk+pvMJ+Tq033zq8dDEUXeME3G7Gs4Zi8LMpvIcG2IiIMYBGKWJduDk3ECkpQE
	 xTSONjQzvy6MtUrnmbKpRdO7Rs1q5fkyv0xiiBlY6qX9imGkT3KZE0lYIesaa7Fnx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gZ2EgqjhSyJC8Fefay+h5bcVvoDoKAU06F0tsPHrkW8=;
	b=GQnfAhUzzYCweUeAhkqLd8drFzpjLZyNp1rASLy0VDTOKCERgpGw4lirbo6eCZM8ma7q
	 EvYX4cwZXBOMigMiBWSo5GykW69ghsjnMJbfaEeksjnimDG3IxZ+oaAUOPupg6CQmI6Gl
	 JqI4trdm1w+CfYqNyDzVZF85POXYjIG0OecvBkTeWXG6aJcfrQZR3PfDcK66n3MspjP83
	 bylcOvtCyGOsDNI9HZbNzIvbU8JZFwlm2wfI7DhqizbKI7TiUrqKrm4q7J1k/ulrESnxE
	 zQ/D7sbcZxj0DfQgu0Oa3y1CWPJLiJB6DEjm+o598B2YGkyV+JCuSFEKNZjvC5rvOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnwCMd9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C546D606A330;
	Fri, 11 Dec 2026 14:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnwCMd9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D801F00A04;
	Fri, 11 Dec 2026 14:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998033;
	bh=gZ2EgqjhSyJC8Fefay+h5bcVvoDoKAU06F0tsPHrkW8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EnwCMd9duSYlsx1pYVIDfVO4eusaeDP3GmZN2A5o2DGbRsANM25i+k0Odz+8PC1kI
	 fM9pcKD8PXRO0ivg+84A7WF8eZ+nzvziCwJ89pID5+kNRNYuoxG1t6ql9M5p6nOCD9
	 Ep10fOOzF4eoFgnk4iTM3gQJGQpoiNYF6P/Li08A1fw7Vma4Ptpk0+u+J7i5mGmtmX
	 soOPF4PHpmT+tf7jqaUKc8iabN231CVYJzKpAeyrJXvHCsGGUUzaoc73eT4KYqTyKT
	 JG3RJigTh/9RvRcAv1mcNMILs5j0F1ideaXY489rBZ32qFcdv2CJpTkUDnJN5KjcsA
	 fyDY5/WRfVOJw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:22 -0500
Subject: [PATCH v2 16/23] NFS: discard the data of a file that rename()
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
Message-Id: <20261211-nfs-write-congestion-v2-16-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5166; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=9KKlNof+m4jVKecfPVtSyKdAel4UyBLrfXYK+D3TGZE=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN97uOpnUBHqg9Hn9mxUdWfIVvxo4YW3XnaR
 J4dfrd1AbaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfQAKCRAADmhBGVaC
 FWkdEACYBVsUb3mjc6+1eFt7a2evMXAZtggWjOmz6MmtTUuXRQgk/Tq9P4ptcfRm6p4qLJay3uk
 0CF8lneue/wf7oAL3OumDKjLodgMRUc5MYa2s8VzZjeB/n2DL1aNQuIvLc2KCg/tOwFjs2ra67u
 e2iuscBe3dAewIgxD8xpc9OPjymVZofv7kbdHDDBHtcrNYtk4doZ1pMRwwj8lpOK5HW6TZcX9Y8
 vaXf2bewb6wmZT2f8wXTOFD1wxHYrQawTcLjQZFl2ICcBQi3U2SXaxvKFUMu7Lxsuh3/BTndOmj
 qhiTAWJ+9pqN0lmKOjdEIkUQE80szitBOnPhgNZwcuxQGfFB1vSzYbcM/qgjzlHNR8os68Q6Ztx
 5GY4Nw1HyQ8jA09mUTViCZDZSi3w7MjQdD8Oi5uItBWAZTgGlij73eny4FBLwxbQKYU1pND4U2R
 xCn8GcsTtgPcBOgLEEZoNwT2FblsfCNb9f0SrHf/MfZTKfKEvq/HGUe+79a24jS0yCkbgDXXYsb
 kJqbg6EsVjTh+raaEQqYYujWAsPt49qh/y7exVg7Y8iJmTWPH3JsHr78o+lVAXXCQDZIvip3gDO
 DnHSJ1mdaEBZLfAK/1OZTeh7SvcAy1Q/NpVtZ7AJUnBCHYE9T1C7d181rBbgAawtYxXPh1Pooo9
 roADS0TFb2G4s/A==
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
index a13ca04b02d9..2a002c7f6252 100644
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
@@ -2634,10 +2634,10 @@ static bool nfs_can_discard_unlinked(struct dentry *dentry, unsigned int base)
 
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
@@ -2876,7 +2876,10 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	unsigned long new_gencount = 0;
 	struct dentry *dentry = NULL;
 	struct rpc_task *task;
+	struct inode *held_inode = NULL;
 	bool must_unblock = false;
+	bool discard = false;
+	bool busy;
 	int error = -EBUSY;
 
 	if (flags)
@@ -2905,10 +2908,26 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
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
@@ -2923,13 +2942,7 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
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
@@ -2940,6 +2953,8 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (IS_ERR(task)) {
 		if (must_unblock)
 			unblock_revalidate(new_dentry);
+		if (held_inode)
+			nfs_return_held(held_inode, false);
 		error = PTR_ERR(task);
 		goto out;
 	}
@@ -2952,6 +2967,8 @@ int nfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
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

