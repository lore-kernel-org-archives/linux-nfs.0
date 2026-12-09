Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827213;
	b=3O8XeedHK0GswzitrvYSIQzTzV2zFaRk5p+AemruGTJ4F2Y/zK29UmNzKTOhHIkh2Odd
	 bK0XW+NKsTpHAur9mE4tyXLZiz+NwsJuZ7YlBixBtm1JbcHOJr/1O5iDYFidUTmva7FgG
	 o65NiBG09OVr6L46JExWctOzmOQkPRcWNi7oW21XxrGlZz+YLKpWymjkHw/LXEaZoz6rH
	 iXZmJWYAjag0kSU2xgSGgQq3hzfbv6jCrB6cu+RZgFJ95OALrataaRu0Zk0z//AnYw2Jo
	 DZs5NtnI1EDRMNWPhIKM/q4YHSIeaeGinE6RIL8tJbou8LXTMnYPnpgOU7+S1eCjskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4/B6J32regCk5Zy7uYrWzVhaenNXoG/XJLt3WLyRjx0=;
	b=xi+07KLTV6p/hLo0wPu5ATJ0yJyXkK8dLq0iu4VHAHqOAhAuC4csegxyRC2cje+aeYpg
	 jwSfgOwU7kJHe8WPlJCDHCwjQGKA4OLuJ1xl4xOJkLlYx7dkbaCD0jhhiGwNzyLq+6Ugh
	 0cHXnq/T204NVN7O8inTe5GQZA/60FKDSUJL5xMd3IdoaQ3vYYZrBXZi8CubzxjfAJrSS
	 42+xWorvLcr2Y4qe6N/IVtiO6tWalsf1w3YlIl5ePk+uYR/V+mgaFQLheymNfiizBR0OD
	 BeMYOJMoK+bpi90Mt174JCHhJ/RgK78ZZH6g2qaAAwmOFCvBRWk/kAMPPqNB7SlLLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRsoVvM+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA17760A383B
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA17760A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRsoVvM+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10053405e9.1
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827211; x=1797432011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/B6J32regCk5Zy7uYrWzVhaenNXoG/XJLt3WLyRjx0=;
        b=JRsoVvM+0l9B1sWThy4y/vcPfpDfXyUqhuk86YCQJQ9o7IYPnCP5qn0K03xRDCi1Bh
         VgNPar6AhoaznkGwV1SFimkqLCvk7AqK+EotHJBO31SQtiqX8cmHd+Xh46tlrHJyR3y/
         vWScQ3GUEe2dk0rTkfGDb/h7AuRYBRPn5KYLcwsXgQmMpApbX3b5oYQxD+UHwC1v+NxM
         7Ha2ngVtPWrv4vUY3KXSvGTbT7jiihDV0xy6xgfWnsPuoliODPLoZ0wgmIkC5bC2vTun
         hr0w75z1K+QpHCEnon7f9wbPhGs4QyZ0fYQ0FZjnn59nd7Kr8cIcIq4d3hSVH6nQwJlQ
         7Dkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827211; x=1797432011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/B6J32regCk5Zy7uYrWzVhaenNXoG/XJLt3WLyRjx0=;
        b=bKrXof8LBr7RHlpe+HLBaa064NUdaYBvW07zTW1eZuhzWmY5PkQSlYTC1j23g1DLEA
         hDPsETNdQiFQxTxuSjTAzhBpjBNZ7rc44dQaJGZbfx1V2BrBkcY4K7HvLRjO6zAkIexl
         AVjcmKjUmhy6w+6U2oHBSxbDDsLBB+91zEelcxQfR0JnQAw1Wlezk5YJ7SZ/B1Er/oP0
         Uocxg2zQSd66v5lVqbfANN63sOMbFgLrPkL07aAPL5wnIAKoy8RF1EuPx6oXHKMsptjg
         XYHSaPZABYhh9uxpG+aP3PMLuZeC6vHnU5bopo6NEz8UvCrwV6M+loCihkb0IgPDstQu
         8LwA==
X-Forwarded-Encrypted: i=1; AL+hErFJxzdr+wlKyVu3wkQnMqJso4biKQ7ZMQzeJmkwPimMDsLKCTkYddDs6DwmOfKCILnV9HJ8LGBpJwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ndrJnGREyy8SOhZVD15S8jMILpNJvZ//N15b7x2mF3wQarOX6
	CXXxV5sqH1yzbbFJDXOx2xdlfbn6dDhIYiJFkAyVlgPUeU2hhEKX2xcx
X-Gm-Gg: AZFdTZfTLCV4dX5AlaK6DhXM9tKYvjdNpUSv5OX2xAC0BLRZRH5QO9B44u6TDruzplY
	c02pp2BTwRei/nnwDUO1A4HC2H3P+s4VnwiE9umAosrkng7YSHEXc8J8B5s28SGRfc8oGjAFJJr
	fF6VAig5VP+poUa/r1fgy9Z7tow8cB/SXug723N0NC7UliCurBcijllt+aLLcFSdYX0JE1IkFof
	lJXin1LmSOj45jV7BAEx/i7XR+zCMJ9nSPh/P563lmgp1akiR2UhonFIx9XYSUax347g2oNAljV
	Nd2AZXMNevGEIWrfOI6SkSj6aqLtw1fgV7Sm4CWRdOkZ/ItJnUN0Lp7nhwWxFJ0YLjidUka49ig
	Ug6Aauf+699RVSCTCDX/i6zQjFQ7w0P/WOwPPNCGveP/DjjdFZAaEeHKmXeKor31uDE7xFiGdJz
	hoT4WrZ+nMTEgNiLKvZNALcuaveZOIMU2+pNiERFYR1K4mf4tA26l6gD1E/DILWRy7DPbBUK8rV
	zQLfAVm1mgz1vrGYFnLo1cGEzM5cshOsstirx1dHDBtpaw498pTkonCZdXHdUGEuEpvfLoYi8zb
	xscIwg5Ik2ruaiPFOrfHLTFn
X-Received: by 2002:a05:600c:3e8c:b0:4bb:cc50:1ff7 with SMTP id 5b1f17b1804b1-4bc06bd5e26mr143867895e9.2.1796827210949;
        Wed, 09 Dec 2026 06:40:10 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:10 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 05/12] fs: add VFS implementation of xflags masks to fileattr API
Date: Wed,  9 Dec 2026 15:39:44 +0100
Message-ID: <20261209143951.211723-6-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Add read-write and read-only masks to the VFS fileattr API to let
filesystems advertise their support for specific xflags, like
statx.stx_attributes_mask, and to let userspace specify only which
xflags it wants to change without needing a RMW cycle.

The masks have the following semantics:
- read-write mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace:   specify which xflags it wants to modify
- read-only mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace:   ignored

And they should be filled according to the following:
- GET:
  each filesystem that wants to implement this new API fills the masks
  according to its supported read-write and read-only xflags,
  then:
  * for boolean xflags: it fills fsx_xflags with the current on-disk value;
  * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
    xflag value in the struct field;
- SET:
  userspace fills the rw_mask with the bits of the xflags it wants to
  change, then:
  * for boolean xflags: it provides the xflag value as a bit in fsx_xflags;
  * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
    provides the value in the struct field; if the xflag bit is set to 0
    instead and the value is 0, this informs the kernel to unset/clear
    that value (if the value field is non-zero it should get rejected
    with -EINVAL).

To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
selectors to struct file_kattr, so we can know when a user of this API
(userspace or filesystem) supports them.

To eventually make both non-masks and masks programs interact correctly
with both non-masks and masks filesystems, add:
- fileattr_set_{from,to}_masks(): convert between non-masks
  read-modify-write API and masks API;
- fileattr_set_convert(): handles calling the above helpers as needed,
  then calls fileattr_set_preserve() if neither userspace nor filesystem
  has masks.

Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
file_setattr with masks on non-masks filesystems and use it during
conversion.

Since we have no FS_XFLAG_PROJID yet, reject changing fsx_projid in
non-masks -> masks conversions and unconditionally preserve it for
masks -> non-masks conversions.

To avoid a few bugs in overlayfs and ecryptfs that would be introduced
by this patch, disable and clear masks in their .fileattr_get functions.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- fix ecryptfs in the same way as overlayfs to avoid returning -EINVAL
  on RMW no-ops. See v7 changes of the filesystem contract in the docs
  commit for details.

v6 changes:
- change "initial" to "VFS" in subject and commit message;
- move xflags_to_flags() and FSX_FSXATTR_SET_MASK additions here;
- simplify fileattr_set_convert();
- disable and clear masks in ovl_fileattr_get().

 fs/ecryptfs/inode.c      |  13 ++-
 fs/file_attr.c           | 204 +++++++++++++++++++++++++++++++++++++--
 fs/overlayfs/inode.c     |   5 +
 include/linux/fileattr.h |  10 ++
 4 files changed, 225 insertions(+), 7 deletions(-)

diff --git a/fs/ecryptfs/inode.c b/fs/ecryptfs/inode.c
index 35afb94143b8..d4eda7092346 100644
--- a/fs/ecryptfs/inode.c
+++ b/fs/ecryptfs/inode.c
@@ -1086,7 +1086,18 @@ static int ecryptfs_removexattr(struct dentry *dentry, struct inode *inode,
 
 static int ecryptfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
-	return vfs_fileattr_get(ecryptfs_dentry_to_lower(dentry), fa);
+	int rc;
+
+	rc = vfs_fileattr_get(ecryptfs_dentry_to_lower(dentry), fa);
+	if (rc)
+		return rc;
+
+	/* ecryptfs does not support fileattr masks */
+	fa->has_masks = false;
+	fa->fsx_xflags_rw_mask = 0;
+	fa->fsx_xflags_ro_mask = 0;
+
+	return 0;
 }
 
 static int ecryptfs_fileattr_set(const struct mnt_idmap *idmap,
diff --git a/fs/file_attr.c b/fs/file_attr.c
index f814aed6668b..c6eab118db4e 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -74,6 +74,22 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
+static u32 flags_to_xflags(u32 flags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_flags(&tmp, flags);
+	return tmp.fsx_xflags;
+}
+
+static u32 xflags_to_flags(u32 xflags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_xflags(&tmp, xflags);
+	return tmp.flags;
+}
+
 /**
  * vfs_fileattr_get - retrieve miscellaneous file attributes
  * @dentry:	the object to retrieve from
@@ -95,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	if (error)
 		return error;
 
-	return inode->i_op->fileattr_get(dentry, fa);
+	error = inode->i_op->fileattr_get(dentry, fa);
+	if (error)
+		return error;
+
+	if (fa->has_masks) {
+		fa->fsx_xflags_rw_mask &= FSX_FSXATTR_MASK;
+		fa->fsx_xflags_ro_mask &= FSX_FSXATTR_MASK;
+	}
+	fa->fsx_xflags &= FSX_FSXATTR_MASK;
+
+	return 0;
 }
 EXPORT_SYMBOL(vfs_fileattr_get);
 
@@ -186,16 +212,164 @@ static void fileattr_set_preserve(struct file_kattr *fa,
 	if (fa->flags_valid) {
 		/* FS_IOC_SETFLAGS */
 		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_xflags &= FSX_FSXATTR_MASK;
 		fa->fsx_extsize = old_ma->fsx_extsize;
 		fa->fsx_nextents = old_ma->fsx_nextents;
 		fa->fsx_projid = old_ma->fsx_projid;
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
 	} else {
-		/* FS_IOC_FSSETXATTR or file_setattr */
+		/* FS_IOC_FSSETXATTR or file_setattr without masks */
 		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
 	}
 }
 
+/*
+ * Convert FSSETXATTR input format without masks, coming from userspace, to
+ * input format with masks, for filesystems that already support masks.
+ */
+static int fileattr_set_to_masks(struct file_kattr *fa,
+				 const struct file_kattr *old_ma)
+{
+	u32 changed = 0;
+	u32 new_rw_mask = 0;
+	u32 new_xflags = 0;
+
+	if (fa->flags_valid) {
+		/*
+		 * Assume that if the filesystem supports masks it supports its
+		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
+		 */
+		changed = fa->flags ^ old_ma->flags;
+		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
+			return -EOPNOTSUPP;
+
+		changed = flags_to_xflags(changed);
+	} else { /* if (fa->fsx_valid) */
+		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
+		changed &= FSX_FSXATTR_SET_MASK;
+	}
+
+	new_xflags = fa->fsx_xflags;
+
+	new_rw_mask = changed;
+
+	if (fa->fsx_valid) {
+		if (fa->fsx_extsize != old_ma->fsx_extsize)
+			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
+
+		if (fa->fsx_projid != old_ma->fsx_projid)
+			return -EOPNOTSUPP;
+
+		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
+		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
+			new_rw_mask |= FS_XFLAG_COWEXTSIZE;
+	}
+
+	/* Make sure we're only setting the wanted bits. */
+	new_xflags &= new_rw_mask;
+
+	/* Mask aware filesystems shouldn't use fa->flags, but just to be sure. */
+	fa->flags = xflags_to_flags(new_xflags);
+
+	fa->fsx_xflags = new_xflags;
+	fa->fsx_xflags_rw_mask = new_rw_mask;
+	fa->has_masks = true;
+	fa->use_masks = true;
+
+	fa->fsx_valid = true;
+	fa->flags_valid = false;
+
+	return 0;
+}
+
+/*
+ * Convert input format with masks, coming from userspace, to FSSETXATTR input
+ * format without masks, for filesystems that don't support masks yet.
+ */
+static int fileattr_set_from_masks(struct file_kattr *fa,
+				   const struct file_kattr *old_ma)
+{
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	u32 new_xflags = fa->fsx_xflags;
+	u32 new_flags = 0;
+
+	if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
+		return -EOPNOTSUPP;
+
+	/* Do RMW. */
+	new_xflags |= old_ma->fsx_xflags & ~rw_user_mask;
+
+	/* RMW filesystems only expect writable fsxattr xflags. */
+	new_xflags &= FSX_FSXATTR_SET_MASK;
+
+	new_flags = xflags_to_flags(new_xflags);
+	new_flags |= old_ma->flags & ~FS_COMMON_FL;
+
+	/* User didn't turn on any flag for extsize. */
+	if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
+		if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
+		    !(new_xflags & FSX_EXTSIZE_MASK)) {
+			/*
+			 * If the user wants to clear one of them and neither
+			 * is set after the RMW above, clear fsx_extsize.
+			 */
+			fa->fsx_extsize = 0;
+		} else {
+			/*
+			 * If the user doesn't want to clear either of them OR
+			 * the other flag is still set after RMW, preserve the
+			 * old value.
+			 */
+			fa->fsx_extsize = old_ma->fsx_extsize;
+		}
+	}
+
+	fa->fsx_projid = old_ma->fsx_projid;
+
+	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
+		fa->fsx_cowextsize = 0;
+
+	fa->flags = new_flags;
+	fa->fsx_xflags = new_xflags;
+	fa->fsx_xflags_rw_mask = 0;
+	fa->has_masks = false;
+	fa->use_masks = false;
+
+	fa->fsx_valid = true;
+	fa->flags_valid = false;
+
+	return 0;
+}
+
+/*
+ * Handle converting between FSSETXATTR and masks formats based on userspace and
+ * filesystem support.
+ * Preserve unchanged bits from old_ma.
+ */
+static int fileattr_set_convert(struct file_kattr *fa,
+				const struct file_kattr *old_ma)
+{
+	bool fs_has_masks = old_ma->has_masks;
+
+	/* Pass a masked request as-is if the filesystem supports masks. */
+	if (fa->has_masks && fs_has_masks)
+		return 0;
+
+	if (fa->has_masks)
+		return fileattr_set_from_masks(fa, old_ma);
+
+	if (fs_has_masks)
+		return fileattr_set_to_masks(fa, old_ma);
+
+	fa->fsx_xflags_rw_mask = 0;
+
+	/* Initialize missing bits from old_ma. */
+	fileattr_set_preserve(fa, old_ma);
+	return 0;
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -206,9 +380,16 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
-	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
+	u32 rw_user_mask = fa->has_masks ?
+			   fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
+	u32 changed = 0;
 	int err;
 
+	if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_mask))
+		return -EOPNOTSUPP;
+
+	changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_mask;
+
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
@@ -227,7 +408,7 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (old_ma->fsx_projid != fa->fsx_projid) {
+	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -305,13 +486,24 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
 
+	if (fa->use_masks && !fa->has_masks)
+		return -EINVAL;
+
+	/* This comes from an older call or caller wanted VER0 semantics */
+	if (!fa->use_masks)
+		fa->has_masks = false;
+
+	if (fa->has_masks && !fa->fsx_xflags_rw_mask)
+		return -EINVAL;
+
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
 	if (err)
 		goto out;
 
-	/* initialize missing bits from old_ma */
-	fileattr_set_preserve(fa, &old_ma);
+	err = fileattr_set_convert(fa, &old_ma);
+	if (err)
+		goto out;
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..0f7a8b277a65 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,11 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	/* overlayfs does not support fileattr masks */
+	fa->has_masks = false;
+	fa->fsx_xflags_rw_mask = 0;
+	fa->fsx_xflags_ro_mask = 0;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 79371aa93a61..896c03e5bab4 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -47,6 +47,10 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
+/* Writable xflags for filesystems that don't support masks. */
+#define FSX_FSXATTR_SET_MASK \
+	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
  * ext* and 'fsx_flags' from xfs.  There's some overlap between the two, which
@@ -57,6 +61,9 @@ struct file_kattr {
 	u32	flags;		/* flags (FS_IOC_GETFLAGS/FS_IOC_SETFLAGS) */
 	/* struct fsxattr: */
 	u32	fsx_xflags;	/* xflags field value (get/set) */
+	u32	fsx_xflags_rw_mask; /* supported writable xflags (get) /
+				       flags to set (set) */
+	u32	fsx_xflags_ro_mask; /* supported read-only xflags (get) */
 	u32	fsx_extsize;	/* extsize field value (get/set)*/
 	u32	fsx_nextents;	/* nextents field value (get)	*/
 	u32	fsx_projid;	/* project identifier (get/set) */
@@ -64,6 +71,9 @@ struct file_kattr {
 	/* selectors: */
 	bool	flags_valid:1;
 	bool	fsx_valid:1;
+	bool	has_masks:1;	/* struct has valid masks (get/set) */
+	bool	use_masks:1;	/* in-kernel callers need to set this to use
+				   masks (set) */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

