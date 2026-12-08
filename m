Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751975;
	b=gLE8XC/CIcldY0wT7tqhvr/AWH8WiePFZZWvrQc/eK04Xt0mjiI9m/+nlZEag3SB3JuB
	 sIAPGp0JfQVDYdTIo7VCg0W4Q+r5B7pLnGW29scNdUNgzpxEz+qBntzfHZys7HNXf8EHb
	 4yWL8QcyXtHz0XY9RG4UgIPi76J5I7SO7yvBL8ihyuCabvRPdBOh6kWWNGZU9//IYO3XB
	 CsIZRzfApIlel45SdzHbWMbw4uZ1+44jDkFMyohqllS2CNQCrp0d/SNbqP0Aqtc2h5ccu
	 4iebo6uSsECdtWV7/cCRo1snAvVSDbIdo4YYxdOueK/Neln6LyKV153N4PWxKpamWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=f3Da1NY50e8oI9d7gaUdq118lXr+pX4lC/BBni3cDWsXibZCFYqGTQf89Dg08KztTsLR
	 TgFt7rKIk29/fRQ/dQdjH6oxYHX4I0msK40ijyIf6UsfrqEDpxzMSUk0oYA8ltdpzI5VM
	 fBihc4eC7L+r40iwMgKM3TBkdyi1ALsu3h3BhT2O3+EEyIUoI83jZLyM70K0Ss2AwBXN6
	 fyyLVbpbkcjE/f2in5K1DKuuUKabVDP56LkCuRzoFh/NoYkWyGllg78WKXhVCX5M4u9G5
	 vI+U3H4BiV8r0eXXmPwFvwDPyrEbK+AHga1FBlflTRYLudX1hM4OZ56Jt53pyZtnVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA9760A2634
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA9760A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso97308f8f.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751973; x=1797356773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=pE5+DJk0BQMo24t3kXj2Jc+TOTzYmvKsnudeTuGik0BAhRObb75YTVUl7mqroMfLGj
         hS/VYt2FdEpMfxybV/FXooRyOx70tSQQ0MIw84x+hYO9Tlfq6BIkWVuQji8Cw4v04CnR
         Z0EIxqEdyw1PLcJ5pj4y8lRdfB1vrPWTwENU0N7DII26yXdFhTxrXilDeo/JgR4e9fj7
         F6O4idCsMK1AZG2PyGqX2zSxWV0dmdz48yNCAotwFtKvRMchQ06jtkCcree79+CuKZYJ
         6KHF3FiQy9unHJVyjKxlIX7PY+gks4TzPxrHqxzH80rbAY0s7rFSPXCoe95LmubPgDmD
         L6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751973; x=1797356773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=A8Mc+ABfabo+1btO3c6NeMqU6pAL4pczS/8wA91ah/wYYfVSXtD02zLTh6AcFZTjlH
         2kVkSMKQMTggh5bkzvW2wa+LtMno8nCytGRbTwRFDDqQ0bmA86d3TFpZXBJo2qKe60VH
         sKjiZQ3hTzwE0nCaCpj+bQmBQBdFVLZKw0ZWBmgoFDDYswdA47cynsT1/zTvbObSj69g
         zORdEVoOCoKScm64p5f5ZMSK3h0ZzJk52ozcdVSW0DeRg8KJ9RYzDHAF+wYv7E36yNjB
         VBU2bfTcqqwRhQkhpxDFlnH8llXkB3JOKF/zXGesc2M72cgIz+V572WXdwItORslMxYM
         Carg==
X-Forwarded-Encrypted: i=1; AL+hErFNGA8XF//eq9ieti36yUx6MCKYSGBJ26sgZj3+S8HQGQRYUoF0zNstvcgVbm2hTZonl8LKvBN9wps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHizpgswHizJJYlniilTOCC6HnfaS+UkA/5dANGgL15QI1hxsl5
	vnV1n8H3fJDgVkLFW2vMqmjZkPoD7W+ZcJGkhBf383Iro60LBo8pisCf
X-Gm-Gg: AZFdTZdQwudxB7PBtDzGeYUPwEyHaBzt+4XvE8KpSWwNI58usuAEsqDOwXLtFJXolDh
	2xIuctQAnHpJjkSSmrpiw4tocGhqo/3NhUZti2+jtaL+/b+lVlCoeKiUdyyBm1wcuy/RDc5vmqz
	9kac/tggXCr5Yl3C/t2ibQW0dzZpecGDIdzRoj7RlaHSQuGk4OHLr4iNlbWvpTlNWZaGtuwu9su
	hDeeqUo5iqdbOwlJIy9bD0xy7ZJIrUNx3Y4JgzL44DxZrMDepym7PKy6m23x1mtraysW+IP9aoX
	91MwwIUvqDioc9VSx9x3+unmNLtOSpjnB7+jE0m3//OJWWT9diAdYywnBWe4REVi7NCTFJmE9XD
	IoEj36Thi+gozCFf2N+wuA4talD16sR5afFD69sjyNcmy86PAQzeLDdQIaG6IM4LbF38bYcbU07
	BWTJ7EDKIGd3KULyzEafrb5bcCmM7DxKp4hk7EZb/ZryAzlCHtkykL4qjN1QuDpxNdAwXjI7t2v
	x+jd2GBeBo0HtHHc+iD9HF3IjDaWX7FrRfHiijrSQA0REQepEmEt3rXwfFxvriOsYqE8t8N/nnj
	5XVUZK6WpK5tdu9EKR9eCdGMn4GzKLHwhf3ZDCkRjM8T5Q==
X-Received: by 2002:a05:6000:290c:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4e04aa15cafmr105722f8f.43.1796751973383;
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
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
Subject: [PATCH v7 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 18:45:48 +0100
Message-ID: <20261208174557.468649-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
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
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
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

