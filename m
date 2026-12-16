Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429130;
	b=oBSZ1qLuogdaw3GCXJDd5Piq1WuDXfhmg5zRg3/0KUqWLjerpobETPHtMmazc5Uv3yaZ
	 MdQUnksN+mpOe0E2b4oxlvm1sNDlBphDiUPBRY/RrQ9NFXQWjmuRR4OGIpyM8UvxMD464
	 c8bETuUdUhG97mizgNxgpoJy28BTqJk60Hyo3ypwuv4HoeELZQEUNhiGMdff0HcbyTYtS
	 9i+fznX0NiubODr1IXAgJ0gpnnZBQ7TtliHsphzSz3hZRCjApYaAKLI6H9mKmL7r4hpWz
	 wLmRuOdSCu2qXBuLh+xW5i52fNGfd3ycVyt0GEkRYznIoH/TL4WZYDhMhaMYC6OFq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TclSICKY1c3ujH5VaPvgGs9FJPkrO7g7AKQdvPj2/wo=;
	b=obYw0DNkjyj81KZ7xn5KHGNf7Ew4+87IoOOYrSVXWhTAF5S9MOfumgidnWipE0HKzvIq
	 pGymtC5BJh2cDWZFZocyB5mKkNno7wVldowzoH7kFidmRX88V7xItGGdLGMxWCmnTY2S/
	 o7fY/eKMLjQZWzpMlIFsdPKYkMh1Jn7g70cmFwZXyZlW5uq60Elnsy/s1zxib6mwc+GOg
	 Y4vTROvv5KSYeQZuYUgrd6cWFGeJiwWIOaVayw3Gzbrhs6w/ucqhdQH+wA1XqiGMdMrj4
	 M/8gaFuM7s8SRYbQhxIdJTfv9AvB4imoR4mWdzH4HFTrG1iL6jeZTqzyuGwq0s7ardQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gusgeLI5;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3526606A329
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 13:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3526606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gusgeLI5
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1290105f8f.2
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 05:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429128; x=1798033928; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TclSICKY1c3ujH5VaPvgGs9FJPkrO7g7AKQdvPj2/wo=;
        b=gusgeLI5qqi58apQMMymQHDTwKOV36DZtqTAKAmrmP+u3/2t5uUzaYe2zlVWPOMlxe
         AbxKfAGCAoq/LzXDyey03Utoqw5dyAAiT0t4ZWQUj3aswQPqxHgJZ89XGv88Cvp9RcVK
         U3LGAmnRwyLthxmzDKRCfqqNCWsd8j15z+a/doWvNiGu9ws6hgF5tu7wY65ogFUeeZQ6
         7W0rAZJEFmy+Q9V6HjVbTXJES1Ins/SfjVic3NOhx8ofIRY52Miwbcr9TVlm+dEqccZQ
         s+CXRrXvo8CDqdjR+ODrMnTUfBN1kNhsIeWlRwi2Bp/eQ6EGmotK8IirLCsHNww9MqzQ
         5vHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429128; x=1798033928;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TclSICKY1c3ujH5VaPvgGs9FJPkrO7g7AKQdvPj2/wo=;
        b=QOR9/ad+gCsPBBPNJhAPOHSXwpEBagh8ArekvVCCXyLTC4ng9FukMrFBqaNX62R/58
         APXEO+sG1V02kRRh+62RwJEljz090UEZ65PKY3M81hxFM5vaSZK+qrXQiKj9uSoOyg6R
         2hlhLYYvaPe47hoNtkD5VmUUNQrHI9XmQLeO5ZWw1xF86m1v9voMpJ33RtuAVno5DweC
         pSkeiVguMIwoZEfUtSJVK9uSO6Fp+qWCXRw83PE0cyiN+MR4iJz4N3IQ9Q+EO/L5dtSx
         32EsMIlfz797Sy+6jzfgqpQ5cxoue+H6Rw+0ia0nGIGioVHvlhccCDg7aARpPkAU3GFp
         jkeA==
X-Gm-Message-State: AB4q+uE50XfXPGcgiLiSZqv3cpLCAqDDh36SmfbdV9V9my1EnXNfaifv
	RJO8FKzpyZQIb6J4FoYRsccBcEwQ9IpJIdmv8AHQ209w5jPVaSiNCtwi/aefXUhV/+DXtK071Q=
	=
X-Received: from wruq1.prod.google.com ([2002:a5d:6581:0:b0:49d:572:f312])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:428a:b0:4e5:3ff8:83fd
 with SMTP id ffacd0b85a97d-4ea7f19e58cmr3948904f8f.28.1797429127866; Wed, 16
 Dec 2026 05:52:07 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:03 +0100
In-Reply-To: <20261216135204.22245-1-dmnk@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216135204.22245-1-dmnk@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135204.22245-3-dmnk@google.com>
Subject: [PATCH v4 2/2] nfsd: require NFSD_MAY_EXEC when acquiring directory delegations
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Clients can obtain a directory delegation without search permission and
receive child filehandles in change notifications even when LOOKUP is
denied.

Opening a directory for delegation currently checks only read access and
applies the file-owner permission override to directories as well,
allowing delegations on mode 0744 directories for non-owners and mode
0400 directories for the owner.

Require search permission when acquiring a directory for delegation,
restrict the owner permission override to regular files to match normal
file opens, and document the read-and-search requirement on
nfsd_file_acquire_dir().

Fixes: 544a0ee152f0 ("nfsd: allow filecache to hold S_IFDIR files")
Cc: stable@vger.kernel.org
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
 fs/nfsd/filecache.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 1dd1eea41f6e..4a73030480d6 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -1209,13 +1209,14 @@ nfsd_file_do_acquire(struct svc_rqst *rqstp, struct net *net,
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
@@ -1474,7 +1475,9 @@ nfsd_file_acquire_opened(struct svc_rqst *rqstp, struct svc_fh *fhp,
  * The nfsd_file_object returned by this API is reference-counted
  * but not garbage-collected. The object is unhashed after the
  * final nfsd_file_put(). This opens directories only, and only
- * in O_RDONLY mode.
+ * in O_RDONLY mode. The caller must have read and search permission
+ * on the directory, because a directory delegation exposes the names
+ * and filehandles of its entries.
  *
  * Return values:
  *   %nfs_ok - @pnf points to an nfsd_file with its reference
@@ -1487,7 +1490,8 @@ nfsd_file_acquire_dir(struct svc_rqst *rqstp, struct svc_fh *fhp,
 		      struct nfsd_file **pnf)
 {
 	return nfsd_file_do_acquire(rqstp, SVC_NET(rqstp), NULL, NULL, fhp,
-				    NFSD_MAY_READ|NFSD_MAY_64BIT_COOKIE,
+				    NFSD_MAY_READ | NFSD_MAY_EXEC |
+				    NFSD_MAY_64BIT_COOKIE,
 				    NULL, S_IFDIR, false, pnf);
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

