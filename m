Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=JUCKnExEJAtA0jubrzkNR+6mREkacyU79gVCYYEag3VySIE/DStOsOmMIJZRLTAjCafM
	 p0rFE21IuVy1Z34LbJCrCwMcV4EaJWkZzZqxnEBWsmLk46lLVm1kbshe/4vSWuHfiff6D
	 ui5qIYaLDPgq5F+4A3Dpg8s90mrFfeTSA9c7HlqOm4fI8Kld2ayCA4xDawZMMfF4N6VL3
	 zngv3UiRSctkUSHNYY3jEeXcUJlD4trfSnIvSJcwdHiVgwxBVKy9qwYs4TXLf7m8qWoAp
	 i4MvyoXAgB+hpmZ/LCoK8rXUdo+4RBmJ9r5SKpTUqCo1Jf9Gm8bDKmP7FgNZnzj5+wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=VWs9KnE0vBplIvSSzEpzgnY/D4OyQp4qhSCpXyfsAWF00UdLYnj6FPQMu7a1RU7lsNgF
	 pAiGzKQ+B9GIziyo8GEkmv4ZlzhsNvTVZh7JiA3Psj5ysT0rxj+YPfMHcr8VvxcMW4IZA
	 pYiJAiOQLGaxTAioPDeYPExY6g1R10U5iaRtG+xVrYVHPBzbT7ADeuCVdnTUvW5K0hhZ7
	 pxLkaZnGhuXk3qc2skkhDXj6fv1Do4oTIPC8PkXoBmav0t/HNWJK5euJUVGyN2gTd7oNU
	 hnwXDUvb2UryJ1kKZx8sh0YEsHJMOzBgdd1TFihXMcjb6beWwKfd8tLcP7J/92rLfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCEF606A695
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCEF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so62520f8f.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=UlKEf01fmMy768M6cyM5vchn5fhhRKi+/GlJRiwPlFFuTpwAP39b9QrWxqgXByxA66
         +WtEz63q/vIhHcyH9T7gaxN20JnnlwKOkmH2G7Xq0rHyEg1S4Cw6+y1b+2juA6xYCqjy
         PJlJeL92NVDtEZNJlDNMshcLzUyzij/TFjMV4oLODZeRH6e0FFNecmRQKF6shdwuYl/r
         9YAsHFog8+XKYH4wJZzfiBqmX5Qtw2p9xgnbjWVMntKxR5IE7l5LUZqWqY1se9UyXtEd
         XhBmhFEO62DnIMLvspi3q7OYRcWv0IKnJ8TtUdH39jK3i+Ib4y2PvtEN/ZQd9o09JBKo
         HLcQ==
X-Forwarded-Encrypted: i=1; AL+hErEEILGKg61iMSb3VrsHXrJf0x2srhTNN4uoPJ2J5a7bpta7o/mfZ5mDXLwQI0UbCaUkkPQ2f/TEbbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/5QN/ff5aEVJXE2zpsrClG7BC9mquqB7hh+E8NKMj1w3l/7Vb
	BJn53ziyWsBn0q7a0dz/wAlSUNFIDF9iVxa5nzrR+KyvjA62CDG+cmm2
X-Gm-Gg: AZFdTZfcDuPhNSrIHh8iGzBuyKRrwSOl+k6hFffjrunqp4XjiTCK2LqWhgkrbq561lv
	AiECVHCY2R9exyGifNxe8KHagCz+JUvhGEEfKaWq8TVkXxE0TBxmAifoT2zcbd2aehxyOs68+8x
	nPyXhshcEzvpZB56Dk+AQ3xfigQjIpToNQS/ieji3CJh9sQlwFZUz0hsUpRI++cwsA3sH/JDMDo
	TFzTb0oFJ+uh1pTs+JayBpBIjPX4sYxorpLohu7P7CwCZ+PqM/nQiEnHwuCC9Z8Irmj1H43VdX/
	jGbtSEaQLVVIiGmO9xqVczvsy/tnsELNil9lgTFrh5UZt5MuByUjpol+IceXFjKRVJx1f18F9L7
	5ENML3JlrTmAHcC9BdEui966260OthkhwG8rn6+F+Kcm824OcI/1qwJGouJGxb0J8v3ywecwuOr
	RQIiZR/aofemRbJeQ+hN9BCRyJmrEF2zB2HvwUoC03J1MNPG1DB4I+MJEP7cC7ETW861ML8fM7w
	62aqwUchcT0t4Fg874Loq4S3BfzAyxD9Kt6vHI24U2ulEFAr+1OIyEDlU/dEMdoouY9JNM8H0lt
	koWLUNEMwBEGcCQYvBYWwinQ
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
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
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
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

