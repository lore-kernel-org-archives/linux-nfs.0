Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480710;
	b=BSM17YsMt2ZetD1p0LfbrQBlqogky0mNLBhRZpwlzUPOCO/5sBMhfTQHSHFPO0LKlKGI
	 Dyft4vL6JdFa4b/l4+hqraEFC2a+gLEtrj3VXJdSEKxobkwxzLCBmMJ+JLqOCPfh04KOz
	 vzdQFKoTY71fOP0MDj6UFBnJYhvDFc6OAAsgLO1JbfV8ZAqMSGmqNGfj5KOhfH0g0K8X5
	 S1rwamsieMctDfaSNhjNhHY6j2s9FYm1sLYOHwz3RdOZbgd7Hmzy/k7fIerJOgGvycgY7
	 jJnx82xKSiFg54romM+/4iP0WnZTLUk8ewhkRZdl8Pdsx52d6tdkV0iOopaJJpeJgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
	b=monvoR9uSwQbJZKD4bTj2osaxe5xwx8ydVKxgheMnTVKkYpSLfGc90K5ffDIwcguP+ej
	 lbYdj5QfeyW/4+lOXnAv4KYs5TeuO4MwLzbxwlYl23C2ob2QVIrOvldiWmIAMVvn/mp8p
	 LOH5RPFiBjhloJPI3BMfuE05QGN5DVPk0sFje0q/AdhvRJxWuV3dDrpp0wDwkTc196OpW
	 3lcjZ1LFB8sKP9ExIHn58WLxKKTBIXIol9HoacNhavdUwV65uJwA6Xf8TW8Y+27RHfsIu
	 WIp8HBN8QK9bc/7yFgpJbyw/q5h3XtbGQLH9KTk3Yumu43ZojH/WRsl3l0+uuKa+9fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0INwvZN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298C7606B3D3
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 14:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298C7606B3D3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0INwvZN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12492525e9.3
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 06:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480709; x=1797085509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=N0INwvZNmW/SEMzr0oe9uBq2kiDzhENaQGzdWfr7BT2ZUu0Z4X2McqsEoMa7SWVpNa
         8QpZ7vvWpmxviOnwjLMBw6YBlYbo8it+OC+6/ySP9sM+XzKcEhLBI3J2FJx+l6qMHeyR
         Gu/+wba20hbbULCI5URQ+K9HVOjGlQaX5XAIHHr21VTI3pANzr04I6YmRxIutsSFCB5D
         fCulXVCMKtV2+Gdr6nz0G3VJnHX2gGyfmQ1UzPDHV5ptvb8uUF6Vvnca02CaJ41dd/cu
         AOnBJ38H2lPglidBGn3/x69vU3a4zTRj5olsjUMpmmXzYlSiHwyYHIG9WQJjbh83E3pW
         l2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480709; x=1797085509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=W05Sz5ntjCDNwekfK7hgs5O+uT9yOs7ps2Ys4NRphzwF6Dd3ThnpBBf1fPfYGV8Hue
         J2+W+unlV2SC/WDwcRgEAMA39XUpWXUxg4YxXxsDVFkoyLAG+zxOz6wj6bp1i7tPKJpn
         mWpsc2ntRQ0VfMGQIscapp4kNRc3TQz+fqNSZGpVs3LVIYWTDryrdFvj2vcyeMhsENk+
         M8GxpDYVCtENt3WATPkz3wrWNfq3qhBw3WJW6EpT+EsDmTB5aDErig7DndraT8Nz6cqz
         e7WZtX8bah7EnEJZsRNNDfz/ZRc7ZjhcxM5J3xm1Fif/GfgoF9z1QRkic5g+AQRLqMQF
         acWQ==
X-Forwarded-Encrypted: i=1; AL+hErGMCSVmuOeYfwRylBMtDPSmB65dpNXku1ILiBffEu6Gd5ChKkdQUPrFNHQLT2LKhpCUBb5Ifzm8eEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BzqfZaEkVppDTaRHyBTnaMSQnbtJ2uOckM50dW55SBt2/4MNr
	i9i75Jp5WLYzz08Xz3DbWJZak5CuAxcPn8eiYDmSLoHJDENWGRGM+acZ
X-Gm-Gg: AZFdTZeP+GTpHI4CHs5rfU64RlPKHoANc6aSsxodNxfXWdRkgOLqxtZEg26HmmpsLDs
	beG5yDPo9+fSHmgxyxZ1LOjSB7OAELxygYmqoHDZYvOF9lOepzVJ3/xAF72InB5lS8mfBc4Km85
	A7C77MW18YICp5JRF8RmqMqA6TjE/aXOvCuwyZKbhmHTjuls39qLVzsht1Yu6pKQ8HOXwiC7sVm
	j+sFUpaJwHy/G7GXE+FgKqkiWzSw7cmn0tKDEv3q1OUV8j1DK4n3xdDPYwMekxANTpAZJlKRxfg
	mPddFrxuaJgrrGvt5taRm71BEPwhY175xIlkkTcI9nNoPdFwxEYS9zj3FisCB5Af/6hl8010a7X
	EUSNDfmuBj8QM7emLuRi8CW0ZjzEnMagmpmLFHh6O0SYK4BIjAt6hmqosAhwQQLyOD6RslA8j7P
	U9Vdmm3kCoNlB+99tXZgVrPnAzCChwVRBMY3+BGhb2VLPe7RFYPtDn9fWcyWpLDVX1KGm0ntE5H
	HWGqHuDfTPlXLgmT72G5ilNgieAAqopS8adYD5HjIoR9KqIw5r3owgil5Xf8FtRO9vZ9loomeEG
	34KgZiFGTdZkaBGhZCkeyVjP
X-Received: by 2002:a05:600c:1f95:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bbeb8f8b57mr101930845e9.27.1796480708577;
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Sat,  5 Dec 2026 15:24:10 +0100
Message-ID: <20261205142411.164484-12-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index d62b1cafea84..d237465153ac 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

