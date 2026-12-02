Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181393;
	b=r5pSVTqixbphnh0D9MeSXFR+byQMC/JWeMWBwaplc1i+cb6LxhXi2LRX6yU5U/lrzfow
	 /c2YqHd1nJNLEvkHCaghaD7yfH8lOMN3KfGNK62uJf5nU27KEilBLnBenEZotGPhTrRVS
	 VxBk0jdwu10IhSVvCrMRVPqgSz38jQF4HtJPUkjqi1SHLuyizP/JQPwD1XR3ItIJmtK+i
	 cJQnisZObYg2A9Z1SKtWYmwyJoX/6gAPPdhJIsr5t2n04e2uub37ixu/vFf/Rkql1buts
	 VcAkOWihu9BGGsFAxUOHIGyU4uObo1XjBz6k38PdnjcCCakKyOEJThNGmbPaVMMbBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MFnhCBnacDUaOYriqRMjzR/uB+jr1W46x1yRvdeo74A=;
	b=rbSnZuRguwwc68Y2Opfmh8qs7mD3glJ43JIA/OZzKCx7Iidh0x5Im9QhWMhxxGCNS+Qt
	 5cDUDW4nsx49Grskmr/Q5TVK+62OKl+Rmbyzr3fRi/MQ2rJ7XTrrKkhmJYlvIZinKrsHV
	 n2/QY3G7+XSc15AGGc2fa1SgEdmy3sQG8EBtl5Lhkv3QMJytkt3Qn8TJffgkIe2Gj0UP9
	 EZhOyFPi5C8CUDP6Ysy4fQaWDfJ+t/zvny1C+dptuvhnSDJ02rfus4KfkXo5INB58dl3x
	 K9VOfgIhU7K2PItTLGHKmDjJUlT3yBRGRVWa2+w4eTqpM6/JD9M4ljEWXB05OWo2XbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk4UaZ8I;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F6F606A698
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 03:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F6F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk4UaZ8I
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2157518f8f.0
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 19:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181392; x=1796786192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFnhCBnacDUaOYriqRMjzR/uB+jr1W46x1yRvdeo74A=;
        b=Xk4UaZ8IQY9tMl9dlKstv094UFwCatWswyYb6/pgNM40ciiKPEla+sX+XpCQt1oXSY
         Z9YUTvpCqOhQ975CrZ9SMxB5/mNasz89F9Go11Zgu1BbBt9dpGGZZL/89VN62eqpn0sg
         5ENGsgRzzYrPHJCmG0nQWiCutkbVWIfAGpoZe1IoBVmnFh0pbWDJe2VuuZ/7D1iiMJ5/
         t9ly9HD9r1wieVQxdsIMJRhpN4xDZ2TedxZ+q+wxDLSLrfc+Q/5W3MlO7CcdDakQSfkY
         GqQcoG4GkMD/j/LZUgbvPauDmokxMjMrxcutoZOLskr4nR8KJ56L6leEarAvYYm+OCt4
         GIZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181392; x=1796786192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFnhCBnacDUaOYriqRMjzR/uB+jr1W46x1yRvdeo74A=;
        b=Y4tclN/Q8dUf+fOTu/eettsGbWWnv6rYUfKpKI8J37UWre63qArGPdcj26rBLaYbfU
         vxWDiPsa3JsPcS7xB/3HAw/DP0esejo/vhUPvwDwQn5oHhmnTNxmAjWeIrZrWMRmGZhW
         dODnLlGH7SPUxnRgICvpJgrTNg5EEAypdeNix0pnt7yyx7Axoahrsodt2V2Z1KjjAgBJ
         Z2h1PZdxwCmJTUDT7zoey3xRj1LTCaftXG2h4JWAWXrrUj9LuhVsSNTiT2yAcfK/6eu1
         VhsVFgi8p0YVigydJ4wr1MgZjG8baK+TAXxOAVm16Or9nBALRyGI+3xGwU0J0yGktJFX
         hg6Q==
X-Forwarded-Encrypted: i=1; AL+hErG1/HUcj7b02+VrdUJoxixmxyu5hfCybna46G5lm2oDcihQWbtoa7iHbgPd6KtpHJyKGtKBmaeqRpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B+3gLGwiWIm6HZ3YKdO+YpWJPyH8p+25o8+xrNsgOTcwxufZT
	0Kawd29Ky6NdLKqHki9zzc/svr6c63bbfMH1QZXL5l+K3dkCSQpPXWGk
X-Gm-Gg: AZFdTZfNl59+gpc95XvohPbs86KyRdd/lmBDJGhVD1Z7n0pldjXcPbFZAAp1WRr2+e4
	iSEdwz9Y/BOikL0ehomUbEg4cxCYDYh7Qed1ryto2TXKqE/b/u+phLySqSWZy4RKRlxycHfYeMo
	3YKeorGx8dywS44oUEznN0yWr7EKhILHwYPoSp0K8GZoQw380rEbz17THaz5BWXG8wbX52fl47S
	x8Nyf8OWSWirlak/oJW2ml/irQ8xuw2UfKBz1uw1p74dlMWby/krFs6ZsvHBO2YvAuZPe0DKnN7
	TJ8FnV2EUyu76P8QJanD4TsyMoNegSd96vkhOZiY4m3UmLyIx09CHPjJh/YMcBbfYILuYc7KXzQ
	LnmiU56bCI1IpRbEwr2XvPFdSGnG8xtxsQkmBGPV/orh/X2oHTow1TuCD8frpTObfAK1u2s+wVp
	alRPX9vx6t8BXltjE8xwIsYi53Y7+McmhzzJoRyzbwkEj0+slJEb1x1fl1OlDFhCAiX1yC376fq
	L5YI8NaBmCCcWhtZHUEc//ppp02lSdXfz5gydjp0hW58eaqaaMYD0d1aJMTlsvUeWmH0uLwPLRI
	mHb5DFS+TnvaNufFse4wKEVLLmLdqxkviHDCDy/4uEV9rCDUX8xiXluz06A=
X-Received: by 2002:a05:6000:4809:b0:4aa:842f:5f78 with SMTP id ffacd0b85a97d-4abb759e947mr71952728f8f.46.1796181391818;
        Tue, 01 Dec 2026 19:16:31 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:31 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 20/22] NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
Date: Wed,  2 Dec 2026 03:15:23 +0000
Message-ID: <20261202031533.1665444-21-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, but NFS4ACL_MAXPAGES and NFS4XATTR_MAXPAGES are used to size
on-stack page pointer arrays.

Compute both from PAGE_SIZE_MIN, which gives the largest possible page
count. Likewise, make the BUILD_BUG_ON() in nfs4_xattr_alloc_entry()
compare against PAGE_SIZE_MIN; if it holds for the smallest page size it
holds for all of them.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/nfs/nfs42proc.c  | 2 +-
 fs/nfs/nfs42xattr.c | 2 +-
 fs/nfs/nfs4proc.c   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/nfs42proc.c b/fs/nfs/nfs42proc.c
index 09b4a6ecad88..c22b76034c9b 100644
--- a/fs/nfs/nfs42proc.c
+++ b/fs/nfs/nfs42proc.c
@@ -1388,7 +1388,7 @@ int nfs42_proc_clone(struct file *src_f, struct file *dst_f,
 	return err;
 }
 
-#define NFS4XATTR_MAXPAGES DIV_ROUND_UP(XATTR_SIZE_MAX, PAGE_SIZE)
+#define NFS4XATTR_MAXPAGES DIV_ROUND_UP(XATTR_SIZE_MAX, PAGE_SIZE_MIN)
 
 static int _nfs42_proc_removexattr(struct inode *inode, const char *name)
 {
diff --git a/fs/nfs/nfs42xattr.c b/fs/nfs/nfs42xattr.c
index 37d79400e5f4..4eb6870dd618 100644
--- a/fs/nfs/nfs42xattr.c
+++ b/fs/nfs/nfs42xattr.c
@@ -183,7 +183,7 @@ nfs4_xattr_alloc_entry(const char *name, const void *value,
 	uint32_t flags;
 
 	BUILD_BUG_ON(sizeof(struct nfs4_xattr_entry) +
-	    XATTR_NAME_MAX + 1 > PAGE_SIZE);
+	    XATTR_NAME_MAX + 1 > PAGE_SIZE_MIN);
 
 	alloclen = sizeof(struct nfs4_xattr_entry);
 	if (name != NULL) {
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..5cc547a1d9b9 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -6003,7 +6003,7 @@ static bool nfs4_server_supports_acls(const struct nfs_server *server,
  * it's OK to put sizeof(void) * (XATTR_SIZE_MAX/PAGE_SIZE) bytes on
  * the stack.
  */
-#define NFS4ACL_MAXPAGES DIV_ROUND_UP(XATTR_SIZE_MAX, PAGE_SIZE)
+#define NFS4ACL_MAXPAGES DIV_ROUND_UP(XATTR_SIZE_MAX, PAGE_SIZE_MIN)
 
 int nfs4_buf_to_pages_noslab(const void *buf, size_t buflen,
 		struct page **pages)
