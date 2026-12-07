Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687544;
	b=EYhY65LALNEcDjBpJLF9m0T6UwPqndN7mpbkD4a40cTU8Ro0DVR0H3LwW42hI8uTvimO
	 GngCAnLAp0vkL6KSEkVnvLL6FSum5USMlr7O1aU8Kf4CGuoIWmFcUTIUJkk8vVhvIltMf
	 MhJQQbo14FGdt52xAotzpx5YD/HuB/GuGisRXtkRrtQBwdI7k4EaN0+PJR2YR8OTr5x/W
	 mGPr6ProIX9JpctSQ3R4sWDOsPJbSdeyuJj+dn0nKoaWRa9s/ueMinQB4q95loM6q7L86
	 KlVToh0H1/a3BRSLrJK3OX2MvcZGYtQFK/o4XuuSfoARGkc4lMVANKPx4ucSReZ0Gmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=aldzpdkzqOAcvfeSAdEEXOsAjOdrDEKDvEK6QrYDO4jEH9E3ico96fosqt3Yqw7QSnJ3
	 yZXaUbWSlCKVUjuf87xiT1zZxa3qmvejJ2JRSdno7UMoAnGJquTZX7VXwmIjP9uXbBgB0
	 WlHjiALrRBbKorR5LcU+3CC9Yapcx5Q06Y0R/jyX1SLbUJ35IBFTsb+pPXcH+Gia5ED/O
	 foyzPpILD2GHD97OC7O3A1Qai94GxJMe0ztcEUG8pX5Qbqr5g01Ed1Or8xsD/JFTL6u/L
	 J59/i+PONoG97KuEST9vTMXnKEVCMpURkdlljl/dg4h+EYsnqXelAwB1hh9ce/Dkp4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A89D606A33A
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A89D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso33105775e9.1
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=J7Wr8ElsyTMQxHDpOw09yoruoi0/qmWRuxHzEOLogq8+1ZSZwz2fmwt2ez109a7Wa8
         aPM5MWsLv264zs+981uROcbULp4/vcGhoEy3Mle87//Fald7XoTSP7EhOuqUzZOlH6TT
         mPPdx2iqivJtDDocQO6eGdmSGT9I1YDKSxADUK0Nd9v/sIgEX2VvB5k1K3z3Ih2nBFZP
         1KIrxrATKOGV/FT0UcWFOVoC6J5MLdfnp3z+bUd6ICZ4MbSSO9JN4TwoTsoc6xFczguD
         rmtyTlksVU+yzdRHDy5zM/LuMa7JfOaX/g9385AtUbx8KyT+z5TwufEJwznc/CiFH+QD
         w3eQ==
X-Forwarded-Encrypted: i=1; AL+hErFhwm+mUkU2MS2zzGP0RvEhP0Uk5sGmEF2oDe8TzcVEDAwL39lUtirbVKqsvBh8be50D9buiH65fGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bz8/P0Qgs8wfw71xs48VCPQAOyvvQNNj5RJ0giEAbtROu3ERl
	ikzduV4m8iVM9MBujLWO3I9aRtzmtTxHclAvS1xnnqGeploajXl0s77Y
X-Gm-Gg: AZFdTZcS6fpfmrkIhw08VWksZ07z9p/tJJaZyAQeTJRvMMlPAOq1zf4Zvp7kjRUAUWk
	5bJhErGDiyhkL16wU6jpSubEOjsDQ3PxzJSHTLGuQGpPyl1mTYLbIf7qTBE3dWmlyy+R9XQhSie
	m7Ro48pm3Dv8iEM0YbEK0+LrbDSAkngecW8HMkir6ilfNzVcVQSFRrQbta6wgRXPddsE78EBKCC
	twf088dgWJyIPf7UqVQM0GrI6wa6VO1BuAHcG4F8uXIVb4+DO70xRlHo+CuNuWH5ieWVw59GugJ
	bUjHByLkeKN9XesZdU4xN1yn4ksIjjADcb7nL4/fPLCiI7BGMT08B0fU64gecQcVA0B4vUO/Bdk
	r1D3xGrQAiaC56qCyoQ5BRT3aSZ0dFM9Z/UrLPVEduqRZy04+6s9/vRETlXoCLqfwl7XhgCAucD
	RWDbddpitF+/NByrE6W9aXHrnxdXnLQ49LX8FctccjrO1HoMeTVTDLiL2Cxpzjntp0XVoCu8IuQ
	HEAtZylqOqI5UKmyNhzSdhrnBoiM7gNMiyfdk0dzhQAp/Nwdd95bq/J3u4/CQD2AE6mRp9IuPZC
	K1O8WgG5rvnQKr7dqvsKwBDt
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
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

