Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480698;
	b=2UizoIxHN9PvSNdjBNBDYOoMkA7Pds3TcR9e7zcrY8egbN0Sdh02ggUCza4MtkfpYi9D
	 fRqKcH/bD3Exg8e536o6zJ+Eq9RJToFOurAuZGT3fGVCfT3m+cjNfSLz5ZU27C/scGEWg
	 S/O0XIuLMdMAoJwQsiSgmTSmBd436TIsQ1QQ5Kl3spxHhsL0IXElJK6IRITgZWNdtWn1O
	 NwA86jpmWkzqcw+qRgllIrGF09phRsVRrf+yf8svdiBfL2X1UyYu+nNjGWNT2pzh8mKnt
	 bl7JeS5ex3orrvHccEozLO76TNtk9+cfq5MiwigIabrFjDTwHj1+qcjT9e0Jvx3S7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
	b=fS0FLQ7blT8SHSDxioQaIbQOqzcgOgzGkDCCSi5mj2PAhN5IQbzoT0u0Mbt7y13nsptX
	 Hf9+J2OBw6MCMw8UNnNked2S3v22CZVYAYxRO+1qiLoALHNGemsyEzDYdW0Pm0Ueqhl7f
	 uI0MpjuMJF8TUySz7+UccdfExO1ZAKYZZUjdClCmhaXsMrF16RgEn2LEAN1z11rAP8FCI
	 2yCln8PqmpGU9fB5by3LhHmQvjL9uEnWl8jI1BbuzEIjCo7qbNweqb3g7+7FwdwJR6Ath
	 BaBQpK5cpnFeTyC1X+3MqpGZjdwjSzh2SCM01ajGRbm8xdLABtx0pm84waTcdSuVsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB83B60A2638
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB83B60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1595997f8f.3
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480696; x=1797085496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=bP3rHRdrNSoAWJXWdYpNEb1fGWuz348S21P9E7gO1C7GazgeSNm6ieBoKEhKkxBknq
         L6eGsoME5fZa+WfmRcKTFSPwi+jWsa+vmpfrQ4VIlMy1rlOEzv8xGIXUbRQcmlomIhAU
         MPfxZgxew5E+3mNo4G3V+U5UlKHBoIETy07OMFt3lbm7H/XX7evG3vK7SfgM8pbffLiB
         5E+YU8rNJx7bCYRF/ITESOHK5KSSru2mO7tii1VvpL+EZKuLJAHEo5OlTa5592NtD7yU
         2+Yz9lNU2X2LmzUtSAVTTpTtlaoXkmDjJneBKYc6Pma0XgmX7sIIHG23zgP+eNbwWpFS
         a8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480696; x=1797085496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=SG3qDxFzx+dfFowL4x/Sn3AozBj88avlMnIIV0Pn7/c6f8NNi0OjD2OnwAb6IDxt54
         YuxbtkDzohKXMTcIe84TN6Fw/8Drah0eieKRHYdjZ9PH2muuNT8SjdKBcOq8tD3XXVJC
         HDa7owah4myaou1SfV7xui4KE2nPOhI9Mq35KY2qtCAtnIa7PviHul01xnvaqjlOeTGj
         fl84uyWXMbNXmbURdjXeqmVJLCQ1pBV2S2c+gfpLkdeJyQVpIMojGvbqAjHgbChwcKRO
         /xhm0xgxiXxVOVfJK+mBi6DIduuO7Q+dtAGQYw2Tjuvy09pXsur20JBUg4ywJc5I5FnD
         oAKg==
X-Forwarded-Encrypted: i=1; AL+hErG1B0/6yyK7sYk2YyAEfSUbFip3lIMju2r6OXSq+bDHki+gEFuyuezQ6LQJqu2MNYUbRS2gr/CeYmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmgvh/zg2OH8s4yyBeyB05RX3+6Q7v4LjIOIIytQ29clMAX2oO
	Qe2FsUZv3J51UmdjXFhLB4fQiRrghxrzG3Mi4M64Xr+oNePsU/fBHhyu
X-Gm-Gg: AZFdTZerOiELT/hlV2Uk04hXflDYGb2FuYv0e62kbypaNI1lsgEaxPr5nNcq3BzsyB/
	H1ZncdM5143193BKU/JfC5L1OSnEdnvMaMkrIyFPxfjfLHfeii4F4LNXybJss39xVLoemJXKXdc
	ViMUG3/ri7BzAnO3OPrtBOLiL6QmKUOp5upa0JDBlORG9/m6G6/d5Z2m7GOH1UI6h1vxvVIrXXT
	j5vuM9VrGMLLxnTxL4o6oymijkEHCNZukmT3fZDbMnBCqQldk2HFlJIXLVTEZ/MWA217Iv6Zeou
	0CvQl2mEsAWmbythkTav45GWRry533E3hvkqSV5ff1cVQB/qZck2iz/uwlmUZgA+TOrVh7RH091
	U1PUsoygLgeHzGOJUmSD74XvtlkrCdQzze9eF6KUHdNMTbdjgW0Tzvw+QeY3pViVDeAmmKRN0ec
	Se2cEf+gDOoFPih0lrryLlvR0VNrdrXm18KbtSH4ZpTws3nLNCSG5fYDJ47n1Az3pqjc6cD29QN
	h0yOJdDdU2jJiztyPcMSjUk6AJOcpBa42swZDXEjz+G8SkTC1RTorNrrghOhkS259MqWV5Oo2wg
	n7nYzXjbZg56xveij3d2n4I0
X-Received: by 2002:a05:6000:2507:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4d1ec355a2dmr11461085f8f.51.1796480696234;
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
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
Subject: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Sat,  5 Dec 2026 15:24:03 +0100
Message-ID: <20261205142411.164484-5-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 77e2f1bc22ad..c1a0272f1a83 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
+static u32 xflags_to_flags(u32 xflags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_xflags(&tmp, xflags);
+	return tmp.flags;
+}
+
 /**
  * vfs_fileattr_get - retrieve miscellaneous file attributes
  * @dentry:	the object to retrieve from
@@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
-	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
+	err = fscrypt_prepare_setflags(inode,
+				       xflags_to_flags(old_ma->fsx_xflags),
+				       xflags_to_flags(fa->fsx_xflags));
 	if (err)
 		return err;
 
@@ -220,21 +231,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

