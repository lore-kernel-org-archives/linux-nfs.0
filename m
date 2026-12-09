Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794563;
	b=o+fARAAyD+9ymTcl2IB9zfbjPpEza7L5mVL4YpkGORbodFw4Jemvbh/YXP5kVMkw7mcS
	 ZklRnGNSAwSFyZ14xJQ19wB5e87piqrl2HjWMEgqIMkr1Rw3+KGwW4GGzoqLmy8SxljPE
	 +lVAA3AlzTv1388EZt2QCpMT9KdHo3nItTLtJDVINLQN41Bb3s38etDP7HOdZVQ+5zTdb
	 lk1a7RVAt2TDLJWxKiZn05RpaidIP31br9580yH+FEmzg9Q38tq1c93WcRxxagKZzekqk
	 xVsyW4MLusI1laupoi/6Rw0s+siZmnqbKzCn5qvdkpygg2nNMsbifakj+z9IXU0v5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
	b=TwdvMeKXe03+wkAPRmC0lOaGYj7RE5Xj8mGJppa0p8cpThQ1Uve+Imj5l7g6maGzkK6h
	 kDcfWUwUd+fH7UdIXKqewU79zvmOYeKDh4dlX3i5jo45oAjIAglYj9Jgmsw9q967HaRmP
	 JgDFLzM6q49xdsKErHCOtRHW3IJMfWLd1+W8ZYHWX2hppzPSIpJJqlPMyid1YQRGLbt7W
	 Rj5oIq67AQi4o+L0/Gc7IHRb89FOhwRx7lESk6vuw6BXm6vCIXd9uv3clrSCVYJzRlOHL
	 WFhc2Q6lxQ24DTF9wJbV97SRImTRGZQaPGM0RwbXvkSrq/0rK225NNDkHpoL35GLf2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52CiBXB;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067C5606A320
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 05:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52CiBXB
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2f59de176so499012b3a.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 21:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794562; x=1797399362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
        b=o52CiBXBSzg669PrfWKffS+KuHPx2yesy07JJiCr3k+7j2FUssCmXJQNCSW32VcFZe
         RRytX8Xgi42WZyEYkwv5HyXUnl3vS8ygpb0lofB00duaMUNhtZGgi9ozlOWxbpB0hYFv
         W+Qa+d7OLioFe7l449moM0DhSyl+UyJGOVo+d0pIsQBJeMa40c4cP56tKZvBvPmbapBR
         +xr7nRnIfAIzerziH7xkOQbaLAtdjytzuqnLNC2lh0yBg04pXxEUx9/1FFgE2+KZaqch
         afJGebWf4wMlEQJgwA5hZbOwLcdmgJbZpYQddXL2W98+HFMTP4OxyCAI5Mcxj5r7or7j
         cjXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794562; x=1797399362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
        b=rwNUCy4pQLEk1OXk9zBqi7qfXTAx0M/sqhkqaHGdoFFW2OwiW5XXkD+I5yFqYYRWP4
         mHos07dhJpX1QANNKl4mdta2BGvLS35bM7Wv9X9tSLG17X4Q1gzpb1D+EWuKIQTyAwM3
         2Nj/tvL3IyEs8FMRQx+fv0kqJ21/ZmpIUSLQceSDJGCLsyrjZtUsqFkGtUEcYNL79yD9
         XKNW6xh3zApnLaTgeSoqJC64DT4KD2DZE0vu4fD4jjBf6buTuZnyKlZeR0/ErG6HFJhL
         dhjq19zvMKZrj8c2dEdqPK9nMJFtmvNjWFUuwQkBVkJHrzpDuvGJxZD/fHnn/y5fwezB
         mCag==
X-Forwarded-Encrypted: i=1; AL+hErGd4rY4P9qXB1l5ablFkgd/Vb32yXNM7xSNnRf1QuF/s2uBJXGTKBm+bb5V+nbmQ1KRaw5euqTvwWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uElFlbB3pUGCsBnXV2Z4EVLVRjwtPK0AKC99dmDyfeMirO3CR2s
	ibNR5ZLJQaOe+WBK+fv69HFIDC+50zFVi1USTyIJ0lvl0A1BHZG1D3zWKh1fwutXeSA=
X-Gm-Gg: AZFdTZdbLq5FoJ0FyxyqJ26oTggU95YP1Rn/isjX/lqCASjxSTUAiI9gFOkHxD4AGXM
	IObiZejuHbSdxS0l6jXK/E7JcyVHntcs2vXfRiaKkJU5T7SdTb5QDJggdpvmYv1utjZ2oHcs2ks
	up+4OH/kcHdxi/w8RGSTrew/1N5C/8vhVMGbAUYotTyBzMNfPThk0IvZ7p0oi6dtSQIDSc5w+WR
	RsSJdQXfGs9ZAWGkqcGkkpF/dFnX3BbmuuqvSzQ0vLa9130ulGv3H6WiStjTF7xup5zvrwtY4Ca
	rlsTaCidmcmWJOZx98IDn8PS/rzeElNtqIhSJy36xZqR6ZqvspxdmSGyzBj4QysmHXpq18vELpF
	Cd0yZzH7uiR0h4aDj1NY3p8ZtgG5XWfIde+4k2Uu8tcnlAHHDvCbDeBDNrZhlsD01kVFj8OEBSC
	GWyb8ZoY9xDCGHSHPQsGz49IllxjbzjZH8JS8k3390ZK6d15zaHU4EQPXnqSpXnPuMhroIYvPxn
	K3L2eHH9oFBjXQp8IPBjz4X5h7cMUBSSRI+luS93AFkhnVpQMhAeU8Q04dumdcagEfOvvif7xuQ
	5gNTKlQOKugN8L2Nw4jGhh68zgwHKg==
X-Received: by 2002:a17:90b:2f50:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b86f518107mr2079436a91.62.1796794562247;
        Tue, 08 Dec 2026 21:36:02 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884693d2csm428045a91.16.2026.12.08.21.35.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:36:01 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] nfsd: commit XDR scratch data in NFSv4.0 replay replies
Date: Wed,  9 Dec 2026 14:35:55 +0900
Message-ID: <20261209053555.91329-1-dwdnlzj@gmail.com>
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

NFSv4.0 stateowner replay calls nfsd4_encode_replay() directly, bypassing
the xdr_commit_encode() in nfsd4_encode_operation(). When a cached result
crosses the response head/page boundary, the XDR stream uses scratch
space for the head fragment. Without a commit, the wire reply can
contain stale data from an earlier response.

A targeted test on an unpatched kernel disclosed a 1,052-byte fragment
of a previous reply through an NFSv4.0 LOCK replay. In a separate
two-boot, matched-build QEMU test, a leaked kernel-image pointer
revealed the KASLR base.

Commit the replay result before the response is sent. On nfsd-testing
bed1fe55298316db40f7c1fa94fd638a398427e7, 64 targeted replays and
512 parallel replays returned the cached result byte for byte. NFSv4.0
and NFSv4.1 mount, write, read, and unmount tests passed on the patched
x86-64 QEMU kernel.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 2825a7f90753 ("nfsd4: allow encoding across page boundaries")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/nfs4xdr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 0e69588d75..2a852a3264 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -6945,6 +6945,7 @@ void nfsd4_encode_replay(struct xdr_stream *xdr, struct nfsd4_op *op)
 	if (xdr_stream_encode_be32(xdr, rp->rp_status) != XDR_UNIT)
 		return;
 	xdr_stream_encode_opaque_fixed(xdr, rp->rp_buf, rp->rp_buflen);
+	xdr_commit_encode(xdr);
 }
 
 void nfsd4_release_compoundargs(struct svc_rqst *rqstp)

base-commit: bed1fe55298316db40f7c1fa94fd638a398427e7
-- 
2.50.1 (Apple Git-155)

