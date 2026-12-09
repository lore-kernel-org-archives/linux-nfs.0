Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827217;
	b=G75mDFVdAxrtl0dJVilRNIp9iE8WNT42nOxrJ4IAd10TmYqO+8fErzEB/q3pQL4qk2uQ
	 Unj07X/p0IRTLWkNy13bClVIixq4rQJxYe0jCsXlDmMp+jtlKj2qJvhkZdwxvIo0gC14N
	 fMhkFH+sYnkMi8+G+kbqScPL+gU3wxvSbMVJqzgHkPssORORk/p13YM25LqTPRjXlCATw
	 e5BnbVAVSLNTiwr1EZnGPpAL6iK3EzA80a2i+FkAZFlVy7zhZK1iyixY3h4aEqMeMEQFu
	 iGGIdKNzEeV2Ve7sSRcIta8XbgUdFZBcCzU/HPGAhFlTAhr5iB09jehaVO+1UxTKKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
	b=ir7dNFVLEFth7J9qy4c7sxrJbjoJ+dNR1j3LJmxifaReMYbCn2LyTW4+z71lU0CAi/+s
	 tdHLVxvjUqKg1m9Hu1I+XKqapARf7H6Lx4tGiHFz1nMCZvAG2gIjkfOapyPSoiNYKuArk
	 YHWRZzGJFLV96p0xlCE3Tj0YDzitmRWmVhDZzipgwm9k0Suu3wQCoWcM+r2XJ7bGwMg5Z
	 C+NzztYzs/mV68KAKuhZs+vNBkzcvAv6Jpr97yAPK9W0admFdmVQgF72jSM0h3AQ+yJ/G
	 vXfpUz3ADeKLQhZkS0EMZPL1nBou5SpepSOWKKzryqFsVSFGa6F6R9CYMWkLAaAWe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lfj/b6jm";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3F060A6F5E
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3F060A6F5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfj/b6jm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso703727f8f.2
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827214; x=1797432014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=lfj/b6jmWnKMSwOYsiRPSEnejd7Cdtycr9DfrzQUu1cfEQ5q3zpGMn9+p1jRphANQ/
         epkJGwALcZBjGhFwkyOKtZBHOtrS/gjifW/H763wOL6BF61DU8cNkKb51d1Kifk+VuSL
         fVNE8RzzK+rIqwmLAOe8wWpu8fL4cYhVECn0L9FPclHl7t9OOXUQ9IwYTjD9cPgRau7/
         4NIPEVQwWTesG8/fQ5ukX+KBL1nDSpZQjNrzKG1BdJpxtzrXS8oowIptCjysr0Ve2KtI
         BDfA1vP/VwQoU5cPrwrDrIDaETWg+bbBdrvGGBtbOezo7YO8YlzjG1TCOp5Ri5Ba5Z/e
         Gj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827214; x=1797432014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=QY1X5N6jrVrnuKqetnfa838Go2yC8Gb5sXDiQL/+WRUn26FzdwBYavKmyqDIZFjhVZ
         SIJwiEoWA07RlVHX7g5+NGgcrM33LmC9wKawyOdi1mSFeWLkI+FGfq4nKyX6c7+MlOFd
         6HO+YRBzG6sMYl4kdLVTRpIZBwXAVXW1EWPVK1yyJTllg1fwvtXkujBSMLGD7qcUmt2J
         5vzPfj7NA+eLMXUP5ZZmEIEyr3EyNSVtOoLU/f3zdPif3DiCcglOfoYjsjs9oQ7bmZsS
         Q1N5uM9BqAKz/Lj9DNH4ssbEchcUQsd06goV767eOpzCqDfOZuoh3reEKvoWj+QaezGh
         kSSw==
X-Forwarded-Encrypted: i=1; AL+hErGzpfJh6114PxWPcJHqglEvBT3iFLtevxyR30RpRHnRlN/7lr8hIhvgPMPaqDmTo7sH9/tR8+oF5eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq3LMbfuB4EBJgAq57308QA68i9AECeJ6w53hThMqRvrSKWT6x
	zubYUl1jZvzQHRcKs0rZjGMUGDYcTGAbvKMGFVGL2WvOvyXVN/PdYwE5
X-Gm-Gg: AZFdTZep+i2AKV+rDxicsfHS2s29g65IOWPgQX4/oS7GM/Re2rkCObSzwfyJld8HIYA
	EtLuGz/xpln7sM089Nc7SpWjrgsIHVuDAMHS8vSne+Dj718C8LrPo/NuVR1dvmTwncpkNmr+dE9
	4UX0SUAaDu2Lln6MylBnEmhnXZeVlbD1GWNpVy9aTYaVuUNcF03jBStOVpFzjpAlYHR8c0qzw3e
	A3yUngZPS0kFtCPx/F0WcV6ToJGgC8crEI94q5D+B5dXOYki3uR8nUkh+GNgQz5O9uEN3CQ7bjt
	ZxSPO8Zhv+cxtdT/jq6rmRaMDBDd96K8cUJI55u1OhyfPLu3OuHyFJ+CzxsH2WRXEBnW0cmYLbS
	nzFOimVr0SLpnNuAbrc5XE+ThpPU0ayQkkFzpXaSxYMznjqUaPGLN0nsJi1vznM6KkEJsYB715S
	YKkOFUpa1foR1TGKtxv1ESDwd6roJiiUelqy6DE+hjy7sEb4OyNd7cWEslqMz2nC+UIr+VFBJJ8
	HpLkpwJXqApjz6g0bpZB4zgI2ckucACA+yuFHr8QIUlJQSwZhMzTvFSvXYzyWUqWoFK4XOuvXhb
	YmHIO78aGwQtpKP0fiHITLqL
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr5511617f8f.54.1796827214339;
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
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
Subject: [PATCH v8 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Wed,  9 Dec 2026 15:39:46 +0100
Message-ID: <20261209143951.211723-8-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
includes FS_XFLAG_PROJID and unmasked requests don't have it.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- fix regression from v5 that would make masks filesystems clear PROJID
  on converted RMW operations.
- (drop RVB because of this change)

v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 4bbba686ca3d..da149f79e760 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		changed = flags_to_xflags(changed);
 	} else { /* if (fa->fsx_valid) */
 		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
-		changed &= FSX_FSXATTR_SET_MASK;
+		changed &= FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
 	}
 
 	new_xflags = fa->fsx_xflags;
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

