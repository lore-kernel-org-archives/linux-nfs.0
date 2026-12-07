Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687554;
	b=hXpqdqGLFvQbD4PHtZU+O6uXcZHeQ57gDzmOd9SBt1vJKxWvbe4AqT/Ukz0Bc/JXxXDr
	 buWxkUMW2bNkHLTOGYUH9pURJzs4uVb55N4TRqnWVYMQ53nDoGmnkbEjEjkvps3ncZkhM
	 XLVoG7xRQL2E9oOe+UFka4vJeZWR012SClDM2gMlywpGuaZsnDAlsQ1/XxN5JEKeHsMdJ
	 QK8Q1Ur+W61i+28YNvHehIRZFkcmDZJaK61W3MXadu7fKaTW6+9KcqLkb2a/Sa42dS2B2
	 RoCXJwirfnO47QMhOz9p/giPIoIsgETNAlRvfUDGMy4govVLqPnjxcRD4ppSiDod6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ryQHcxENJ7LgxSfAfFYc8q1DYKbvWrYlPB2r8aUHTcQ=;
	b=5YQSTJEh2zxj7sRtTy7131Z11pi1QA4hxaFN85nVAnZbdUrvcVV6kC7+V8+LgdNFdGEc
	 GfrjqjHGeiM7DX3SEI4PiZra7igAHOI6LmHHeDba4UxUle5GRyZ69oZkZRvz8yOMwEMKR
	 H1I5yCSKqXNvd4bc2pIseDLGk6H1xjvGlgWjs8x8NAXpn0cR1HNHJ+ykIIEOozv2mEDdo
	 dNNT536uDC5mqDi/sJgemawXrY4jwWcXFdVkoaj6Tnr4A8c3ZYhYTYTVwJnbJqjQa4bDf
	 DWwC+CpHawo0Qbebf+opp/HX2KilawdymCyBWu/8cwQ7K9SIXj7YZ7tTlz+2m3unD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXcpmHy8;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF83D60A5BC8
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF83D60A5BC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXcpmHy8
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2159730f8f.1
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687551; x=1797292351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ryQHcxENJ7LgxSfAfFYc8q1DYKbvWrYlPB2r8aUHTcQ=;
        b=bXcpmHy847VxcJwoDkhXQ5gkLDwQEdUabjhctvo5b/DggbWpZ1L8w5KllB27QiCxPK
         nAEzZC3qBGuDtbYi0BNnX8DRqpNmCT3ZuL4H211JmqwJhpxlvfa4YPhgFhcO0kboI331
         y0v585q1NCDxmxKomLyZhrlIFN3q+rT4YKNB116VPZujYdRK6bPR3BFftwt8tPxxdWHQ
         1klKf094b/kLkEhqnoEvLkg7N9GzvLA7/fHOHAxiDWarZ6lCz9U5M9W2TSGliKlIx9AE
         c6ycQgqM5e7kIVtaVy3iKXbtXydjEKW4zh0Dj/PDIfDOq2ijnJiiHwGiFAVuh0HXKCbL
         B6fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687551; x=1797292351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ryQHcxENJ7LgxSfAfFYc8q1DYKbvWrYlPB2r8aUHTcQ=;
        b=QnbMs5hUBku33uJYfWsfq+qpCHaInpiXeaPi8IyR54NeCuN5XRKcvnrcEA2qP9CuqJ
         zkt8tBJlDwQKY8XP79kwsnwTXyZTdvrhHMO8Ye6COt1T0OS30cXib5DU+K9HVU2toOR9
         Qn86JDOZZRGTfRf9wbPdBhX+ebIwvDpJC5I89SHee5lgK7Uo+OtRBbGsceZ3Z/R3QHTL
         LaC4Gov+lBBF/3Go7eb6HrIjo7FJDdAIKHGSic0sNCPCzIlMeRVZNw/hp0q9Yzy8Yz1g
         pzNiuvx/cCdlBRHMFMo8nCbrNFGH5GYUSWlvZ6TMfmgW2U50/D13LGMIXElfAjXCqn9p
         j81g==
X-Forwarded-Encrypted: i=1; AL+hErGpsBnxitmdoWeLXoacritcar7TaLirb0F8MC2tD1nrAa2AOh/kYrqNo2vC2Aps0VfslpzyfiO9yTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ98vWI6PDK4gWMju1wR+eyZHC5++9vdz4mtnT8TZkYmuMHD4z
	DfM3m7P50xNy3fPkUuosZurElWxqZbNd2aFhukP1B5QUKenysrYvh+6h
X-Gm-Gg: AZFdTZe5dSUXgA939Nu0wAeG3Dr7XBdaD+yKvvfsXi8fJzptnVJ2NH8cqiC2BcukBIU
	M/jxrMl/PXi6TPAl4oe+GtJQnZUW5Km6AvwVXQMJ/8KFzh85SCutRqTNIDebDAz7s48HiQlaEri
	RokCpIEzmWY9Y7Xo50FFDoqqrLF3qvk5bOSyUbyvjY+15Wy7F6XZbmJtN0fJ9p2WEy1EieyKfD9
	U7Q+viI0y+yCLQ2lrz8JUAGvZyze/ut21YK5aQ3QxcGcEt9k40s5wwWlejp9tFOfMlP1HELtPdy
	/m4/lluGLImMqxXRNgO7jqFTfyrZsEYHRMQWR7WdvGqPZmpwiObEIZUlmL8Gap5/feOEnfqbKyD
	MY3jyLcK4Q5GhtG7jrax6vKB7tw4W7eMKaQLcfvM1grKfA2fRIjCGMiRR0Kjd2lK1NsVl6kUOY/
	g3cV48om1ewTvhhq9eXZfD31muBlYwkh/iNhsSDJUYi7p745EoRl6U6LvLVr1ot4WSYx63sZBy6
	d2yjuiK4WeB6Ia/cC/5AtHA+A03C8RMXFyGhcHQH7B8Tep+2DZDsMvGCUm7GolSDBdqn4j+16rX
	M8FjwDC9kn1OQyo8pDGGkR4e
X-Received: by 2002:a05:6000:29d8:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4d1e9b208ecmr16999833f8f.16.1796687551198;
        Mon, 07 Dec 2026 15:52:31 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:30 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 06/12] fs: add UAPI implementation of xflags masks to fileattr API
Date: Tue,  8 Dec 2026 00:51:59 +0100
Message-ID: <20261207235205.2180813-7-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
__u64 to match fa_xflags' size, bump FILE_ATTR_SIZE_LATEST to
FILE_ATTR_SIZE_VER1 and move FILE_ATTR_SIZE_* constants from the
user-facing include/uapi/linux/fs.h to the internal
include/linux/fileattr.h.

Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
none yet, since it makes the code clearer.

Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
(with usize >= FILE_ATTR_SIZE_VER1) in order to be able to use masks,
otherwise normal FS_IOC_FSSETXATTR semantics are used.

Without AT_FILEATTR_MASKS:
- on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
  xflags added in or after VER1, so older programs doing RMW don't pass
  them back on SET;
- on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
  fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
  necessary for masks filesystems or do normal RMW for non-masks
  filesystems.

With AT_FILEATTR_MASKS:
- on GET: if the filesystem supports masks, they will be filled,
  otherwise they will be zero, either way return the full struct;
- on SET: convert the input as necessary for non-masks filesystems or
  pass the input directly to the filesystem if it supports masks; if the
  rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
  value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
  the value field is non-zero.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move here;
- move file_attr_to_fileattr() call back before path lookup in
  file_setattr();
- remove unnecessary line break in file_attr_to_fileattr().

 fs/file_attr.c             | 97 +++++++++++++++++++++++++++++++-------
 include/linux/fileattr.h   | 11 ++++-
 include/uapi/linux/fcntl.h |  6 +++
 include/uapi/linux/fs.h    | 34 +++++++++++--
 4 files changed, 126 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index c6eab118db4e..54e8eed4a10a 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		return error;
 
 	if (fa->has_masks) {
-		fa->fsx_xflags_rw_mask &= FSX_FSXATTR_MASK;
-		fa->fsx_xflags_ro_mask &= FSX_FSXATTR_MASK;
+		fa->fsx_xflags_rw_mask &= FSX_FILEATTR_MASK;
+		fa->fsx_xflags_ro_mask &= FSX_FILEATTR_MASK;
 	}
-	fa->fsx_xflags &= FSX_FSXATTR_MASK;
+	fa->fsx_xflags &= FSX_FILEATTR_MASK;
 
 	return 0;
 }
@@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FSX_FSXATTR_MASK;
-
 	memset(fattr, 0, sizeof(struct file_attr));
-	fattr->fa_xflags = fa->fsx_xflags & mask;
+	/* Pass the masks to userspace if underlying fs uses them. */
+	if (fa->has_masks) {
+		fattr->fa_xflags_rw_mask = fa->fsx_xflags_rw_mask;
+		fattr->fa_xflags_ro_mask = fa->fsx_xflags_ro_mask;
+	}
+	fattr->fa_xflags = fa->fsx_xflags;
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
@@ -167,15 +170,49 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FSX_FSXATTR_MASK;
+	bool use_masks = fa->use_masks && fa->has_masks;
+	u64 mask = use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
+	u64 rw_user_mask = fattr->fa_xflags_rw_mask;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
-	fa->fsx_extsize = fattr->fa_extsize;
-	fa->fsx_projid = fattr->fa_projid;
-	fa->fsx_cowextsize = fattr->fa_cowextsize;
+	if (!use_masks) {
+		fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
+		fa->fsx_extsize = fattr->fa_extsize;
+		fa->fsx_projid = fattr->fa_projid;
+		fa->fsx_cowextsize = fattr->fa_cowextsize;
+		return 0;
+	}
+
+	if (rw_user_mask & ~FSX_FILEATTR_MASK)
+		return -EINVAL;
+
+	/*
+	 * Pass xflags clamped to the rw_mask, so the rest of the code can
+	 * assume that if a flag is not in fsx_xflags, it isn't being changed.
+	 */
+	fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
+	fa->fsx_xflags_rw_mask = rw_user_mask;
+
+	/*
+	 * For value attributes, clearing the xflag bit in fa_xflags while
+	 * selecting it in rw_mask requires the field value to be 0, to prevent
+	 * accidental resets.
+	 */
+	if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
+		fa->fsx_extsize = fattr->fa_extsize;
+	else if ((rw_user_mask & FSX_EXTSIZE_MASK) && fattr->fa_extsize)
+		return -EINVAL;
+	else
+		fa->fsx_extsize = 0;
+
+	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
+		fa->fsx_cowextsize = fattr->fa_cowextsize;
+	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
+		return -EINVAL;
+	else
+		fa->fsx_cowextsize = 0;
 
 	return 0;
 }
@@ -381,7 +418,7 @@ static int fileattr_set_prepare(struct inode *inode,
 			      struct file_kattr *fa)
 {
 	u32 rw_user_mask = fa->has_masks ?
-			   fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
+			   fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
 	u32 changed = 0;
 	int err;
 
@@ -596,7 +633,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
 	BUILD_BUG_ON(sizeof(struct file_attr) != FILE_ATTR_SIZE_LATEST);
 
-	if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) != 0)
+	if ((at_flags &
+	     ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) != 0)
 		return -EINVAL;
 
 	if (!(at_flags & AT_SYMLINK_NOFOLLOW))
@@ -605,7 +643,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	if (usize > PAGE_SIZE)
 		return -E2BIG;
 
-	if (usize < FILE_ATTR_SIZE_VER0)
+	if (usize != FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1)
+		return -EINVAL;
+
+	if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1)
 		return -EINVAL;
 
 	CLASS(filename_maybe_null, name)(filename, at_flags);
@@ -630,6 +671,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 		return error;
 
 	fileattr_to_file_attr(&fa, &fattr);
+	/*
+	 * Caller doesn't know about masks, so it also doesn't know about
+	 * xflags added in or after VER1.
+	 * Zero out the masks and strip VER1+ xflags.
+	 */
+	if (!(at_flags & AT_FILEATTR_MASKS)) {
+		fattr.fa_xflags &= FSX_FSXATTR_MASK;
+		fattr.fa_xflags_rw_mask = 0;
+		fattr.fa_xflags_ro_mask = 0;
+	}
+
 	error = copy_struct_to_user(ufattr, usize, &fattr,
 				    sizeof(struct file_attr), NULL);
 
@@ -649,7 +701,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
 	BUILD_BUG_ON(sizeof(struct file_attr) != FILE_ATTR_SIZE_LATEST);
 
-	if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) != 0)
+	if ((at_flags &
+	     ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) != 0)
 		return -EINVAL;
 
 	if (!(at_flags & AT_SYMLINK_NOFOLLOW))
@@ -658,7 +711,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 	if (usize > PAGE_SIZE)
 		return -E2BIG;
 
-	if (usize < FILE_ATTR_SIZE_VER0)
+	if (usize != FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1)
+		return -EINVAL;
+
+	if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1)
 		return -EINVAL;
 
 	error = copy_struct_from_user(&fattr, sizeof(struct file_attr), ufattr,
@@ -666,6 +722,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 	if (error)
 		return error;
 
+	if (!(at_flags & AT_FILEATTR_MASKS) &&
+	    (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
+		return -EINVAL;
+
+	if (at_flags & AT_FILEATTR_MASKS) {
+		fa.has_masks = true;
+		fa.use_masks = true;
+	}
+
 	error = file_attr_to_fileattr(&fattr, &fa);
 	if (error)
 		return error;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 896c03e5bab4..164d8273d5a5 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,6 +3,11 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
+/* Version UAPI's struct file_attr based on size */
+#define FILE_ATTR_SIZE_VER0 24
+#define FILE_ATTR_SIZE_VER1 40
+#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
+
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
@@ -42,7 +47,7 @@
 #define FSX_EXTSIZE_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
 
-/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+/* Flags supported by FS_IOC_FS[GS]ETXATTR and VER0 file_[gs]etattr() */
 #define FSX_FSXATTR_MASK \
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
@@ -51,6 +56,10 @@
 #define FSX_FSXATTR_SET_MASK \
 	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
 
+/* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
+#define FSX_FILEATTR_MASK \
+	(FSX_FSXATTR_MASK)
+
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
  * ext* and 'fsx_flags' from xfs.  There's some overlap between the two, which
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index faa63d0b60d2..7347efb3df3c 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -191,4 +191,10 @@ struct delegation {
 #define AT_EXECVE_CHECK		0x10000	/* Only perform a check if execution
 					   would be allowed. */
 
+/* Flags for file_getattr(2) / file_setattr(2). */
+#define AT_FILEATTR_MASKS	0x001	/* Advertise knowing and being able to
+					   handle the struct file_attr fields
+					   fa_xflags_rw_mask and
+					   fa_xflags_ro_mask */
+
 #endif /* _UAPI_LINUX_FCNTL_H */
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a13c7b32a1bd..d402db1a2254 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -225,9 +225,34 @@ struct fsxattr {
 	unsigned char	fsx_pad[8];
 };
 
-/*
- * Variable size structure for file_[sg]et_attr().
+/**
+ * struct file_attr - Variable size structure for file_getattr() / file_setattr().
+ *
+ * @fa_xflags: Bit mask of zero or more FS_XFLAG_* file attribute flags to be
+ *             set/unset (in) or currently enabled (out) on the inode. See
+ *             :ref:`Flag Reference <fileattr_flags>` for a list of flags.
+ * @fa_extsize: Extent size allocator hint in bytes, value of the
+ *              FS_XFLAG_EXTSIZE/FS_XFLAG_EXTSZINHERIT xflag. This value
+ *              suggests a preferred extent size for new allocations. (in/out)
+ * @fa_nextents: Number of data extents in the file, read-only. Filled in by
+ *               file_getattr(2) and ignored by file_setattr(2). (out)
+ * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
+ *             related files. (in/out)
+ * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
+ *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
+ *                 size for CoW operations. (in/out)
+ * @fa_xflags_rw_mask: Bit mask of writable xflags supported by the filesystem
+ *                     (out). Bit mask of xflags that need to be set to their
+ *                     corresponding on/off state in @fa_xflags and, if present,
+ *                     to their @fa_* value (in) ("flags that userspace wants
+ *                     to change"). See :ref:`Masks <masks>` for details.
+ * @fa_xflags_ro_mask: Bit mask of read-only xflags supported by the filesystem
+ *                     (out). See :ref:`Masks <masks>` for details.
  *
+ * Note: @fa_xflags_rw_mask and @fa_xflags_ro_mask need the
+ * ``AT_FILEATTR_MASKS`` at_flag to be used.
+ */
+/*
  * Note. This is alternative to the structure 'struct file_kattr'/'struct fsxattr'.
  * As this structure is passed to/from userspace with its size, this can
  * be versioned based on the size.
@@ -238,11 +263,10 @@ struct file_attr {
 	__u32 fa_nextents;	/* nextents field value (get)   */
 	__u32 fa_projid;	/* project identifier (get/set) */
 	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
+	__u64 fa_xflags_rw_mask;/* supported writable xflags (get) / flags to set (set) */
+	__u64 fa_xflags_ro_mask;/* supported read-only xflags (get) */
 };
 
-#define FILE_ATTR_SIZE_VER0 24
-#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
-
 /*
  * Flags for the fsx_xflags field
  */
-- 
2.56.1.dirty

