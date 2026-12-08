Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717846;
	b=PevCUrwYHMxvK+u1/byxyJbyZ35xKWdoNLtb1n9Yd1gdMoE7a6jQ8aTE4JyJ4uOr/npP
	 TUWgm08dvF55FSJbRU0VkcKBhiFkGl4vVZZL6qDNiH5srXCXSnHWsHCocw+A5dRrmjAnp
	 5JQf+qDKyPevrOORJtqzd8BoRCoaxjDBVvt7ykNiDW2pW8ssYYGMbZ1m4hxUHM5WFuqft
	 1xD7+tn5Ee3ZpKYt4yDqxfZIoem0FLAsxPUfBmWMaXKXsMIy8CewMRoUA3C9qtM2diifT
	 K6QeO9ydntdqtbfzbn0Z3bkIqm9+uP9fq5rpT0e8jiNM1Q0sJVG3caAOTSBxOxxsB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wIxvteRZlBtRY/m1anWmuOUjP/T7QnjiSnZS7D3o+sY=;
	b=ysdKww9iqzo2k4YreZmmpxjTAWToD293zfbjnnuDVdZQEFmnIsNfD/KjttwbjemMM0WC
	 ZF4FJ/9h8DuLTovCXQj2Tcr6YWcBTt/OrEtsiZY+kE5Ul2KgFNgpEmA5GGMNoEh/d5h5d
	 v0AuBRuHRTFUMQIdHOetqmB8c81ztm7TYs4qbnCOSXZL60FmGH5mxJt5fVAbh3mnKWx7T
	 i6wzlBC+WxmTWGw5wAmYH+H091Q2J4A+deocHYJK/Z5eBovuXJunkeI8uLVU1w6dpfuKa
	 ysN+L+Do7qzUp/vhMP+hMPSqS1xFkkvxV+03C0m00QZ/WjSFRBd+TyXAIu08pfHRVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xK4ZLdbV;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E1B606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 08:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xK4ZLdbV
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so838548a12.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 00:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717845; x=1797322645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wIxvteRZlBtRY/m1anWmuOUjP/T7QnjiSnZS7D3o+sY=;
        b=xK4ZLdbVCcMHblGth2RO49+yUAKC8hvUM1ZABzPKEamGPBfWQhjl865tTKbpm1RWSD
         BkCwtfUAiKPkui17iOJL2EDyaS9eByPFAwMYSWzIxNU6fz/M6qXr6GwCNVR4IuTQm4ck
         Ht1YDP5QQheJE7oL3aX4iCKrRCpJicgyIVzX4CVPnzxV41fMxDSz2QG2lPIQY5Qt3/Sd
         d35qAvNuSQbhuXV6edLaA/VLTuwaWPvZxleFKX+DJbTJ7gL4PYyfi59SaF8tmba3X6NW
         9/NLb/uBFjonkTWQ2+pUKxJRNl5Ak9IJtCjTy9ZSC9H+gjP4CPAdJ21xWNGDK7LdX+A4
         F0JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717845; x=1797322645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wIxvteRZlBtRY/m1anWmuOUjP/T7QnjiSnZS7D3o+sY=;
        b=hSspzX5BNNYjTKNZJjYX3XKVaCw7EKRunBZc7vwKjQuc2Mb+fiadlABWIRdzcGx1F6
         MGLE7LhPuwuXfMxO/JTbIXf/nouamL8Emd7M3BD0RJAqBk8yp8S7+8jAIMw7KdIKmkSU
         FcmplEuARwN45kbclA7eWR31ZthRYDgJU+eAkquET+6vk1Y1WLzJMiPN7LMBjkCPG61u
         2MqwC9LoQL5zXFXHRZ/al1KZwCEnwtuhsevHgqg/s35f+l8Sq/B0LwyiGeLW/CO/ov+1
         1aCVTxlOLzHRild+joPrzGKJMC7JIM7u4VgfhsianAUftICmqrGK01tv6oh7PcimrdNb
         8tcw==
X-Forwarded-Encrypted: i=1; AL+hErHVWju3looJB5VU/8tR5Wi1tjCzb17hg+QCcQXtQJaifCABflpbng9UBqI2ZBcMi7vC7tMnznqKiy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SUjPJx56b3iMjjvOtLmHTE5XyFyC+meE97umEnNUvVeML06MO
	3RYq3V0SGw/BdHtaRt2RPGFk21fw0kr+q8m1cbrlhFGiCle7pvR9zpa0
X-Gm-Gg: AZFdTZd3SXMKu2JGwyUlhubTzcgbJUW6esUKQj353WBqQ0IKOQNWNkd7GeJ0Ns9jZFe
	VzVCnB6SbTDZU7Xr16qj2hr/t0HAPtxBPLzRnv2YKxAd+2QSRDST4BeTggyYRLWax+KmInDrbZ6
	0KNvPwobQr/U/n6RJYA/rgwaz3NrvW7BExRRS9g1GSGYoLCCnozYcrig8rDxqIcrDMOPTga7yU3
	LfmLYnSFAg+uZPNTHsXWZkdur5XMC9t2yWw0UwaP9L+lpslSr3vLF2+Q6dhrTvuipbzmONC8ES7
	rWqBPj3cNIg1U+nUUAvhJ9b4LaVPe8BThlIVzlsfZQ8aAewNNZ+RK4KMTejXoikFpi5jPrOdRR7
	oX7zjaBinvzxJCn4n9xJ9zXLS96ebZTe7qiWSyNopAmUwu7Kxuu0On3mUpdb276PvjrX3cwYxk8
	KnRIgR0kzuQJ66N6HL0cMMkE1ec0jA3L+pePU2GmtAmx2UHGBYzDlsXIjP3XQfIjYP5PhfRkBNJ
	gupGmqfo/OMpJvV8C1hPre7YwqeZYZK6iJW6I1916AibKe5VzigGYjT3kKL0fASAIeED7h/k4Vr
	H07JGPgSpuqx5lqQwNedlG0NKinvaw/cWteqYWSzylMB9EmVmB4X8H7jrBo9jmAYxgygmwuA7A=
	=
X-Received: by 2002:a05:6a21:4983:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-41561f2bff4mr9873491637.38.1796717845121;
        Tue, 08 Dec 2026 00:17:25 -0800 (PST)
Received: from localhost.localdomain ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm6477579a12.7.2026.12.08.00.17.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 00:17:24 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] nfsd: truncate partial GETDEVICEINFO replies on encoding errors
Date: Tue,  8 Dec 2026 17:17:15 +0900
Message-ID: <20261208081715.61050-1-dwdnlzj@gmail.com>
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

The block and SCSI GETDEVICEINFO encoder reserves eight bytes for the
device address length and volume count, but fills them only after
encoding the volumes. If the response buffer runs out during volume
encoding, it returns NFS4ERR_TOOSMALL with those bytes unwritten.

nfsd4_encode_device_addr4() only rolls back a partial reply when it
exceeds gd_maxcount. A client can negotiate a small session response
buffer while supplying a larger gd_maxcount, causing the error reply to
include the layout type and eight bytes of stale reply-page data.

Return RESOURCE when the block/SCSI volume encoder runs out of response
space, allowing the NFSv4 operation encoder to choose
NFS4ERR_REP_TOO_BIG or NFS4ERR_REP_TOO_BIG_TO_CACHE. Truncate partial
device-address data whenever a layout encoder reports an error.

In QEMU, an unpatched x86-64 kernel returned 12 bytes after
NFS4ERR_TOOSMALL for an undersized SCSI GETDEVICEINFO reply. With this
change on nfsd-testing, 16 such requests returned NFS4ERR_REP_TOO_BIG
without a result body. Four GETDEVICEINFO requests with a sufficient
response size returned one SCSI volume, and an NFSv4.1 mount, write,
read, and unmount passed.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 8650b8a05850 ("nfsd: pNFS block layout driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/blocklayoutxdr.c | 2 ++
 fs/nfsd/nfs4xdr.c        | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/nfsd/blocklayoutxdr.c b/fs/nfsd/blocklayoutxdr.c
index 90ccc07801..23807c16ea 100644
--- a/fs/nfsd/blocklayoutxdr.c
+++ b/fs/nfsd/blocklayoutxdr.c
@@ -126,6 +126,8 @@ nfsd4_block_encode_getdeviceinfo(struct xdr_stream *xdr,
 
 	for (i = 0; i < dev->nr_volumes; i++) {
 		ret = nfsd4_block_encode_volume(xdr, &dev->volumes[i]);
+		if (ret == -ETOOSMALL)
+			return nfserr_resource;
 		if (ret < 0)
 			return nfserrno(ret);
 		len += ret;
diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 0e69588d75..de67a63f63 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -6115,6 +6115,7 @@ nfsd4_encode_device_addr4(struct xdr_stream *xdr,
 		 */
 		if (xdr->buf->len + XDR_UNIT > gdev->gd_maxcount)
 			goto toosmall;
+		xdr_truncate_encode(xdr, starting_len);
 		return status;
 	}
 

base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
-- 
2.50.1 (Apple Git-155)

