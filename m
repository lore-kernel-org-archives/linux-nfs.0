Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=NMxhw/gFxOCQyrNq9lpRrS72rn6kJQR65ESuSBxeLW3EDqncyn062NtKdNXs8XE/8bDd
	 Zwl3bJyqpu1tkv5gInqUGLNhYiMW3w4/ntYaWAzIx0pIDc06AeQUJYiTs8UQHmn1678F1
	 dpFhjJFSlvG/pk71ey433Qo+EQrTT03mLYqBdkuDeeTczf9Zv/8gWyVCaEyLwfYATiOPB
	 ccMnf83ghar+Ppx6rBUlW2OPsALe3fOK0jM+sWie46PfVTPuSclEO9f2qLzNEr/TSWF8i
	 7TQ7J+/EhbvVanzT4W1ULhdzdUJAcJoCGnl0dVrJ0BFl/10B++m+twn+t+RB91VsQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=ek+r3d/QdNvdMRfvFCUm1zNBndFkmGy1vTWUJHhGPrx26tTj0ZEntVLPCjU57QPc/h+Y
	 UeCW5PnrA7HIuyCWbIDBgsFkd9vPR6AIfD9rKMEaeUS7OQb/KB4Ax8dTBSgO5h4SZoXAW
	 ff0M9UgayBaO5NGbeuF49scMVfjUJcqaS+GHmVJoU++RXenTiuDlWVXq400j5oO5EfMwc
	 yp7iuCIADzmZlxvFo0hrPd8rfU598pNeiPjL1Gh+7YON01NEOF73q3fxbXUTIMemT1KYe
	 u/KEywRhMsqg0K0Nd10+SrE1HIyfXypfJQg0BQpPg92BL4c8YDyjlnxsIQpc0G4FDvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D32606A690
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D32606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so8380253f8f.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=2G/H+rBbUPxz1FZ4fZsvWtgixMxsDGXto/12pQpnhyr6ovSjAUUBiTqqif7fwZvtr7
         UND0+lUvqbJN6uFSo+JEogeRp+4fpFUqpR5Ghb0jVmWfsBCWyi2vhHNHFduJYUSADhvz
         REuih493ItqOmw8k9FtvaqlR8PvqDNxwxX/1UUxGl4lWZ0xrQKV3IKGVyFq9umahsLns
         PoabuJ+wBpQ0Vz6nSdHlSQm/j5nNuf2i3iXl5D/5WQDvONBweu4g1yZygfzO7Ip7Pztj
         P/xKgPSHYt/1yp3EIL91CGifhvKlDlZe2mQ5kprSZI33jxLgbhe2psrz+gAu3Ye+M/pZ
         d8gw==
X-Forwarded-Encrypted: i=1; AL+hErFff+VgS5lQQhW4LK9JNTGVqqs1OPn82/L6DsB3yzIun8IQO6kO2xEuheo8o6A7KFE4Z50x3Z2dW28=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ud8Ge74mbvyXPJUUoSkANw99xXDE+iJxcAwCsFODgK0gznMkf
	7W+0Y3u9LeyYbX9vzbLebhF1LUF1Zj1iMU1QOx8M93ViLKvvxZtJtmY1
X-Gm-Gg: AZFdTZfeQ4UCh2WSZWxgN5o7FjiUpGWNHRTUhv5yG+NMGJqJceSyz/y/96lL42ReTn7
	2RymvrmDUuznKph0zQ84Ljhhn5ZqHo8lZC5/hTsvwIpuh+jkyWzJiF9+fa1eQ1AO+bKgtdYyXoJ
	OYNex0IT+02ouxK+5a0apE5kggvbYJK+x8xcbRD12lhXSXachbloKNY4sAwR4TbYrG9BfNFzREj
	ZNuN1yA43j9NPHHY7kUmvul44mVj/8wyn/dK3dTWtKtAFj6qwUJmzMyfUQwAKulj+pvYoll2YXX
	eBAy0DNOgO5Xa7uZphar1DMEFu8mtq2sIEFx37TEe+pQxeYg0K7gpy96AIR/uAQU4gL5taC0PS9
	kgd5jPonTr26ac9ryHP5T4JmNJD8dZOKAdDx8yY0OpOOgZ3BCAlYeAtEjIw+PL8sO5LGw36B38A
	sgWiFe8/GyrYdIAYCepk1+5gPlmCk00yHvRbpJqIfOIA1WJ/SE0IYqIgIh4L1giHSuPe7rLW4co
	xfbhkhY6jYtAZAmKudE7hcpEqnDhj2uBP4NpB9cluWL1sNZ+oZ9GaFXOQbttwhoKSCeXP0CeA33
	WLn4sOILymTorfv6rUfYCDQv
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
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
2.56.0

