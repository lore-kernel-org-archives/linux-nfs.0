Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289011;
	b=plDDYM209oat+hc5GvEQKHZMlZjvD3S0aBJmGJQmkAWijUyh++MWgDkFsZCtUNrqZNxh
	 pu38PheJcTUEu+gTM5AeoED9cSIBlIJq3MDAZZJt13SiGtQTzeAGJsjcDVrJ7emqniD8Q
	 sMvSiDVf1DFIqK0tfU7B+VfiDQelLSiKR6kbtM2WqeXrZD0lnotlZWwO1kuNeDocOrYvk
	 WUmK7V8GYy95QRjbG/v9or238gW4oKoWtgiCIf2FBVCKlKYpIAzGdpgAJh0DQ+XCI9erl
	 DSfk6zoNOJvMsQvViCP9s6RQSZYc8niE/iByjcv0i/S2iB+uHOOA3aQszvzydwfyNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289011;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=t2agdcwSiaPpy8UkJcBPM8DljwcH1jbZLQ3qUsbexdg=;
	b=SP3Q5WyC7kAST0btiw+BWn9n36GJPrr5nIuTjrpfq0yKvqmarCLvwrVNNPfCztQ9rBvW
	 8oGbxeBpjGLLCM2ylkfTOS5RKpZ02zlYKtWo+v6ui7q8iu2Qcz97oQbUp1mi7M8DLg7eR
	 NGRPw9OblfH3nuo+3BhbdMFmALtEkA3VDCyrW1Day0S9CueASbemkXwk/Npvd+cMcmxHI
	 60mOsiIL+t9J91Z1G8Nx7cxkYJNeLcjDw2z8vZNYEqLoEV87hYqyFBPcMQ6g0Cq8STk23
	 45g8stWSNJyzcZtIfgCASf++ldURtUG6yAn1/+yfsUhShL7SWV0rzHcM+HZmhkAWViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCu6F9QM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA007606A31D;
	Mon, 14 Dec 2026 22:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCu6F9QM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D598B1F01566;
	Mon, 14 Dec 2026 22:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289011;
	bh=t2agdcwSiaPpy8UkJcBPM8DljwcH1jbZLQ3qUsbexdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eCu6F9QMylUs6WnZpk/leaVhcYwII2lvY9tAg6L8QLVu+ab1huT/Z844Hn1Y1vW6T
	 LwwR/HM9KuzZ5TnjDDeBhSdCu7I7VEOFhiiboyRyTZL9nc3gHmeo988J1TeRkh6Rdz
	 2qF1riLC+RdW7FW7+8oLKmatrd6mwIAbqktToBJTM0/Fzsmkm8qtNAlopX2De0lL/c
	 eYFh0ZVZcyQxAm9h2jblUI6FYGR/QXzpcL2GSm8kxnj1ZBo1wMr4TMAfmH11cUFNqg
	 dUnsEH8E8j4nsu8ZwxSvV23a5FBGf/2e5kTv6gPJTrZYGmbJJ8xc7uFOwYxYzZsTpA
	 lYqPuJ/sxJErw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:10 +0100
Subject: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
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
Message-Id: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7933; i=brauner@kernel.org;
 h=from:subject:message-id; bh=8+cbnZabCIpcZ4SqDAS+4nQ5YMe1fQP0itq17BM8PVE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQZvJdgEBLNIGLlMImtXMBGnXu/TulQYeTVa
 cC4md7Wtn2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0GQAKCRCOsFbVPuyx
 LewsEADO7z4dm+eSK2+doGSiSsoepe2bvPwGI023izX5NrGHHDHzwck3o2PrOPZzi6h6M3gMDJF
 l74goituH2YwDco25ZxLHCg1UNzlkTVPjbTdZFeCVtBYTL5pLyfqwj4J44fAO5vxK4irTwC4t++
 InV9jojwPr1gv3lW59qrCZoskC9SAY8fuVxATuzgdiEg7zw7cIv7GxxM9a0pa0AEWXR767Zi/7i
 m4K/ldd2vF6Fz5d4Z3R+b+CYW+/i21uh3GUL+XXO7io7W7CcTl10kTliVOoGOH53+9S9UGwoAbf
 P6lle5Kn/jxR+voWH+eKjMXzTHHMURrpGWinVFkTZ8t7+sm/qgDX2zbhuLtssPP3LDwASnxxOeK
 Ck9zfmu4Ypemo56FyLBgEpzOZLOH7wOQ8AzmeRK8WT+jTbnnnL0GLaK/Nct8l5kJ4OPwiQI3cVL
 v1WKim1R/Zz5ovZjrwTyp8HTfpBDDnEfMHdosTiL8ZpG1QDwXkTJOB8G19lePyRTxbQFwP6nxEo
 jdsxHO1tDRohfLEzJB8e+qVBVI9oqk73SKeMpH4SfkJFbtPH8DsTGU66QQd3Kj5QuLxIO/XHVLf
 id3CJSv5b+H2fYKzUiw2CBwPx76dIONnEzk7XHcuo7eVGuH8SD8l5o1y77Gr2gvHgttB/hwZmtE
 MbqiuwpsVPV8Jgw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FMODE_RANDOM and FMODE_NOREUSE are raised by fadvise(), f2fs and ksmbd
and only readahead, ceph and vma_has_recency() look at them. The VFS
doesn't care about them at all. They change after the file has been
opened, the writers already take f_lock for them, and the same fadvise()
calls already update f_ra.ra_pages.

So move them into struct file_ra_state. There's no hole in there so the
order of the most recent readahead becomes a u8 and the new flags member
takes the other byte. A folio order always fits into a u8. Both struct
file_ra_state and struct file keep their size. init_file() does a
memset() of f_ra so the flags start out unset like the FMODE_* bits did.
page_cache_sync_ra() keeps looking at the file and not at ractl->ra so
nothing changes for callers that pass their own readahead state.

This frees up FMODE_* bits 12 and 23.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/vfs.rst |  3 +++
 fs/ceph/addr.c                    |  2 +-
 fs/f2fs/file.c                    |  2 +-
 fs/smb/server/vfs.c               |  4 ++--
 include/linux/fs.h                | 16 ++++++++++------
 include/linux/mm_inline.h         |  2 +-
 mm/fadvise.c                      |  8 ++++----
 mm/readahead.c                    |  3 ++-
 8 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 5c5df3e74cd6..4c23d9d1006f 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -1238,6 +1238,9 @@ new one go through these questions in order:
 5. Is the flag per open file and set or tested by the VFS?  Only then
    does it belong in ``f_mode``.
 
+Hints about the access pattern that only the page cache looks at, like
+POSIX_FADV_RANDOM and POSIX_FADV_NOREUSE, are kept in ``f_ra``.
+
 That leaves flags that are per open file and passed between other
 subsystems without the VFS ever looking at them, e.g., set by a
 filesystem and tested by io_uring.  None of the above fits those.
diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 01f62683a0b2..a9bf7b814d0d 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -509,7 +509,7 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 		struct ceph_file_info *fi = file->private_data;
 
 		priv->file_ra_pages = file->f_ra.ra_pages;
-		priv->file_ra_disabled = file->f_mode & FMODE_RANDOM;
+		priv->file_ra_disabled = file->f_ra.flags & FILE_RA_RANDOM;
 
 		rw_ctx = ceph_find_rw_context(fi);
 		if (rw_ctx) {
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad4..896ac7c75426 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5768,7 +5768,7 @@ static int f2fs_file_fadvise(struct file *filp, loff_t offset, loff_t len,
 		filp->f_ra.ra_pages = bdi->ra_pages *
 			F2FS_I_SB(inode)->seq_file_ra_mul;
 		spin_lock(&filp->f_lock);
-		filp->f_mode &= ~FMODE_RANDOM;
+		filp->f_ra.flags &= ~FILE_RA_RANDOM;
 		spin_unlock(&filp->f_lock);
 		return 0;
 	} else if (advice == POSIX_FADV_WILLNEED && offset == 0) {
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 0c95d4668370..6a1957139b19 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1004,11 +1004,11 @@ void ksmbd_vfs_set_fadvise(struct file *filp, __le32 option)
 	} else if (option & FILE_SEQUENTIAL_ONLY_LE) {
 		filp->f_ra.ra_pages = inode_to_bdi(mapping->host)->ra_pages * 2;
 		spin_lock(&filp->f_lock);
-		filp->f_mode &= ~FMODE_RANDOM;
+		filp->f_ra.flags &= ~FILE_RA_RANDOM;
 		spin_unlock(&filp->f_lock);
 	} else if (option & FILE_RANDOM_ACCESS_LE) {
 		spin_lock(&filp->f_lock);
-		filp->f_mode |= FMODE_RANDOM;
+		filp->f_ra.flags |= FILE_RA_RANDOM;
 		spin_unlock(&filp->f_lock);
 	}
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 07a260bf9293..8b8889b33dc3 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -138,10 +138,7 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
  */
 #define FMODE_NOCMTIME		((__force fmode_t)(1 << 11))
 
-/* Expect random access pattern */
-#define FMODE_RANDOM		((__force fmode_t)(1 << 12))
-
-/* FMODE_* bit 13 */
+/* FMODE_* bits 12 to 13 */
 
 /* File is opened with O_PATH; almost nothing can be done with it */
 #define FMODE_PATH		((__force fmode_t)(1 << 14))
@@ -164,7 +161,7 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* File supports DIRECT IO */
 #define	FMODE_CAN_ODIRECT	((__force fmode_t)(1 << 22))
 
-#define	FMODE_NOREUSE		((__force fmode_t)(1 << 23))
+/* FMODE_* bit 23 */
 
 /* File is embedded in backing_file object */
 #define FMODE_BACKING		((__force fmode_t)(1 << 24))
@@ -1206,6 +1203,7 @@ struct fown_struct {
  *      the first of these pages is accessed.
  * @ra_pages: Maximum size of a readahead request, copied from the bdi.
  * @order: Preferred folio order used for most recent readahead.
+ * @flags: FILE_RA_* access hints, changed under file->f_lock.
  * @mmap_miss: How many mmap accesses missed in the page cache.
  * @prev_pos: The last byte in the most recent read request.
  *
@@ -1217,11 +1215,17 @@ struct file_ra_state {
 	unsigned int size;
 	unsigned int async_size;
 	unsigned int ra_pages;
-	unsigned short order;
+	u8 order;
+	u8 flags;
 	unsigned short mmap_miss;
 	loff_t prev_pos;
 };
 
+/* Expect random access pattern */
+#define FILE_RA_RANDOM		(1 << 0)
+/* Data will be accessed only once */
+#define FILE_RA_NOREUSE		(1 << 1)
+
 /*
  * Check if @index falls in the readahead windows.
  */
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index ab69b9930893..a58566f2ef49 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -660,7 +660,7 @@ static inline bool vma_has_recency(const struct vm_area_struct *vma)
 	if (vma->vm_flags & (VM_SEQ_READ | VM_RAND_READ))
 		return false;
 
-	if (vma->vm_file && (vma->vm_file->f_mode & FMODE_NOREUSE))
+	if (vma->vm_file && (vma->vm_file->f_ra.flags & FILE_RA_NOREUSE))
 		return false;
 
 	return true;
diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff..c3b4bdcc573f 100644
--- a/mm/fadvise.c
+++ b/mm/fadvise.c
@@ -79,18 +79,18 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 	case POSIX_FADV_NORMAL:
 		file->f_ra.ra_pages = bdi->ra_pages;
 		spin_lock(&file->f_lock);
-		file->f_mode &= ~(FMODE_RANDOM | FMODE_NOREUSE);
+		file->f_ra.flags &= ~(FILE_RA_RANDOM | FILE_RA_NOREUSE);
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_RANDOM:
 		spin_lock(&file->f_lock);
-		file->f_mode |= FMODE_RANDOM;
+		file->f_ra.flags |= FILE_RA_RANDOM;
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_SEQUENTIAL:
 		file->f_ra.ra_pages = bdi->ra_pages * 2;
 		spin_lock(&file->f_lock);
-		file->f_mode &= ~FMODE_RANDOM;
+		file->f_ra.flags &= ~FILE_RA_RANDOM;
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_WILLNEED:
@@ -107,7 +107,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
 		break;
 	case POSIX_FADV_NOREUSE:
 		spin_lock(&file->f_lock);
-		file->f_mode |= FMODE_NOREUSE;
+		file->f_ra.flags |= FILE_RA_NOREUSE;
 		spin_unlock(&file->f_lock);
 		break;
 	case POSIX_FADV_DONTNEED:
diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287..2621e5bd90e1 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -578,7 +578,8 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 		unsigned long req_count)
 {
 	pgoff_t index = readahead_index(ractl);
-	bool do_forced_ra = ractl->file && (ractl->file->f_mode & FMODE_RANDOM);
+	bool do_forced_ra = ractl->file &&
+			    (ractl->file->f_ra.flags & FILE_RA_RANDOM);
 	struct file_ra_state *ra = ractl->ra;
 	unsigned long max_pages, contig_count;
 	pgoff_t prev_index, miss;

-- 
2.53.0

