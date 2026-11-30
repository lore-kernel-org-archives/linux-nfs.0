Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054664;
	b=HkzuT1tNfQmagRukRfquGebvPu5BLG9eaf66MaQrbsa2vW2k+OvIOy8sxjZzt6iAiHF0
	 PcLP0FL3jZnLFn7yhcWxGTN09A6yVpUe8ZTUeXFC58NaB1QbNbwILCIQJpQrq5Pid8X2z
	 7YwVnIpY4u94xFcoJORmRQCcHRnW4EIfLxUDjJDmiXQQT1IrIr+hM/i2R1roAV8PqZNw6
	 inh2NL0Go7vNhzgr1jrpOVui2rtqJROm2XuzqZcfJ59HG0QyKYUdm7uoyoueJh2oVqqr9
	 hrJ99KGljAWO+hOsu0OB5tjRyyh6dOG8dAhD/lgOtWutdkwL0ryFT/lTyw37Tw8vYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gwMuYu6tYwTFHdblo+4vHCunbOOTUO3mwgsltg6wg74=;
	b=avzqmp0hgmrgswujC5HV1SszAbioxnXINWXSkOcmoZhhlA7RQSOOwHQR+eiyMLCUek0Y
	 8PzLndM8SbrFeOtVjzudIllsprV+agxVpjYd6MI3assLUlzrR9W7f+rn/ZIt4MEMB2TWn
	 OWglXNoN1thTfKiGmkz0ZRzjuezqUyZMPuAiE9tcF+GSuhMe+rrZUrvgA4uB1Lxej+BmD
	 T8vpLZlvimH6VlMHytZ2h9pReYjPqafHiPd0u2NKpcuNUxvzdbSaGACzUU+kRSar0bLOS
	 +vYyFnwNddYS5/vIEaQJdawDMej8lG9fyGdYhkjNTIYCKxXEh5ljX2XAIHGjg2wSV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M4eZNk18;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82306606A330
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82306606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M4eZNk18
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so22110485e9.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054663; x=1796659463; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwMuYu6tYwTFHdblo+4vHCunbOOTUO3mwgsltg6wg74=;
        b=M4eZNk18ANsAyOkSmcGWwYd5irwdOxAK/ruxn80u195uzi0rslSCDbjCJEkrHFJPz9
         rzvmIQSnSKd0Do3R0LZg6lUSUUe/ezf/zSJkI2Kxpl5sROfRkNnURY2RamJ8L3siy+IN
         duQRlZ9otL82ZDhsQNOWnK+TIO3axrbg7ns0nrAGQDT2cwBdDJ1zw1A8ok1Xi18G6hu8
         XbclS/2ivSeB7aH/kk/6adjPxHKxA86A45cO9u4p7C6cP0tJEfBeRD8L0h9Qs+Cua9gh
         Y+IZZ/6rhMi7oNNc+hjICJh2DDHXIYIynMBHyAy0eWy3tQz/+a+5JN+gBpeXt1gwhxBC
         6TnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054663; x=1796659463;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gwMuYu6tYwTFHdblo+4vHCunbOOTUO3mwgsltg6wg74=;
        b=BBaz0PV+ihxI0DECHN3oUfjRQQzXXZN+wMWZZEyalt5u33OE/GF+iNlixh2LWMU2iU
         4aBqdvvZIhb8q867KrvfmrXLTo283hSGOWunj0XtlD0NrALn1xZGqQeETKOP8haf/wDh
         gWiynSG/YuZZR4PQD+wAsu+HjdPzSIIw9f0rx2Krnt2k1NwKiAA+W0+g1B8pxei6YORh
         IC72Rhkhc6ervOkIl75NK6fPmGwawElnGMy0CMrc0QiTo1tT98LzHC8KEOBQvIFMwQKy
         X2pBYccSu4OZJkCah4At4RFniGhm9Y1e7QBpngDsde4eBW5m+RltuXTFyixRWqf2lcZO
         HcPA==
X-Forwarded-Encrypted: i=1; AL+hErEHRNWNTyQZor8SjQlaI/8/YevXluu1p0NUfzhup8Azaxpkucyy34UCrifso7lHN7+GZJWDdUFgeWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cfy83PaaKit1OEUWUd8PJvOnMmdC8YCDqtfGNe+nCmzaLng+M
	aetPRVJs/W8NdAF43PkEXnTKR/aXFtn68AGAV1T+qJ35MqG7ZCTtLicMgy4qNhcuv2b3ZmVrpw=
	=
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:848a:b0:4a1:fbd2:f689
 with SMTP id 5b1f17b1804b1-4bb8880993amr641631135e9.7.1796054662396; Mon, 30
 Nov 2026 08:04:22 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:19 +0100
In-Reply-To: <20261130160419.2644777-1-dmnk@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130160419.2644777-1-dmnk@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160419.2644777-3-dmnk@google.com>
Subject: [PATCH v3 2/2] nfsd: require NFSD_MAY_EXEC when acquiring directory delegations
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Clients can obtain a directory delegation without search permission and
receive child filehandles in change notifications even when LOOKUP is
denied.

Opening a directory for delegation currently checks only read access and
applies the file-owner permission override to directories as well,
allowing delegations on mode 0744 directories for non-owners and mode
0400 directories for the owner.

Require search permission when acquiring a directory for delegation and
restrict the owner permission override to regular files, matching normal
file opens.

Fixes: 544a0ee152f0 ("nfsd: allow filecache to hold S_IFDIR files")
Cc: stable@vger.kernel.org
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
 fs/nfsd/filecache.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 162d07eb5be4..a703d376a52f 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -1197,13 +1197,14 @@ nfsd_file_do_acquire(struct svc_rqst *rqstp, struct net *net,
 	__be32 status;
 	int ret;
 
+	if (type == S_IFREG)
+		may_flags |= NFSD_MAY_OWNER_OVERRIDE;
 retry:
 	if (rqstp)
-		status = fh_verify(rqstp, fhp, type,
-				   may_flags|NFSD_MAY_OWNER_OVERRIDE);
+		status = fh_verify(rqstp, fhp, type, may_flags);
 	else
 		status = fh_verify_local(net, cred, client, fhp, type,
-					 may_flags|NFSD_MAY_OWNER_OVERRIDE);
+					 may_flags);
 
 	if (status != nfs_ok)
 		return status;
@@ -1475,7 +1476,8 @@ nfsd_file_acquire_dir(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		      struct nfsd_file **pnf)
 {
 	return nfsd_file_do_acquire(rqstp, SVC_NET(rqstp), NULL, NULL, fhp,
-				    NFSD_MAY_READ|NFSD_MAY_64BIT_COOKIE,
+				    NFSD_MAY_READ | NFSD_MAY_EXEC |
+				    NFSD_MAY_64BIT_COOKIE,
 				    NULL, S_IFDIR, false, pnf);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

