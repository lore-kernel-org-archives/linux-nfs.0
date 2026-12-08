Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751987;
	b=PsjrLqRFOR3AxoBPrbdNyZ8dReMnCqzI4Oyfp/xKhprNAmiTZsg2+fJrXC4qYC+n6fY3
	 2xRfEa1QovYMoTlmzWVl6q80NjZqkJvZJTxPdvmwMnbfVEv++MrPOsMQ7e1cczNc/SL4m
	 fY+VW8FxzA10LNhyEZ6u06buYsaC+jPR6iTo40OsP1B0cE5oD3mVbUBZtEdk//U7Vb56L
	 ZjplMy/4agzIdRGMQ+y7+xtaHFibRJzY5tPd5HXURYYJE99KWtDArXrt7wrzQdTG7ZvkY
	 wsiDqOXwYJ5QhtUmyzTVVXEPKEcJjin9owNd+bMAy4DE8SWILCdsdvppU0J25IuWpIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=CORSLhqTrJBP7mLmJ2SL1iLimx/yH0Eotn8gKqbbrvN8aUFaF8fv54dCDyn5ptozghIF
	 ZKFyGxRhpJA5bBwy6OPmI68mWrqs6ChTW4N4un6Z+aJXbEblDPxQHoUPhkvlAG1Zg1Yog
	 SPs+fvdOMBKiRWb9AE5z32Xgx1p5/EBfO5BU83d3TuHVIC+kGpeW5Z6BAAfRo68LgM+TM
	 Nevi751rgNM9bebmkvOULRawvc2RbH1KOqxS50+eOMgYcN4rUvGJHQ7DmqXNCIOU5RFd5
	 lPLHzvaFVhc+O3MOUlZe1Mb/jTvJCg22HZIJqGTMDQYrFpgx1zopZghXochiFNdEnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POvkAxBa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F24606A681
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F24606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POvkAxBa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so33746735e9.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751986; x=1797356786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=POvkAxBaP7pj29FKRa6y7CPPJT0vdaamt+DC1Lkwc3SOPxnVnV9Oy1TY64QAo/8RPb
         seynqaS+ZFyAZJOs6779XL2pNox8N1x3PZjjj2QUC/s2rpTaRzxwsTvQLVgTYSduDwy/
         fgtAQLLREAtrIUeeFP4dpUBqQFrcTtYCQuu6LxOLzjeP28777vdCcbz1EN5gcuyJA9WT
         up5V9yumpz65d42uhHbHTGfuvXL3fSilYZp4Wzkn7RgmJ7ocwp+2OT66EVd4hpjkThwa
         gIUkwuWhNZbp3qwaUIHzJ3IPEB4NhInsXO+Om8TqLA++iCNBcZTZtB8VUGTF/wxuShcK
         9cbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751986; x=1797356786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=cBTcaXuzrHckaCkPqpyGO6xRh31BpqbgC4uql6oi6bcR8bvf/PQyVrL7MrrOAORb+e
         pUnqeG22gZYTStRFUbJWX9WPMqAUR4MCBbZjEBJSw3l7D9zDcECGho9czxB7LqP9TGJR
         Ojb7tGyXhBA6MZTPOtoiOfeQAJBGv3TDdFV+Hd6nA3BYCssC/pDqPkx1ipg47eEeQPnn
         a1DiBIMWZFgGt4MkQvxAHM64eCnMMDQ0mlhs4yz36WY4GugqZr9tx7RcymTZrH/hX+eW
         WlvbkPcmMBcotFkNtrnpuy/nW1dRNGuvaPtpZ288t5uNb5/k/YWhV29AgWBVpNidVhT4
         DUsw==
X-Forwarded-Encrypted: i=1; AL+hErG8C+8CK9fFBTzaKdSR+2NpeRe5exRCTnXxOGum7UceyKi1x8unXCCeYB1TPNp+E/Mr4GDV5ccgcYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gXYYfqGbEqT1pzkz5axNZsd3RgM66DAhuMC9bwpktdmASeCOa
	gzc2+pfILwoxzEAY+840b8iYWIAq1tEC8dzYESpKktTswgcwRlYF1UVy
X-Gm-Gg: AZFdTZe5pQ+yzaiBScC9PpZ5rbNEPTCBVWgYbvAbvpIsXZK+LBjMMfijokIkUUgAbpf
	dCkG5VOE0oy/P1e4aRA2prGkG72qDzpJMYbM7orw5pEuEePUfCIlaXw0ZHXpHS54FgV1Tv4BxKo
	r+TaywqOFh+lO0CsqpWaGN/J9SegVSOIv71KhtGjdnt96yEvvkV5fPPjsprfRapava1Myme7Z7c
	DjSpaaufAEW9MjH9NNDkBaYiMDnFUNzEVaeMibo9OL72ys3cBawmXXmGa1S/xN/juThR/HshPtx
	elmSKm8vOg8FoE7e6XZuhm8IB3YCZwuIGmVGvv5ns5k/YBiFsZ1ipVX7r2RZ6akkZsnSZy3HtaN
	FK4dryBY2GuiGGeGAUHerv5JExbixOnj/P/D3dozAXQJ/DONajlhZhMQLkW9vdXRa2vY83+j+HZ
	Z3R74KtARpCMKaP+JN1pFzzbYfTFsKHPdO6YGwFANYO4VNnwBp7LOrEnXhnl8jbZUicVCsDmXNZ
	D/SPvFnhIloEPauiciyCuQu6oCNHwFKCO+BeMb160dSM/cqS3zbMz8MyB5aon3hA0ow6HE5CHUA
	+AzqJvzyr4P351vHSWvpMifm
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1f335dec37c5..1ae4cf0bdea8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

