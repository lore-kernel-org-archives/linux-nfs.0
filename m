Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751987;
	b=El2fp+fAGop9lhvjMMHenEsy0zlQUoAyt4AUILknAZzu1UyheaHL8I3U7wWBG2oieVKK
	 61HPMRauj6uuv1OTfg7hWVWB7lgfdOTMO6alfGKdYpvoCW4l9lvI3tYj8y/HKQE9dad1P
	 iTRI8KHQYEX7N+oFYqjL3o4pvqDJdW7jUBe4Wn1SCjMB9mbkwHlQWoRfmWnxQ0sewhYBG
	 dpKIZ4Jb1PGD/9+3Nd2BdhCI1as+SN5xWXaEsxYE2GSAfycC0aGDftbZn6K8LJwCmh4wi
	 k6PsSOuHUm8w1ROjeYWJ3Mn6uMOdqnOJfNSguo+D6JUFYeKV8Mtu0dYPlrwy52M3vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
	b=hztAryTUI7jduw2TY5hKptNfWa5sEXROCskzZM3Jxu/pVAAyBfBF8o6GnTsy2tvqbS8u
	 0ckXan6/0DmjGpuE1gDt64DjhHGiyWryad6ZGcEBJwk6Y1HpkhJcDtWPLtv1D5iOGJKh4
	 LP1za1VqOfga3w0kBfqoJy/fZ/OW2Re3q1mKXMrkLyLo8Ok6wNSFEMbAu2xAvvJlYDw3o
	 AP28t4JS5RJIOEZ43J3N8JK7Wbyt7xxGa3ASuo3SUd/r5KLpFc5iXmT0uNmz+eieo+pKw
	 /+k7NIBdBgDeLI+fdu6w9Qkjit+b9fCDTsBlP7C1nIKYRfFojE03RMwAnw22X5UfL0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFzjhGRe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F56960A2617
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F56960A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFzjhGRe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so65535e9.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751986; x=1797356786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=KFzjhGReK6L8KlrEtimu3vXKUNfeb6UvyIOkYvcVh3gwOsDGyeAlxuv2WbQQbLjiv8
         7Owzflyery5TVYSOSqziBWLttRGcAJ80SbOsgtRL9X+PnR0Mf37FVJaxSdLLTZzXVLiK
         /nJVqEdfJzVuPXkJhOIRRfa0qxFcoG9bwBTa9f54KgqrOiy0z50MB29VJ2bx/RaEp5DI
         G4h5laJQvgYQZhA9+H2ZtS9fw8LhwUEm+W0FBxdDuxGkkOCDIxriPmh2SOQnCPFFvOLV
         e1BA0RXYXN/Z9C+/Z87mwyyKFhtg6WYAdwLyccbOZX2bgM44CrCZl3GCkqe7F3sgY/W3
         B0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751986; x=1797356786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=PIsIeZIeH06B1aZ1lLEiyzeYiPo+UzjJok1nnMr+l1bdOpVfL7KmU5tDAwm9EREqfY
         E9Xy23XLyb+b90i/ofHpWKYOUwmhh2yg/XU+h4kPaYeFNncL6GH/6AkPXz5BWlTU6hvI
         kiwlwqCV3uvCb27MxQS5lZPnvl9uEoRD4lX5QLrMuZlPCRIJ77ifzEcXhA03gDu1Wi6Z
         64xQMS8vM95XUx0sg7tsdm+Kg65r4uK6oDDgDkKwJm8q0i4yD0jRJn0PrDgErnqf0sbx
         tLy+gIN1Rf4ex7bYdSBGFcjaEwBcQiL60dVpcdLN4aSqCCUFjRqD60O2JqCpkUcgmaxC
         w0qw==
X-Forwarded-Encrypted: i=1; AL+hErHtojVzJXM5eAcDB8uPzQhXkpCey39PL1lUT1QdwJHQcAlNwAOnYRY5Z3kzLDFdyF170GHRnTuEizM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tyNvdzJntEavYQ7eiI7io5rPvMvFNOI9uEJvD02B+kz8V3d5e
	6Uy+EJC2Ee0H2o/ari0Ced7z/G1p7JormYriDCQ83s1BP8uugvwZJx+z
X-Gm-Gg: AZFdTZfkBRsf9MJtcdNPYobqOZ2SdNI1lx1qTxR5vIcGFpKlIKUcSAVeo+bXOgeJpe2
	vAgyL6r6TJzHQV3w9x0pQ6x97rEc/StsC01dn3fhWkGi40BPcUsEc6tyLuOb2LX1iP55M05CxJu
	TF94rBYyNeIDDGjlN2iyjpOhsmdkeOin4U8eXCqyZ+JVpHX0N0rfWLE6qh/OUESZ1VNS9f56I4N
	aX32TTw55l2V11yKQUC1zpkF9HH7gCO6cknHiQv2zDLI1wMdmYqzSnhuLVcBlynkU4AigQmGAId
	vAdppe3mkiUpB3sFstUWU0dLiK6XLFHgYULGfVcko0av+0DehhbiTiK5P5CKN70nTOfgOEydAmM
	aAuzoKJH/QQhEuVXqRDoT20m5Ho9P4eA1GpYHVJBSOtce9izQZUxSxB6s93qJ68h6avmTfCZvTF
	piPG0O/4KUWLdfQI0HFV1m9lWQyMalLAKO6tkj/v9UG4zrgYaUo9giUuMuqkFwxyFHBh/1AcTAh
	9l+tOVwBlBUifS8AdSi7flkpBgHjixKm5czEKkOGMytyjeV+mN00VHmzZVrQ05HoIO/xW3n9CqD
	Af+N/zyxl982fwx+qP1p75E5rw==
X-Received: by 2002:a05:600c:3544:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bc0ed5a9bcmr876625e9.29.1796751985587;
        Tue, 08 Dec 2026 09:46:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:25 -0800 (PST)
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
Subject: [PATCH v7 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Tue,  8 Dec 2026 18:45:55 +0100
Message-ID: <20261208174557.468649-11-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Add macros for NTFS specific RW and RO xflags.

Add fileattr_fsx_ok() helper to let filesystems that support xflags
check for unsupported xflags and value fields being passed.
Use it also in fileattr_has_fsx() and update its comment to say by whom
it should be used.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- use fileattr_fsx_ok() in fileattr_has_fsx() and add comment on who
  should use it.

 fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
 include/linux/fileattr.h | 37 ++++++++++++++++++++++++++++---
 2 files changed, 60 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 7882e256133e..68e66e7912ca 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
 	return 0;
 }
 
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
+
 /*
  * ntfs_fileattr_get - inode_operations::fileattr_get
  * @dentry: dentry to report the flags of
@@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = NTFS_RW_XFLAGS;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
+		readonly |= FS_XFLAG_ENCRYPT;
 	if (fa->flags_valid &&
-	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
+	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 3c5727fe45ba..c57b0482fb07 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -101,18 +101,49 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa
 void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
 void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 
+/**
+ * fileattr_fsx_ok - check if fileattr flags and values are supported
+ * @fa:		pointer to the input request
+ * @supported:	bitmask of supported FS_XFLAG_* xflags
+ *
+ * Used in ->fileattr_set() by filesystems that support setting xflags but do
+ * not support masks.
+ *
+ * Return: false if @fa contains xflags not present in @supported or if any
+ * value field is non-zero while its xflag is not in @supported, true
+ * otherwise.
+ */
+static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
+				   const u32 supported)
+{
+	if (fa->fsx_xflags & ~supported)
+		return false;
+
+	if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
+		return false;
+
+	if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
+		return false;
+
+	if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
+		return false;
+
+	return true;
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
  *
+ * Used in ->fileattr_set() by filesystems that support setting FS_*_FL flags
+ * but only FSX_COMMON xflags.
+ *
  * Return: true if any attributes are present that are not represented in
  * ->flags.
  */
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
-	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
-		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
+	return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
 }
 
 int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa);
-- 
2.56.1.dirty

