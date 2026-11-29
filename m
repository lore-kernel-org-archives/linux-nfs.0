Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=xvM3tCL8uqep9B1xqqRhyYDVRSNiz46OKiRIrWLJRKe+ZwwDmzIRGB7uer/t/7h0WPiu
	 +JgSZVEeeiHL230JOJ75Nyi4iCs1fYA7utQlCDHyT7wE3SKhVReZwjlK2n8WxrtmkMZO4
	 xMpO/Nnttx7z/28lCaDpQgGFDmLAgLpt9K0+RQb+dcJHess2iZbJJvn/UJ6hNNDvrjrQK
	 ZOXkWz9vTMTcOkmHVDf0Fe+S1qi3UziKeqRLyUPRslRNAelnn8Een++aW9+1LP2GufBTk
	 /yekiT/ygqG7GTs5GAYDD0+bcZ52TiSe+nyPG3v05mJfii3jf2woIYXOZcu7KVFFCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=szf9hcfqwg01LQGHx/4ZXAiozFmYZth7Mp+96LhjJLSWXdd0486wwpD+NKgL8klwNR0l
	 zcB8gelRpOeJqbgFLnPCBgGZwlN+oxWdp5j+1fpM+8TdtClSWu1BLRog/sda6mwR5tghC
	 XDLjB//icBk5pgezN4c0ckXc82iYJhmwX6Xxfzn+fZgjlVJy88nwsIKflb3katz1PtslZ
	 PKi8YY0YRJV8f2MS1l2ViaPq4dor58xMVOc7+BbjtWQcx0cy+WtquEW2e3Q+MnRDjbF+4
	 +PMKssUddZSZRyIWurdNMuDig3EYJ9uSLIEvEsFqBqvQAoQY55GZ2iTnhF+MeJaupyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF046606A689
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF046606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so64286375e9.2
        for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=UZVHLYcUiymmeIBW4DCl4bNJCWFgCKd62+yzsbbyqzgQUtBXcZsEbz7E36uWLLvKKZ
         gocd4zYWk+2lLMRNNHKQEaSwRq+I2mMV45DZMnZNTDK1eSKnF8X/1D+vsrjmlWhCca1/
         cpqXmb7jAhsh2zXU49LpBvLSeRA4r9OyvHyBH+QAv6Y5/6HUj6X27Eee/VdflEow7AYN
         e28VMqn98EJStOR+Cp1WWGVCqyJx53j7fqPvtWNxbGvvxPCENT2k6QrSMRjZCZ1gwo7U
         OAqwZdsQgzTNhA6+koQe84IGf1YBy9VZCsx2w27Z3SS7r/yoSVI1TgqXo17KMgLGJTnW
         RnaA==
X-Forwarded-Encrypted: i=1; AL+hErHN+0l252kMcSbE3dz0kgNSp2xueacv9Tk8hURgR57xTCKUGnPDbjPKuAopEGdMvPHoLu9icPlCFpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IYDPgtUURpWlM2d6WgivJMO8imzE5429ISro+LT2rjnp9uP1n
	NR3KsW9nISiymL330ZVYcbetFnkeD3smrGTH6/XafCDAgQ7/BFu2LzUm
X-Gm-Gg: AZFdTZeJDj55BA1BI08EqMiX/aE1g+xYBf0Fgo8I86+2f87dl6wWFO7bVs+B4WDIG/j
	7LBVnv3sOthPgEVUxI/bZPGv7OYYtK4aFhwn07LiEXrTmLhx1Qgf61ioUXuCcJYAaB+GS5caEnK
	HWeXWLoxYdaOPsVjc4XIcCDbFZsLProjgiKAbhbU4henAScXWGb9E8K+L0ZhwY9PmKY/WsOVHzA
	Bz0HllOTl+OgaNHJxe4T9koO3pBeWuaDmGDZT8gJ5A6tf1yrG/x4tXX4j1W8dq51lgwYoaEyPon
	ZPkW5MJr8eHe2Yv+MaG4IReVx1FVtg0RdMNS4TIr2nmuxb4TZ9LCsPb6RmB+fCODMaaKXb1NW2x
	UrxJnhR5kO+Xvtr9Rqi9krUuc88jNpjjyhoxudmi6DN+ckEyTRwHLUpqfEU7wi7cUwQtYrqyt3N
	WL9p0pPID3AwpO5j8tR6iNn2DvK+yAE17qQAPQxllacpQ/5BE6EAi45XR4ye1kw6M8UIP9tx61T
	d3eW7zN8DNZccdc8gD37cVVurad2z62ibLJ4VWLReiK3wnpaOmB8NLOpbKu8s269hu+g6MBr1sx
	VXXFL6vBmEIzOatmkIvSNjOrvwxyyPR8pP+XucfSzH6bnw==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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

