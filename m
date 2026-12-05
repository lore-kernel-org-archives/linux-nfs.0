Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=qSu1t9J6xKpuF7/MfJnakM2sjqeT86sM/0NW9RPJxw5yIp/jyfa2pJZ+y2u6XgXad+yE
	 rv7pZWjeuGTXHjncRjy7WglXAWnC1rhTU5ZGRsnAneUbAiabi+HJfCYoND7dSOST4GO6t
	 saJaJs6mRBLiz+coaOsi2OIGY6UPvRNUe5J6GplJBQ9nb6KU5jtHabTYE5oPosEksa/JP
	 bTzBTsfBwLFH+25fZ5YuIi2G+WeN4YbNElPJJp6q81hkNsm3LZyoLIp4kQhP+McZ4AeZJ
	 8KSIPKEVDbnXq7UYBqyjrEFa9v7kvdTbY4Opit2UfZ0PHYuCg0dtMk93+w4gSRgvfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=cgdYEBS+Zk6SccU5JW+uacGTdcBE/TvYVK/cgrxgj1LIp5EvR4cJz304kbx7tlI51Q6r
	 WxX7IojMWwUymNK9mg8k/Jq2zavTfENHTIiv5VbMWc7whykiZB6ZBUE5gSb3QTOOPlove
	 5Sq93E15BPzmLWox7rwWu2kiQ/ATpWONNthB7bQcwgJEF8N8lEg7VDyfsTuZNmDjuarA+
	 6WdJnx5H3AvaJHPaqmnGIV9qgmie7w7VkCKy4Ui7eyLKsIK7a0eGDP7GNTcFAZYGCVQ9Y
	 a/RsSI2ANrBcJ0xY7mKdtCEzo/Z3Lacy61GL92lPuavjaeb1UlrfTsB7KK9DYrjVElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2999606A693
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2999606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1133881f8f.2
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=M3/mwaHXSc6oryr+gOoLhvE+bcuz5YGwJ+7Je68xzWioaW4PDgglt5IIj+ynqd/uzG
         O/L+ap+Ke/rJ1Y0/z5cosIEQGE5DjCmTzq6y3mVnI5+yO8n2+FwH6tPRaJib153++5Jm
         6zt+lJKw9oZqA37Yj8bpNmjUez4ShzjIRaTMigQW4mC0jQ4lfF+PVAFACAYOU9Mnb1Xt
         faqGGqlX4Z74mM4feMAIyyUzeTezRnTr7PhWFtMPjZX2Ym9UdpjJIiHualyysOPN+hl8
         ji/gwCiDgmI/OPGE+Nh0qF9jhTKBGuxhTyxsMMrC7mVYPdQGi9jOeTmRCG1SK8/BZUop
         WYaQ==
X-Forwarded-Encrypted: i=1; AL+hErFJPYrQ24Ht734eyGD9gth9g6yqFp6NMRFXGpsRUOSY71be93UCNYMxGhPBTT/N52R1O4M/0P7uS0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Hl2MMm6MMyY/NOXdFU8L/QSIiGPmriP8jk37ZRGfSpvugp35
	ElGR01i5DwLIO9hMxSrzebocm/2BYrLTpKfKnR24b6XMyZ/Iwk5WFpr+
X-Gm-Gg: AZFdTZf2/maL7iHmbauOtp4Y+bw9e2LySNKkhykskHV+E+GDxpFUHLAMv+IGdpk0/P/
	KkcNWJ0mr4J2NI4JnPyJSr7x+z+1itaRjxUAsh1zaV+1REWzo2tt/ZwuBRaN5wMRxJVnAkkwrnB
	IEkKfsfOj3+4NQlzaTTpY9IMc/aPpK3lxTQ0kgSJEandKQV7MX4lOk7wI2gX+mnTSxbEl2P97KF
	wyZV3z21mLDoJOIIljkw7OtyXGwVJFumwlEvyjBmHnA4tQCgUTl2sTeymqf2yaocNoEgmcycHmT
	zQQvT+uGrP9ZX9i0RGVr2vPB35TS5/ukCwzlpA+T+MCa9dDiTWT3g/m/U7XJbQ8V4ZLDWovjVp8
	s8obzKNjZ7IjIf78VAYmb6qwxOvC6yCPxaqHOfm/14DhvqN2bW3I7o+bIp4ib+qt1qbHXpEHcpS
	N2pn+cWYIeYOquJqPcy0fmNcBBZdl7J+fVljnxTr9AED2IMa+hO7mVWfI0y+h43CebbYNnmj7tO
	8bMUm0s9xGbS6vyqAKm2HxWHqF/ECZIAQVmjmbPuWbaN/eifX+ysxq6Uti0DLiNvTqjXQ36zqNo
	PIgq8aFUOFXROe5GY+1NakNY
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

