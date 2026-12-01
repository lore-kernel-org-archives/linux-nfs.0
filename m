Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124125;
	b=hbJuOFxvgaaAgYPfmq4gbKfe+XmnOPWjEYIPznm+QVLw0DGpPF+2QBwaFTsF9xieTThR
	 remt7SiMR7uUlzsZAKDd3qUexq5WDKvk8UMAFMjh3sfKyr9MpVxTByUM7b/g1ftoW0lGE
	 nXwbi0B/LRRZeC7dtVBwGf31v4u4ZDBXdmF4pqRqbTha6zWglmXaj8vJ/cAaqxrNupa08
	 TdWGLzGCOQfACrm2oY8KxlPaMR31tuDvIi07nmhJ0E/1OIV123z48LkB3WsVK6sOwzNxV
	 GcZSkHuU2+yobw1DXXhqqJ0xZOGjabRjASADQWsp95Rp6dK4LEG4u1zV84DlO3THhWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
	b=XmdL/D3SOvB6kRlQ4TaRYLe2/yiqHaRdf+C2yOcvKC3mOpkhNHMUoLji5B1JqMhoPQKO
	 NGxwn17ciu7hc7W/an4+NUrxj9ZbyFuBvJpUCMvjIvGfbkmsWfaPl/C5R/s4SLQMj7S2/
	 TT4wgVb8e7ubD4XU48gUcHVXo9p2TyEtEZsna+KYu39E4NngqGB07ZQbSc6bA+Fgjw1dB
	 AuVxObA95lyVi46DdFc398m/mn0aTPKmH1LausvTQLvbQE1njCWNEEHk9LqE+dSJNnpoX
	 ru0z9qtaYX+Nx/H1iILMY1FcnJ6EptLwU6bTJdsNC2ERr91gApl3NCiZ+/uOylN/fug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WosHa7Bi;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C11606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WosHa7Bi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso844378f8f.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124124; x=1796728924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=WosHa7BinVATOrB75f4VYFbeBOjw137qlhO6WugEbbFclKUjxedELPqq8qhxV1s3au
         V01Y8LFdIVA/WkO0Cp+5Ev8ySzQxcE/WDI24U5Mg04253kPDrxV6BBEDWIwtVZSCk92+
         DD9ZTwDC2kYqePnGK4VV8phQSau08PNbkbh9clT0E942BalaP9MGGDO9JM3CRkSOYZoG
         WlaAC/DVOurY3hThnW5O5/8wem5CYHDtan33hsZEKWbFtkoHf7WlMCiqtNdfvSBZNgt9
         apN6G8Pqo3axUKQKfM6NIc8WiPtMuAKzESAFRD75XNkCSs9tJGmNLY4P17ODW6MHJedK
         e0yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124124; x=1796728924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=0jAEDV0BNPiZ0MCchFKGUJZ+kwZ4V+xwnnd4h8lCXWaaG0odR7iFZ8VlFqJ+gTlFKQ
         rT1j+XZ5oyOtwOnYLSl5ImnIvuX1zZapDsTrqwSNv/hCnAu8mEJGpI4P2/xgfP2DHinj
         pZIEsq4gK63mse/YLZ9l8xZC3m/mHTG3nsAasi21UXRFkUE3i8TWoMI7mAZORqiU4Wbw
         oyv2HLYzMTmZNYcDS3iV4KZkVgyZxZkKYmfmtkE8NzgVeRUuR4TZS/RadX+gFq4PcMgs
         fyrsSxGUZGp8+BYgltkCo/qFfc6FaP12KooPVNCx7hWgausWLq/tdFRJNcA5hD+Z2rmX
         ZGvA==
X-Gm-Message-State: APuU4Z/0+FsN6/0KBbMZohIQ0jcQEjL08OqbDIzP7S4jHSr5yXNKxoa+
	f5nldOKC7SKCjtC4QEnVZzS4TSAH2BsRYif13wJvyN/BU2nngYoify6RgtxmMtiUj2hClCnZ31p
	Sta+Y
X-Gm-Gg: AZFdTZeNYmlK/NIOEsYVHCdKR5dOagX42uFE56IBWJzkkJYwvX79NXIpMBFkUabQFxf
	Eb+8jJlknNZP7njxozL7ENqBIdWc0Peh53oUmVg6jI0qAAtL7aqnctglrC27rxGDuwmCD7xVtXu
	K9IaqhvmCJe8/7Y0VFbJUGl8+OiwbxRjnOQeXzqstBdZROZarZmLtCUfwl3jbiLQ+NUtOviNTcn
	PlT549cugkKYPBaVCtJoF3zMrDvtuWiAkMuZK7dXvpgc3q9uJftyO2AY3Xuq2WxNT4DHk1H4HLU
	K6ELv7OYA16Qm1fElp3Bb7suULZx/sRe2xjXAfsELYAw4XObenfgHRT8xvxHC+PLxa6fy/fdFHf
	ENAUFQfWnyQD09Dxwzo54z8YrEqW1E/lPrJzb+Kd9EI/poGWvpMNVgJu49lq6HOZMH/std1WcVa
	JMThMmHZAQkJgYJ6nHscv59P0/JIeSdAViBPDMD3DxYib9rmK5+faT36k35MTp8ZoQglmoMj42X
	hjv4Q2VQZ4nbbvATvYu1iYwY6oBv/4Oh8zNM8F/0adc7eQBijuDl9VwTe8w/QvkGA03xyZAX+vq
	5P7oyJsM2UZGXKkxijLEdge81yDTiJHpCazejE7lXsgNdBw5jQQBq+dqzA==
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr12541010f8f.53.1796124123796;
        Tue, 01 Dec 2026 03:22:03 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:03 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 6/6] nfs: set FOP_DIO_PARALLEL_WRITE
Date: Tue,  1 Dec 2026 12:37:19 +0200
Message-ID: <20261201103843.2855815-7-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

NFS direct writes take inode->i_rwsem shared, via nfs_start_io_direct(),
so they already run in parallel against a single inode.  Without
FOP_DIO_PARALLEL_WRITE io_uring hashes any O_DIRECT write it has to punt
onto a per-inode work queue, needlessly serialising them.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/file.c     | 2 +-
 fs/nfs/nfs4file.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 8e119b55577d9..0259c3a07f72b 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -1015,8 +1015,8 @@ const struct file_operations nfs_file_operations = {
 	.lock		= nfs_lock,
 	.flock		= nfs_flock,
 	.splice_read	= nfs_file_splice_read,
 	.splice_write	= iter_file_splice_write,
 	.check_flags	= nfs_check_flags,
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
 EXPORT_SYMBOL_GPL(nfs_file_operations);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 1cbb4160377c3..bdb8012f3d2e9 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -459,7 +459,7 @@ const struct file_operations nfs4_file_operations = {
 	.fallocate	= nfs42_fallocate,
 	.remap_file_range = nfs42_remap_file_range,
 #else
 	.llseek		= nfs_file_llseek,
 #endif
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
-- 
2.56.1

