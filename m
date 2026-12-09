Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798750;
	b=yAHEtj4PQI2h+On7UF63h3sgGgHuVOcZ6xTJfyDAvKehzgNSXzHnDYYwArsTGvAv1+t6
	 YjQoSA8vk8ziGe7OVVFzY+p99Tm60Zc4ByYJ21SyqOGtamUKszixEEO4qpWkYLbuywzkY
	 hRJWpt5M/IviLm6ARtATv8hkuW3gy0PWMVjDAULu3d2umnILyCAApr68c3jrfdKSR5BOu
	 QoDUL+UAGOs16okjFZHQ38Q/EpzKzt82aHtLd0QdDCB+UfKrzph2p60rAe6HzAzschwia
	 gPegWvaNKYJU4fG3jcJrXOpvRezsmybshqwbJIOAHYYRJ/oAyNjHXjknr2R4uT4O/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
	b=eiV87b/So2a6MALl3QUQ4vGlVSvV1kSKW4OtwPaxyzSglUMo68wmvIHJD6w2dzyM7lK+
	 ldM1jogtJGpLUrls33miZfwiBszHVRUwTcjb/k9lWSkJ0XES0WPFRYRnEAbIfgfsydG0R
	 7L4iatO02sA7uVoPbSw1ZtTHrdc9fUSZ2Nkss8xEOOppMAIM2t/D2fyNDjCPxEK9Athwj
	 HDIRGIvn75WsD1d/LiDHkADbmn2r2m2BZ1b0sNjLN1kcFdjXJg8u3xZDXoZ2+XPMW1MJO
	 sajtI2yMNxzREUuyZrisI+yxFNoq3kHydF7Wp8B6gA3kbP2d3hf9VaChA/eyLqJ6/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6S2dtWm;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14336606A32D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14336606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6S2dtWm
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so183287a91.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 22:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798749; x=1797403549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
        b=v6S2dtWmbUYctsF7SA9Z5xwiwK2edkpl36rP6UJ/8qEhz+x86Cog6JserHGQ0SyBQc
         xuC+FcP5/ZVFEQW2yp0CAqahdTeOcPSzy+XAHQEOgdIP83sJlHj2p6UrMI4Z0tA46snY
         twtbfZW4RpyDxGW6dsHxK0k8uM9H0EaOfxpI/e5V4yH05eKqvRt6pNYp5PN5K2bBo957
         KTHCcDVuQ6DPDOFIDMnNKEnt1d/jv7spPE3uLKPzRl0+KVPQi+ShoKr8z+gP8u7BGvqZ
         acTa08lLU8JGzNIiFfqE5D1/KlEv6GJpIOiLU8608tk7ctKUYK7rTozo0usxajcsWhWY
         XvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798749; x=1797403549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
        b=bRMIxt/4Z+xG4ZFJ8lqeQkDkoBBsjl7/pREd9JogbnReA6nFZrISbdwWxDeEGQghuZ
         2/FoM4BMc38JCVEk1LSxB3u4EWqbk0ALa6ZWd8Uqgo2em8ck/ixoNId+rpvTdzVnhO9C
         WwoO5lYtgu7XfCtMDGQYM/XXFZwPollH9LPZPaw+HipM5MZCUnvRD1JKBI463GFZyEFr
         feyzpk1WNWsYh/lIAdgLFt3rI9rZ0Or51sli59+RNnoBFaIAmiQ5GmRCo3gydtv4zHHS
         tbJ4Do69GrzriJmbHDMKX3dJZTi6NNNWXM6Oku7UTETZ9PFyWK0W/08P9d5w73RNBJ4y
         3ULw==
X-Forwarded-Encrypted: i=1; AL+hErGgOU4c8PX5A1txVK0xJzzySMd40uIg91Va14TuOSHdMrnx7cda3XCVArmBg2A+vRHVksSyWCQA0zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/z7cgC8jrBoqaS5rz9EviSy32UDygPvAacPfUKWOx4kBR6Gaz
	LPZBLENPZ9X7Bw+lD4D9vAxgPVaiSqLIoqtV7WUSnsCSyXafwsIEnte+
X-Gm-Gg: AZFdTZfFcXQO1mJVn7P+jJ0UhR8vrzcURrEwCfdqDwmHUs9OJsISTPlWMMU2ECoVEbp
	RvofQeLs0ZSQ8Q1M8sbm551GtPPcs92e9yqkLYBv1rGDPClFfRtjPfHM1wC97LTofNkWT+sNwWR
	1j73NB0sf/PxUfAxYC8WKL9KoHc+OgTM3MNm+HiO6K2PowmI0zb0FMWY8ciwkfwFDqgGU5ZNjMA
	uTm3K0muuQNU9Y6J19u5u6udl8KeJW+K/ufeR2Q2IQOGebUXoDKiR6oXwohL+z6oiUhyzTvFpS5
	6NxR39KxYwcAZM9udjaYrDPEvB6EmhvwyJqyY39FvmNCJxiTy3N+Snfe2Ek4G0An3/soz0JT8Xt
	gpUuYy+ivLZAc+mVqRP8DivmnCOP6zcB0S5khNhRCDX6mjEjHaTJorZCXVAtl0xaXrzQXjxsop2
	WxJJCLZM861ol5LhrHtRqa5oiNNcdSWz9sg/xVRQG+w4vGMsrrujtjO8q7DO4ma9IzX4fHJ4JxW
	etq2MyRtO6sOg0IBfYfxfo+eYAUOHKsNYhbzo6uYUnAMYoDXNx8TjkFeD2nSVGApXEVO85l1nRL
	5X1i6hOJ/pCZNSlt0qPYwNnJWs9S
X-Received: by 2002:a17:90b:514c:b0:3b3:b142:e1cf with SMTP id 98e67ed59e1d1-3b84bf94b61mr4153289a91.29.1796798749395;
        Tue, 08 Dec 2026 22:45:49 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319d2sm9416085ad.10.2026.12.08.22.45.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 22:45:49 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: [PATCH] nfsd: reject size changes on append-only files
Date: Wed,  9 Dec 2026 15:45:29 +0900
Message-ID: <20261209064529.5592-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

nfsd_may_truncate() skips NFSD_MAY_TRUNC when the requested size is not
smaller than the current size. This also skips nfsd_permission()'s
IS_APPEND check. nfsd_setattr() then passes ATTR_SIZE to notify_change(),
allowing an NFS client with write access to extend an append-only file.
At the ext4 size limit, subsequent local appends fail with EFBIG, so
legitimate writers cannot append new data until the size is repaired.

Check truncate permission for append-only files regardless of the
requested size. This uses the existing IS_APPEND rejection while
retaining the fast path for ordinary file growth.

On nfsd-testing bed1fe55298316db40f7c1fa94fd638a398427e7, an
x86-64 kernel built with GCC 13.3 was booted under QEMU with an ext4
export. Before the change, NFSv4.1 SETATTR extended a 4,096-byte
append-only file to 1 TiB; a non-owner writer extended another to
17,592,186,040,320 bytes. A local UID 1000 O_APPEND write of one byte
to the latter returned EFBIG, while the same write to an append-only
control file succeeded. After the change, both SETATTR requests returned
NFS4ERR_PERM and both sizes stayed at 4,096 bytes. A subsequent local
O_APPEND write to the non-owner file succeeded. Ordinary file extension
succeeded, and NFSv4.0 and NFSv4.1 mount, write, read, and unmount tests
passed.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index a990c76dce..1768ee1597 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -460,7 +460,7 @@ nfsd_may_truncate(struct svc_rqst *rqstp, struct svc_fh *fhp,
 {
 	struct inode *inode = d_inode(fhp->fh_dentry);
 
-	if (iap->ia_size >= i_size_read(inode))
+	if (iap->ia_size >= i_size_read(inode) && !IS_APPEND(inode))
 		return nfs_ok;
 
 	return nfsd_permission(&rqstp->rq_cred, fhp->fh_export, fhp->fh_dentry,

base-commit: bed1fe55298316db40f7c1fa94fd638a398427e7
-- 
2.50.1 (Apple Git-155)

