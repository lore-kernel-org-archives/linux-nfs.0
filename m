Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289005;
	b=uqIONdJOeO8noc0BH4xefGGikPbfV85IGt3squGANSGUaBKexUobKOXlZM9YmdexWxZk
	 41G0vDLeThBygv9TNVp59L8jZkKAgJN3tgWY7wx97OlRquiA4cNJvLoHK/OZ/EWsoYpN+
	 anl7j/Br2QI1vcs62xKu14KUdtBQmETWbTKA5JMCBDib4WId8pptFknxdFhPHFHq9hnjl
	 mmOG/+6xSc4iJZKPIz1FTj836TXoGSqchW3fgPyyzpq07kHqdAzH1q4eXW/BgjwDzPkaV
	 XXGgcIu/t7tx6ivEv1ufML3e9jU3dZK+Yv/16SSOjFlXxvBlPXZUMAZeM9S2LlV4dtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289005;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Dugl+iZOWMh3lysclTmw4qddy4+qTClapiuBY3aHMhM=;
	b=a8DDf/gvIW86rJFCsS+WRzd2moGeNQG4dFJDEIhxM6Zzm3WvACwH9MmbITpJMDuwid79
	 4duutf9u4zpnNWHGs/pVPNIX7+fQzU6dYPxSXc2HMk7ivQ71w+V6Kb7FzON5E0VCocwCm
	 HO/KZRsltdjS7Vv6qELvmVAWN5yoIcVdQq+Ce5Wkmc7oAkB+dHVeZ+SvhJYv1iSwG3vxL
	 wWmeek4GnGMxQpA1ViEKh0uCKWIXRZkKcxN8XoG3kadWWiyzpmbCEouOOG7b28rdcBNpI
	 5cDmw3jOfQil7cSxh5Pe4vK2QGwZOUg2rCeyOD1hIpbMR89en65BB434rr4FlxHr08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKtaDTDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08A3606A31D;
	Mon, 14 Dec 2026 22:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKtaDTDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DE41F0156A;
	Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289005;
	bh=Dugl+iZOWMh3lysclTmw4qddy4+qTClapiuBY3aHMhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GKtaDTDXlpE2GdLrcoMToROq3UYUqSEdmhEL2S9GWtyS22OOxFTnP3TjdNMJ3mCn2
	 FCnPF9cM+z8I3f25miZ/isKk0JdyJMfQEXRrd8aYiAwMrNfZzrpgRNaOpqBzsFkJIU
	 VHNgM32VeFLqD7uBaJ1tvpPL0YymQdM4faWhT5XV0ic5FsTcPDWFL6SH0XqEVqVlF+
	 btv2fDyxqQnkYtagWdScDWtScA/skq10NGXeiXgn4KGwmxwT3kwLkiyUHUMPkpN74D
	 HPA5UJD44iuzrAjsRPAZX3m1QpGDmw5k4J7Rr3yD8eB5eoQCtQAbT+Cfc0zcIQJOKz
	 cphn1kKNP/0bw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:08 +0100
Subject: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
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
Message-Id: <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4445; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JaHk+Xp/kABIfoDrRYFCZCEX3h6Wx47Q0zPGrCC1f6Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQWs7ML/DqjuvRJV6hBzZy03waa/47g/6hlS
 8J90HNB1wGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0FgAKCRCOsFbVPuyx
 LcbGD/9HrykAmE9kwnc7yUltx8loQoPmL42tcfR3lFxNAdUmRy7eDS5RdSk1WQ0jZ5tSiOya5FL
 0C7hUyp6QJbfLerIzjHi+GGAnytltw/niVczwt3j9x8F6p7ECNwl58gSF3fLqI1gayJYIo6txgg
 n9+2gsY3bfcQvqBcnTOe86KGg+4WfCFPI8ReGGYcvz3zenvVcCOAWTjZgISHY5+LQjO9qazbUDu
 is1IWTURakUlJjZTbpSGxoLO/iCT1gbzoNfVDm7qeUR0Jv9jKSJGAtccrRJ2RAHuJ3vbMT+Uagn
 KTYgx2EH1PTZNd23gpLeKYktPfHioMH1wtmW4VCRpZeb6b2rxP1NiKUZqwJ9PwI6Uf64b/WFzBh
 2BZbT+ghJKpmDM4Ls2r4L4D9BMsyw+s7LF9XVKBYRLOeM765x37qzSJH7GXC1rB7nUKFZLkLcBJ
 rL4SzsxG/gjqGRYt6AD8xm3SABMiW40P22SuE51P2MYchqpd3nwbLT8sGRuzNHHE1tNKDTf1vqr
 vFe1f7FzJc1oBkn/ZGSCfWNv7RdJw51X3wPexuL730KcLvdo/XT7xFDLROkY+pi9m4cxK/q35mo
 fmMSCK1sy5ptm4SgJYeuWP66TbIMmt0oa5pIt8R+wTlxYvmLADKXKMlAEvwVSajP4r1tbDGZVdq
 5HYFKw5vItimbHw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

blkdev_open() raises FMODE_HAS_METADATA if the disk has an integrity
profile and io_uring checks it before it passes IOCB_HAS_METADATA and a
uio_meta down to ->read_iter() and ->write_iter(). What io_uring really
needs to know is whether those methods understand IOCB_HAS_METADATA at
all. That's a property of def_blk_fops and doesn't need to use up an
FMODE_* bit. Move it to ->fop_flags and free up FMODE_* bit 13.
def_blk_fops only raises FOP_HAS_METADATA with CONFIG_BLK_DEV_INTEGRITY
so nothing changes without it.

Whether the disk has an integrity profile is now checked for each I/O.
blkdev_read_iter() and blkdev_write_iter() fail metadata I/O for a disk
without one with -EINVAL before doing anything else.
bio_integrity_map_iter() would fail it too but only after we've updated
the timestamps and invalidated the page cache.

Note that a disk that gets an integrity profile after it was opened now
accepts metadata I/O without having to be reopened. And without O_DIRECT
io_uring now fails metadata I/O for a disk without an integrity profile
with -EOPNOTSUPP instead of -EINVAL as it doesn't know about the disk
anymore. That's meaningless as the I/O fails either way.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 block/fops.c       | 12 +++++++++---
 include/linux/fs.h |  5 +++--
 io_uring/rw.c      |  2 +-
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index 084379778413..1fb25c873aae 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -676,8 +676,6 @@ static int blkdev_open(struct inode *inode, struct file *filp)
 
 	if (bdev_can_atomic_write(bdev))
 		filp->f_mode |= FMODE_CAN_ATOMIC_WRITE;
-	if (blk_get_integrity(bdev->bd_disk))
-		filp->f_mode |= FMODE_HAS_METADATA;
 
 	ret = bdev_open(bdev, mode, filp->private_data, NULL, filp);
 	if (ret)
@@ -756,6 +754,9 @@ static ssize_t blkdev_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	bool need_sync = false;
 	ssize_t ret;
 
+	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
+		return -EINVAL;
+
 	if (bdev_read_only(bdev))
 		return -EPERM;
 
@@ -842,6 +843,9 @@ static ssize_t blkdev_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	ssize_t ret = 0;
 	size_t count;
 
+	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
+		return -EINVAL;
+
 	if (unlikely(pos + iov_iter_count(to) > size)) {
 		if (pos >= size)
 			return 0;
@@ -1034,7 +1038,9 @@ const struct file_operations def_blk_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= blkdev_fallocate,
 	.uring_cmd	= blkdev_uring_cmd,
-	.fop_flags	= FOP_BUFFER_RASYNC | FOP_DONTCACHE,
+	.fop_flags	= FOP_BUFFER_RASYNC | FOP_DONTCACHE |
+			  (IS_ENABLED(CONFIG_BLK_DEV_INTEGRITY) ?
+			   FOP_HAS_METADATA : 0),
 	.init_dma_buf_io_ctx = blkdev_init_dma_buf_io_ctx,
 };
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 687c609b0086..07a260bf9293 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -141,8 +141,7 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* Expect random access pattern */
 #define FMODE_RANDOM		((__force fmode_t)(1 << 12))
 
-/* Supports IOCB_HAS_METADATA */
-#define FMODE_HAS_METADATA	((__force fmode_t)(1 << 13))
+/* FMODE_* bit 13 */
 
 /* File is opened with O_PATH; almost nothing can be done with it */
 #define FMODE_PATH		((__force fmode_t)(1 << 14))
@@ -1999,6 +1998,8 @@ struct file_operations {
 #define FOP_DIR_EOF		((__force fop_flags_t)(1 << 9))
 /* Directory: parked at LLONG_MAX for callers that take 63-bit positions */
 #define FOP_DIR_EOF64		((__force fop_flags_t)(1 << 10))
+/* Supports IOCB_HAS_METADATA, ->read_iter/->write_iter validate it */
+#define FOP_HAS_METADATA	((__force fop_flags_t)(1 << 11))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
diff --git a/io_uring/rw.c b/io_uring/rw.c
index fc6de4e25ceb..92e02524bd43 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -881,7 +881,7 @@ static int io_rw_init_file(struct io_kiocb *req, fmode_t mode, int rw_type)
 	if (req->flags & REQ_F_HAS_METADATA) {
 		struct io_async_rw *io = req->async_data;
 
-		if (!(file->f_mode & FMODE_HAS_METADATA))
+		if (!(file->f_op->fop_flags & FOP_HAS_METADATA))
 			return -EINVAL;
 
 		/*

-- 
2.53.0

