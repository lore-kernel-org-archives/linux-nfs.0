Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957838;
	b=Pwa8oMkidoxKPQzRP9GnVG+Q7fA8BN42tHXqb9nIiVXWYwW8lCSHBUhJ7IlWjYGiBHN0
	 fk4Qmytt0iv8gJdNMyoowcAhxJ2I35HDsVm94x2IoYJjY+AjbrepCBgzaBt51iycnae3I
	 IUuUFVV5WONvPVtlKDHzYFm5LLTe7Nh17lK/cVFaldubjVP2SMW0WoBRJS+0i0X3lh+Xh
	 L8OK3cdwzUmfunDCdFjTrktZ4f0rBA6jpTBuku37VCF/biZx7g7exnBmFnYDu17UU2fUj
	 D0cvPYjmGwE2uyNBPaPbv26F/wOJy1tmYouaCBSFfSSyx/cEJvOHu3aSJXEyZXj/arQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
	b=G+qqrhcT5NE4U7/Rqbo0mNgRGfqBA88eyvmsJ9CfxDyVgf82xJhY5p7jcTo1VYlmZa4Y
	 kEzRsIfMOrFf/fY1udMRdOxFROO900dhC+nx3Er76qEwEKU8nSlPLO8yfBmcwDNlIDhQh
	 MrG6hydEtMpvMexSW76gNCoINKsXhNjvtTLr2JbgKwoqe5TFOSjp8ky0q+KNXKKFbuSeZ
	 fDVeXZnVf3Hk7L9AHUQK9BmO69gBB6rn6BXAUOegtnAJ57DL4M10XrwXZ6x5IdWb0TzpQ
	 2/yFWXvWNyMXp4wsW2nQRO1w8avcNklYV5CKTHe2fdV5aE6GJ+Yg7dIeYPIgBaiVQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89674606A32E
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 13:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89674606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c08539c827so7409889e87.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 05:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957837; x=1796562637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=q2f9UMwH0PYqycAYAj27HNkv10Mv/8pkPhTpxhgaM2guXNxhajrE8n83Yu+Y/19Zb+
         jhxWP4qifxcquuJtVf9Pc3mwXD/tflmNPxE7Jje9RPZzdEQvFl4ZCMPyUDdkCjWtUGch
         AE+ZGdpGZL80na3dxFgMAe0D1YK4bQ9axJgqWQ1RrISDd/QeDMyvXKSdxLrN0Iay4Y5C
         pAobbN89q2TcxdlQQQoPWXpirJCR+Yu0IP7vXHjVnyWSzvydmiweUpEzIEZl5q4lbmzz
         MBbpJsyNO2WtE9ybqtPDeFfsMUxcvi7WVWDB1wxqCb6GeqbqfrtYw1uwUBev44Uy+of5
         NZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957837; x=1796562637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=kqFnfvEoDNjGgyaLy+vGR7eUyUhMjs6yhqNN+aBuHRjtihl+2t8FXsxRGZmqkNC34N
         8uvg1DqtqNYVPpbn+fv6I9nn46bvZCinKZeGAR6/9YRfExYdXXF5jDrWXdcvctceIjiQ
         Yh5fb/6iZnmzhvAVwbeL3/Ucev6x5UCSNEu6v36bAHzS5M5Dg97nK0ng0Wl5cMkFW6Jq
         wKujkyIouRpjEf+v0i38ncMhQD2u0mMFLj6HoJlJbfGS6LmxpcwWSUtr8bftIvADzEUm
         WEVbB93k2j/zXtsJg244OqfW5IDvHUGy3+6KRlRATq69ZDwLNSnGMSDOr01rPizaS3V4
         nhtg==
X-Forwarded-Encrypted: i=1; AL+hErEwNZXwxDPtq701UN5VOZoriYmK42jFoMDZXJ4sMb3Zzrhx1UsSTT9auzCpfa+ShNGp+yFN5seaTjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fX+EDr7s3/vdYtViPHfdUaJvfLltOqgtuhjVO7UrhsVMweK7y
	W4s205uPEusfnjU8gmGvLtePpXGqbHnQ4FUUWCW9r4yC0nIzP2VzpmQo
X-Gm-Gg: AZFdTZdxyjknYMlEYP0weXI53KWUeMMocE9REn/2Ier8SSc1LzkM7GQ1piRhEv+NPmg
	U689ZOduzpp38IKktSZSCvTmGPRBxZ0/WUw3QTHEAdnEd95H/fftP7uGg/1HHT21EaPdxbhQ7bL
	W5r45IsTnUNwmJfSsqF9JwsGIgBDadK50TJ7JX6AXPfI2RUonRVoFWNVtSYXrSpzu4HfxO4JEiV
	y3TRhke7t8yV/PcPX7DRAyddfQboOJKWqU6rbqnFhJEWYXHLtxaUge+DZmL14/uEqPOh0dv+ibJ
	wIMXTsuerypkWkhpja4KlgKJa2YtuInpc2y51I7QfFV5jaGDb7H7VTYPAWqnbKyiHJ9d72k9ynE
	lY+s0qJ8Ri7olNHvlcVZ58NFTDRSprunlX8V21BYddh9yCl+4OQffRuWtwUel8IM/4awbxUBf+r
	6fFe9iN0C4vmsRAA+bY5gl40/zGEpTXOyKu514zKTqfb37r22ELRPt8VCFKVf5k/am2sR8u2rWa
	bC0GKzWDBka9ugMlKpurqMqcHDN2kbgsT9tZqMPY9F+Y7RvZA/Q8X1PHUhiJ6uLWJTlI7LEAwP6
	mQOdLHz8tkp/5D83MInvtFoO2mFyB0MUlyQosZHHj8NZdKfi4CQ7gEYb2DXq+64sK9l0c5fgXxV
	oSgnE5LeRF9JluIABLGUnfB8BAswp+SldH2K7+a7Z8BFRK3KIOStS7dRFYBQ=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr2805257e87.36.1795957836439;
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxeelhjcjzleaeka-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:297d:e668:90c3:9a3a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm80640031fa.15.2026.11.29.05.10.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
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
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Sun, 29 Nov 2026 15:10:24 +0200
Message-ID: <20261129131024.92875-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129024233.2361718-3-koray.fra@gmail.com>
References: <20261129024233.2361718-3-koray.fra@gmail.com>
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

On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> +	if (fa->flags_valid) {
> +		/*
> +		 * Assume that if the filesystem supports masks it supports its
> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> +		 */
> +		changed = fa->flags ^ old_ma->flags;
> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> +			return -EOPNOTSUPP;

I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
keep working for flags that the rw mask cannot express, instead of
failing with EOPNOTSUPP. A sketch and the reason follow; would you take
something like it?

I ran into this assumption while putting the may-share flag from the
FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
flag is read-only, so it is reported through fa_xflags_ro_mask, which
the VFS fills only when the filesystem sets has_masks. My series
therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
(QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
work.

ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
(DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
without losing chattr for them. COMPR on btrfs is the case Amir asked to
footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
fail the same way, and the footnote would no longer be true. With the
fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
it has never been able to set these flags.

The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
that the rw mask cannot express, give the filesystem the full
read-modify-write request it got before masks. The check quoted above
can then never fire, so the sketch removes it:

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
 	if (fa->flags_valid) {
-		/*
-		 * Assume that if the filesystem supports masks it supports its
-		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
-		 */
-		changed = fa->flags ^ old_ma->flags;
-		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
-			return -EOPNOTSUPP;
-
-		changed = flags_to_xflags(changed);
+		changed = flags_to_xflags(fa->flags ^ old_ma->flags);
 	} else { /* if (fa->fsx_valid) */
@@ static int fileattr_set_convert(struct file_kattr *fa,
-	if (old_ma->has_masks)
+	/*
+	 * A masked request names only flags with an FS_XFLAG_* counterpart.
+	 * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) gets
+	 * the full request below, which the filesystem handled before masks.
+	 */
+	if (old_ma->has_masks &&
+	    !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
+				  ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))))
 		return fileattr_set_rmw_to_mask(fa, old_ma);

With it, all six ocfs2 flags set and clear again, and nothing else in my
xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
filesystem that sets has_masks must still accept a full, unmasked
request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
has_masks on set is new in this series, but the documentation in 5/5
would need to say so. The other way I can see is to keep the masked
request and pass the unmapped FS_*_FL changes beside it, which needs a
second mask. That seems like more API than the case needs, so I would go
with the fallback.

[1] https://lore.kernel.org/linux-xfs/20261102193533.93690-1-lauri.gates@gmail.com/

Lauri
