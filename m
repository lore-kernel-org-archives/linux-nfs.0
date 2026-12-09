Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=QA8pi9Ax+ukKwbky32R2yCazt4Ui3f5B8zNVa53PJJhvSh9aMENCiYHwsooee5Nqn9n7
	 h+p1CU8kwgNl8yrPWObY7uc6J61rOdy1EXfj9CXGdE+Bgn3KHly7BDDFVZ8dOhmCkvwd9
	 J/XbdUntzOyK4Qvxveby6TKQ9T3yNJfPkgASNUR04Tg2PgDrNK+b0wo3EOCHddXWU6wEk
	 02wl+rafzy52++M/sO3Kvl2KC+VOHb+yEzEBE0QSSyYtoTkfQJLVghKH/vq9rpjrm0xVw
	 /0JYYKd31efbTiMb7Mh0iAXdqv2HNGMVqLLR0ZqVYkKNRywYRQD8FuyXlhZiAW9OmQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=jzjurw5w3HbIxFJQsqAg1kAiF8hnl+bExxsEKA31GFOwsvRAV/pytyxONN8HpDexR3YH
	 FtOGqrf8O3hBq91JH5mPJ7Td9zQCGNynnVikfx+5gv6XNQROEG1QCh2UW72pWvtdNlutF
	 JIg545oJPt0KQCOLu0o2bSePPxzLGD2tWd5SlN+Vw/Eetni7xalM1qIlN4jm2qo3OQAWJ
	 LXdp8uufOtdJgyFtQu+6BQxhxT3YjLlw09+bO7X3VAZ/HY6jgh2KcezXVaLxx3YSmekHP
	 5v29PBoNUkqR2o7H69m1dHURodUyjOIKR8y3DB2F9g3l7ax7EV+AnlVAnio0GPAa1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7L9MKCh;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E0B606A6B0
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E0B606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7L9MKCh
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo830157f8f.0
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827205; x=1797432005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=x7L9MKChQhi7dDQJKk+JuWxRiwM7WH/VG0+vRAIB8YLOEyvB/1S80ibtrnue0g88Qm
         Be3wYb2eawXYMJdFz6Smq/87jn7+CuwwwSiWXPRDNMQRe+KnPuPpqY+NAWcFeXg3E583
         pz5+OrWRJTCNe2tQrqVieHno5z2b7MPapj/OObs7Hfwdlr2oLuHc8Xei1AIMRZ8TunHg
         RF+EV00JTGynMvgnZsTYOcIN7q5RwO/4WW0L0iZ0fEobQ3w9ao9y7PBGqto2HKPVMGwP
         C3Lrumt3DlJX6Tq439iO682i2RXXMYCL6nrTMowpmrSzuFeTn+miL+J47FsA9DzbXBL1
         GnHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827205; x=1797432005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=bbLzUsFRv5qFAe7DmwE89RZdMhydTVN7KKOdJTkFTL7De+0JFBeqGeLLMa6zeMyrMz
         +x1oFbK69YmckfyIOuk6a/wrJYgmzlnCF3X4Qx3zCVb/Yucd0bOJaYa1Xabj0k6DhSq/
         UyoDCRh5SdMG+deTsOcNkweWwPavy09OPTYIYlzZ5LEGc/VGF9HDUUiWHVIf9AuHA+G6
         vKRlZSamnd8ww8a3mWspbGC1vXUpsjoZHPgoj2o0V+qmKAfM/oyJR0hLH7TtPIwnQFYX
         AbJQ9W5anpyMy7ggVT9FyshyOCmKaxhwgDw2sD9IJf02G4AZnlwlJLdSCZmf5t8yq10e
         12Og==
X-Forwarded-Encrypted: i=1; AL+hErEMBRPy+pSrErAAa0cv14Q82wOHtdrnDJQw4n7r7ZBt4kIz/OMvhszLv6DXQZwgIfzaGmlgD58/aMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEspeLrVCD9d7NXMHNjAlo8Lp+Hyy7n/n2YWWoDLqy75DGLP9en
	Q/zV+/o3c3S2BxDWtu+w41slyKkvC5/WMNl2DSnvkcWSUzk61pQtqI3L
X-Gm-Gg: AZFdTZdeKrM/9pxxxUZzliVT0iCPzKAvnsFqH9KdXAJwuGUaG7b11oOhtr5SAgAN26u
	vYAwoeAhaRAXJj1Q4AoC5D2albk4Khnha23RHeGqNJMkv6lLTcrwabxB6UoGvUWinnvGzIJlz2z
	1NqjdQu4FhzhLTc+djSiucnKagcq2dPoUGKmA703yAvEKl/xsYw6xtmpu/+rUM9c9yPOgnN6vfM
	ZRv86iX6YKqN0ookugYNFA1zEXINhwrYxGBUbkoOXBFiwRfB7005ePHDTtYX170FVEZdiDQNfZ7
	u+UT3+ZS7zqWp3GPu18Jn0i6Gmf4UZVTyWuwJGEp+9pSrrmkrUtGdVDhaL2re7i1ucq5EpwSg7W
	5nA8YHWymqSvBWSx80DiArvX5MII2Wnte91MdqnqDYSmbSmreNZW6p4/0oqf4XlkG3PwvG2zDXF
	K0H/iN0NJFCjPk2TFYKahp7EExgEgIyS4LWxWDOqNqUAQoU4hezC+d/XKPhLyzvRyMs/73aYlXK
	xkHH8/lrjT1rAq/PeVJH2wRwR9xj2o0WqMK8G+jDt+dyhfTmDLnEQ7z4CifQC7t02yyjeuEXSLS
	wvhFyq6V2dXkM25UmaQwye+s
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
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

