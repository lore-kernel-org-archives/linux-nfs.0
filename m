Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244852;
	b=f24Hr4u6XTSvFyIztAxs7kj1YgQZJEfNQu6FoQcKpZ3Mw8yqBrKuniQPLWtKyzSWraVq
	 00ceJ5Mq2x07uw4MN3rfRIM6OYQ2cxBXay6BXsdpmtB9ZGc4M0v/CJB5zB41QmxtRJBQy
	 ixWwYhG0wBFr/YKg+rZUiZOLmk5zLQNoFa2+QieHuMiIlc0uMJd9PyjT4MBvUKzRGqKmi
	 /prMKfp5q+Z03Q9rzvI8G4Pk8fxl2SI31c8QJJv8apfruq5/UH2ZBpsB7iaQ2nPIKLq10
	 ZbuwUeStn1Tu2BSmza519r9x9iauZ0wErZrPXGE4Znu1zfPiOz5qRhaAj4XzCSBzi9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
	b=Fex8Xxx0zp8wgnQwiK4NEw6ATF/GKH2fXyRHnWdtzZ1DB0VOs8ZWXoPRZXFPJEHG1ClH
	 VwB4BJxVYeI5w73ezpYRpmgskt729lg3PMisyuWxKygqE1DmZ1bPWMS1Qc8VrDla9eljc
	 ZlBidYTOtVtk0Ml2CDZm3ZWNUoPXOFjQTB8Cys7vqVApIDyhb6BDaS3FKAOUUFcUtZNgK
	 SeQweAX9s7Of9xlEeaFULabdTWPRZZDJL9gIOe/wPgjDz2eqp8isWqGL+CPyNteQQzwtg
	 GIvku/LMjTxqmylutl7jKkId+5F84DLaZf5oOR52OPW2i7ykvtRMAkBDtRMIz7c2I0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhqCMy7;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7681606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7681606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhqCMy7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so3148249a12.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244850; x=1797849650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
        b=umhqCMy7nR0djSu7MZNi0PlN2oFyBa7qhGPQHiyAwSZ3SN7K+BJBgKQLlhjBP59KLC
         MMn8Yc3PR+8Vqho56//7gqhCHAcsyLuTOysK38/2+l3Ys22uTVaJRtpje8mzTGNbHpg6
         YeVou1iRBeOoD3izII87/4y0y3GCnw9ByPFyoHT8KTWyuk+/iR4KF5AiozJbTV0c1GSn
         /Ooq+tGkwm0iv7w6XF3S1lRI3qOc4ITyClP7FX53uPket2tZxoR/NfGcmdaeRiXT3rgu
         u3mmiJEYzdcTbxMMp2NO+zAY8gSEwBRkhpjGFgASeK4oGeuD4Wk+HUaFBUO7h9OulW3I
         X+yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244850; x=1797849650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
        b=CdVWe2A/lWsmCxa5hJoovG3ZGyf5uvyGEzcCwPTmI/Ho9Si3byReRr3oNYql3N2luF
         PblXjWzoOwoO0fkdIhBngEhiS8yJ7NYtXBk/muNFe/g1MzTHCFcTKcbQ4hWPKdcs7BDE
         KCEH7Qtalfj0Uk8637TFETYa/KDeUhSwSD4JYqGl0ePz1hiq9dW+3nt8Ez4A2l2knQ96
         rCdPwB5MsI+G9TI2IDCr4poBJ97RGO5qdVEd8Qj3KAFqVocvwAaxYnICb2bMO1is6cXr
         8egZp5UF4khIGgeCIcAle2dtjM8a68IZ0ghk9fVWCKD2/biloFjr4knfBwBSb8S1fKBo
         FQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErHdohpEAS/g+6LBiSQAMMxsz6lfOPNbiceDVe73bCii0EbVR8FzpJ1FwBtNKTxXcMAwsIIaNTjnAWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ShwS7wc0cTv8tjlUMqG4OpwV7C3Hv34laBfOp8PYliV3R75gz
	z9MARRw3xR+VjFNR0ZL304mXnIbawZVU3vBX0yS8DefEF3VUPrVYCbb7
X-Gm-Gg: AZFdTZf8fqSBijQShXIf/AMIbmO8Ru5sYrUYfhCBtd5dwBs/Q6CAcUWXH1FhgdlBvm/
	iLbs0IjRyg90dzIRkE2FafRFdYYXrggq5JUx/HCoSg3Sfm7RY9WVcIv9suQdqKPAJUoMD71KPyl
	JoBsLCGALVp/lHzD/BJsZNg/kByNMCnSQjfysM6C9t1G3784/Crb1lEVusTzoGWfU/YIZswyd9d
	ZxKtukGXZRSuhaPxApItBqn7hTJFfXGW+f9T8rl3WHK+9DhLXkXW+KvcHNMW7iVUE3snPrrILED
	+Jb0xH9IUwybWs/zxUE0UQl02pYGNUwu4GJdmQ8jQXi0ElpO8WDua+7eNS0uC5t7p0yKQKKzcQg
	uxzy+1bFC+Q4M1uqZhZTdyEaRLVDtG0Ac9oi0YB09puRLMIoOkqfzntqpY+26EqfA5cnu4lNod3
	mVq3g/tQiV1TkstCh8C7w2g+AsswT+Wl2MCly+YJUZ7Vjn6LJHjrsUb9fdc6t7+OiMW6tRTl4oP
	FyEY+E1UBtsjQC2LvpYbcckeHh5c1zb9ym/lAUnfb9FZLbr3umiTBOGeAevWAnMKjHo9JkzVRbJ
	S/qP78GA8u3DJzR2luzvuSr1f8ozzpxHXHJR5jgDt2wcQeucitphYR+ihZxW6wW0oxtYyOmQ0Bx
	9ofQ/6j6ghMAssmNnXQ==
X-Received: by 2002:a17:907:859c:b0:c55:9069:319c with SMTP id a640c23a62f3a-c55edd7c5e2mr374842966b.31.1797244849791;
        Mon, 14 Dec 2026 02:40:49 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016813c7sm159382866b.9.2026.12.14.02.40.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:40:49 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Fix nfs module refcount leak in nfsd4_interssc_connect()
Date: Mon, 14 Dec 2026 18:40:16 +0800
Message-ID: <20261214104016.215453-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

nfsd4_interssc_connect() calls get_fs_type("nfs") before allocating
dev_name, running nfsd4_ssc_setup_dul(), and checking for an existing
(*nsui)->nsui_vfsmount. Only the vfs_kern_mount() branch drops
type->owner with module_put(). If dev_name allocation fails, if
nfsd4_ssc_setup_dul() returns an error, or if (*nsui)->nsui_vfsmount
is already populated on a repeat inter-server COPY from the same source
server, the function returns without releasing the nfs module
reference.

Move get_fs_type("nfs") right before vfs_kern_mount(). Keep status
initialized to nfserr_nodev for the !dev_name error path, and call
nfsd4_ssc_cancel_dul() if get_fs_type("nfs") fails.

Found by static analysis (Invar Verifier).

Fixes: ce0887ac96d3 ("NFSD add nfs4 inter ssc to nfsd4_copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Verification summary:
  Entry:    nfsd4_interssc_connect() (fs/nfsd/nfs4proc.c:1864)
  Property: get_fs_type("nfs") (:1914) paired with module_put(type->owner) (:1932)
  Path:     !dev_name (:1920), setup_dul err (:1925), or cached nsui_vfsmount (:1927) -> exit

Tested on 7.4.0-rc6 in QEMU with inter_copy_offload_enable=Y across
four back-to-back inter-server COPY calls: /sys/module/nfs/refcnt went
5 -> 6 -> 7 -> 8 -> 9 before this patch and 5 -> 6 -> 6 -> 6 -> 6 with
it applied.

 fs/nfsd/nfs4proc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 627a7201d..eb4fafdee 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1911,9 +1911,6 @@ nfsd4_interssc_connect(struct nl4_server *nss, struct svc_rqst *rqstp,
 	snprintf(raw_data, raw_len, NFSD42_INTERSSC_MOUNTOPS, ipaddr);
 
 	status = nfserr_nodev;
-	type = get_fs_type("nfs");
-	if (!type)
-		goto out_free_rawdata;
 
 	/* Set the server:<export> for the vfs_kern_mount call */
 	dev_name = kzalloc(len + 5, GFP_KERNEL);
@@ -1927,6 +1924,13 @@ nfsd4_interssc_connect(struct nl4_server *nss, struct svc_rqst *rqstp,
 	if ((*nsui)->nsui_vfsmount)
 		goto out_done;
 
+	type = get_fs_type("nfs");
+	if (!type) {
+		status = nfserr_nodev;
+		nfsd4_ssc_cancel_dul(nn, *nsui);
+		goto out_free_devname;
+	}
+
 	/* Use an 'internal' mount: SB_KERNMOUNT -> MNT_INTERNAL */
 	ss_mnt = vfs_kern_mount(type, SB_KERNMOUNT, dev_name, raw_data);
 	module_put(type->owner);

base-commit: 2d775f3bede520b963e0321c89f8d2a63465d42d
-- 
2.43.0

