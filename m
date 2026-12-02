Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248487;
	b=tTsZnbbTzROwFAxr/pBBhA1I+vXrkJk+uCdULds+BkfKjvWTv9aEyc+EIijtMBVU7+AP
	 5j/QzHlHk8yZFVJVOi3C+bxCyWd9tL8nqaWrqE1n04f4iyAXm6P2TGyMF69uXMVT2SNQD
	 OhLtC3oo3YRv9G2K0GrL5u8tZBqdeTezPiqgERfB4iXivxv0mQ3TSVqV4RdDstyIFVdQ3
	 VbbRVBMQFiJiSdiaahdfveqTfDSSQuggp+Z3a1qqjk0gIk/RrFDWUvnbhr3aEXu3vOjrb
	 U3q1OJhndIrwTILqhhcQoOQUDdOx2b0YH9+83s8b04oXzAjwtuSABS3AoVVW59TOoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
	b=uVBJXGQfJ9Qh8XQMQqZa2xyKryQCc6olsN/8aHyBjfzMlko9w/5qoCJ1sNCb2Hli5R+y
	 C3Vm8gZcddk4XShEXC9l7bgJsCs7HcrSJosV4ulx7bzZcMfxP9DgfLBVOUFWWVqkoOtvR
	 DPn3FitVAq41IXtRX6fBNY9R+hV2KqOL3RnIwCyjQHwS0vrGgN04B9R9MaHg1N5uALlxA
	 k6rpWKdq3kec1ZWW99rCBuprd88dt+edpPor4X//x6GHJHtD9OEcn16jccdwJneGcRoYW
	 RskSQ+0KVAkeEX/hr2OW3EqJbitMtcjnzDPCq8DFAYv2RkSTcMMH6DhReag/l8N2/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucRwbNn2;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32059606A690
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32059606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucRwbNn2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2645606f8f.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248485; x=1796853285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
        b=ucRwbNn2DLTVosVZb5Lt6JTAX6MqUSysT1QPF5018MNA8PMoHR9SD+emr2z6QeMX0G
         yeico/BIfuogyb1AxZEMTE4HKWaSYRGnPH2R1prXhqBoC/lZIuc3hKh+FXQoyHIquSLW
         GO9h77iEfnD3KvRz1FSc45D6qtkinrbSna7Sj8TO+qeUI2BGPSIBiy8zNNy6Y5a+NIzM
         97rlbquBqDQhCbByITYkCNlywhHC6PuKoS6rhE/WgWU2emAMDU417StQdJX00A1dVMgT
         SYWPAawUdYp+p66W63VzMGzsxVULkL2d0PAn8RvuaOeZ/ffPeT5UzElMWvY5N1yuSvxn
         7KXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248485; x=1796853285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
        b=W343WOUw+QJSwksHws89dwlENLdFAfaiZSjNWG4v2HQ/U5oJr19RWx/XWoRw6ucWfN
         t8EsQT++eEPUDqCQzgK1Q037I6ZS14pjig6W1wo3pduB05+oQANG7PURIHB5cydZc+lB
         6hzDdVRruB6YkhHJtl0uolotPXJWSZfZbD2tUkCXx0Jitm+YpFXbSZNBe0WE/aE6MOrP
         Uyjn/Z3CvZt7yrkLxpiU09G9HM+twYYxKeZpd0MdRyEquPz++7Mr8WlWSklAflRmLtEP
         A6846vanCAZ1LiGzCpU0ZVNMGjj9UKTBzt42PAFIUtnlOpiGsGiPRp6CDYUbGAwZurKB
         Vg4A==
X-Forwarded-Encrypted: i=1; AL+hErHmuuyxT4g1vR0BcmB+njukqDBhmyyjrerZRnfYNpJLAgw/NkFqMXibAzu3+bsgdWEgh3P0yr9i3Hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FcJZC3wzD7kUmFHufOQxR8IUVAbeMVuI65/tfIYwIeFRs7Fge
	4axeluz+vMaA0XQFqre4hOpT1WJh4PPz1k+AuA+awEkpk688dYJA5KCb
X-Gm-Gg: AZFdTZf+DwTqLtU2zN6ByBtxRfzVYqJRIHaI6TKhjheEc2HSUia5rDAhBIYFe/o6fYk
	ifc4MxReEEskL9o6f4D2jK3gU5Nlh8125PLr2PG8F1T89sWZuslWOiQIPhz8MwWoRpzYVSA8D8I
	PIZuhoB5J2hEcLAcqWdiR3JqSkZ/WLNNX4VxGQhOaT/OcFgn/6+oxwk+tW3eTq0SSolCGD1YRnm
	6SAlzyRw2eJXDzWVsTqHIabeJ2sr3BCzfGH7sRnJioyGKVQdhVGuvqSmMCCV2O4cCwQwz2GUMLO
	VaR3FsaPWhUZeWV7FWoI3KFgDnUeiS+BuQnrXwnq3P5xX48txM9MF+tSg1dKWv8/Zzn0WlhMLwA
	baxIGpwWdursf4AYKb7khjwomc7m1/8KzDCb5IDMYVEKF6d8Dz2DtO7YnkzakJkEMpT/NTb55BX
	hrlbBvW7LLLrncT9RDsRLwNJaSU7n8SQvKbWZWoF1vyzJ9i9uvT8TqKOQnRerB/UJO8umMaW0SF
	9kQNUMq9imqZCYe+CG2Vjf9/Xe0ontq8W7dTBpZEDEao/WK2EIymndrXGJ8wQXqYWm+1cPuYNCc
	jFnZZkhAFTdEznYi0izjLQqIW2ENCt7c6SqZTe+Ebly7Jw==
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bb88800020mr878597335e9.7.1796248484648;
        Wed, 02 Dec 2026 13:54:44 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:44 -0800 (PST)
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
Subject: [PATCH v4 2/7] fs: rename FS_XFLAGS_MASK and shorten other internal macro names
Date: Wed,  2 Dec 2026 22:54:22 +0100
Message-ID: <20261202215427.798262-3-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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

Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and add an explanatory comment
for it so it's clearer which xflags it includes.

Make the internal xflags collection macros' names shorter so the code
that uses them can be cleaner and more readable.

Don't touch the names of the actual xflags macros as those are exposed
to userspace so they can't be easily changed.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 14 +++++++-------
 fs/overlayfs/copy_up.c   |  2 +-
 fs/overlayfs/inode.c     |  2 +-
 include/linux/fileattr.h | 19 ++++++++++---------
 4 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0f2975c9b7bc..226ee34fde2d 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(fattr, 0, sizeof(struct file_attr));
 	fattr->fa_xflags = fa->fsx_xflags & mask;
@@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(&xfa, 0, sizeof(xfa));
 	xfa.fsx_xflags = fa->fsx_xflags & mask;
@@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FS_XFLAGS_MASK;
+	__u64 mask = FSX_FSXATTR_MASK;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = fattr->fa_extsize;
 	fa->fsx_projid = fattr->fa_projid;
 	fa->fsx_cowextsize = fattr->fa_cowextsize;
@@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 				  struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	if (copy_from_user(&xfa, ufa, sizeof(xfa)))
 		return -EFAULT;
@@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	if (xfa.fsx_xflags & ~mask)
 		return -EOPNOTSUPP;
 
-	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = xfa.fsx_extsize;
 	fa->fsx_nextents = xfa.fsx_nextents;
 	fa->fsx_projid = xfa.fsx_projid;
@@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	/* initialize missing bits from old_ma */
 	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
 		fa->fsx_extsize = old_ma.fsx_extsize;
 		fa->fsx_nextents = old_ma.fsx_nextents;
 		fa->fsx_projid = old_ma.fsx_projid;
diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..20f369863faf 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, const struct path *old,
 	newfa.flags &= ~OVL_COPY_FS_FLAGS_MASK;
 	newfa.flags |= (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
 
-	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
 	newfa.fsx_xflags &= ~OVL_COPY_FSX_FLAGS_MASK;
 	newfa.fsx_xflags |= (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK);
 
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..92df4f5c071e 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kattr *fa)
 {
 	BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
-	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
 
 	if (inode->i_flags & S_APPEND) {
 		fa->flags |= FS_APPEND_FL;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 09e32b84e02a..c26f70aaa3b8 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -9,31 +9,32 @@
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
 	 FS_PROJINHERIT_FL | FS_VERITY_FL)
 
-#define FS_XFLAG_COMMON \
+#define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
 	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
 
 /* Read-only inode flags */
-#define FS_XFLAG_RDONLY_MASK \
+#define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
 	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
 
 /* Flags to indicate valid value of fsx_ fields */
-#define FS_XFLAG_VALUES_MASK \
+#define FSX_VALUES_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
 
 /* Flags for directories */
-#define FS_XFLAG_DIRONLY_MASK \
+#define FSX_DIRONLY_MASK \
 	(FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT)
 
 /* Misc settable flags */
-#define FS_XFLAG_MISC_MASK \
+#define FSX_MISC_MASK \
 	(FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
 
-#define FS_XFLAGS_MASK \
-	(FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | \
-	 FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
+/* xflags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+#define FSX_FSXATTR_MASK \
+	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
+	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
@@ -69,7 +70,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
 	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize != 0 ||
+		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
 		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
 }
 
-- 
2.56.0

