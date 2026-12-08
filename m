Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701282;
	b=jwE3Xz4csywLUFfYkxCAw0srF3a105vQtc7lSYkUcrOm2VqIaCiPznSDI661hy6Q7EwG
	 Y8Wo8Sk1+lu1R44mVE6ZE6oEhlj/W6ZFP3HyOY+waCvfqQQ7YbeAvL4DHlIA7bXF2tVe0
	 avidquISHtbQlEaY5zDWA/aoh1BaH/tcL9vmY0IuEFRzzqyyAoqZlDeiIHE1tVW5p3rW/
	 8vMlh+UDUeBYXRxU9Gkqs/DKf1ylsgwHY0RcdPlisUczXEIZtlL6YnR2/eEKtK8jCnW4I
	 nWDh44nC5BasuctmgS62IB3o8vrue10Xh/p1FFdFyIUdL1Kv15N93RIldP6n+4iyxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
	b=5mhZCynjuBCNA/45IQC2qaqB67yhDz7Udcsz5UB0BikS67xCIVyeYXlhDIEyrxyL4nvK
	 mmY4e0hwDH89vHbsK0qUXeS8j3rgghoAhG+UF9nw4fh0zeIUThv1b5g4/9rtkYtYgty15
	 d+d91RjhrawsjxZINCpYmbce5lsk3ia4c2JhXXyYkOAAjo7z2AdgQZMwUqRLKNf3T45BX
	 0YRxodO/VJutpoGxzfKVEk5SX2tfFymO4Pyum+FKaWk7/IA52GJQJ1EMZgB0pfHKb9ECZ
	 VWtq21Df9bRIeHZ/UaDJ2z12XsBjfxqoGFAUNGC5uZU29KrzAr42sgPPSPDsUFUcurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDFA606A32F
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 03:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1934148a12.1
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 19:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701282; x=1797306082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=HaRDcPBburXw08nRLyABytefZCWvtSq1D0BoGmMwqnz8+1UpsKTAoQmr+cDPN7VLtD
         gyhpUQoxnHaTf+Ie0gTvDnDYkKyHFzhNCUg4z5Cp0NcvnmRtEW7XKKWEv61mgYQF7i/w
         XApHZFgQMQOWSpOKpwD8mYve2rCnBkpzjZvuEHVgW8eUidPaKJ5gznj2oIS68jad1mt5
         t0SSdKX5eP9KhSR8SK1JdpjgNKh4n1HqOyJdF9GigPaLG4hjlTnihm7mPP9+eBG1tYbu
         BpzbUYBOXqeKaGyDT+v6tY+F2Be9mTCAA1inWAUV71s5rhBlBt/qHgSUMUeCmYZj1KQ7
         P4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701282; x=1797306082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=15/IMeVWVWm1XihncRY5+ZYcJdc9J/ohVUrx51CBczx6PgjmxBsiP6Y7cKaX3SL3TJ
         oBvM9H7VpFCDzmnE634XNyKNlnJxNmC+AyjDHNiFyTbdmNpRPhoLRLEE+gh8UHvEK6st
         dXhkmLIFKkX8QV+SN8m0qJeEImRU+Y4DEXnKgkhwGBAOl/avfdcETqDEIQy5hZNoZybw
         k2BCxBJ7KDTBcXxLLYT+o4ctjRbJkVtefdOJPDN5tDdo7YROSs9yszbVEg/+LGUM6qBm
         iCMJjRE1kloK1AjlrcKSSuizLL9iIhIt2/2cwKfNTZ2cGy0zP2ZgTEquHTcnrGjG68O6
         yxXw==
X-Forwarded-Encrypted: i=1; AL+hErENTsby3LnojixHaaUTl4h7QLJ1WxYJvvx//+Cjb7sEpFpDkZSWqfUXWivi+V6/8thrJjESqJxJvmY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gw95XebSsyrfdvsdBR830qTubZQNaeQO4b4I+K0kLGR+PmskH
	OsjnoQI2wYj8MqaL2sTQTfIXxJ/KSVfpz1mtFrd2dPhaAeY0PeID67RW
X-Gm-Gg: AZFdTZdu3qmtrQyMG6FHgOYoFLay3yx5ocNn/Sj5sbnfnxDpdSxVGRtSTUOROd9dMsX
	Rn6Bj5d5+M4sXKCRvcpKXhAqHkToth31BW9BwoZoFDUgtAIwZ+G9Hz3qPKppFWBYgoUTtXxcru9
	+XNeTKhFPb6TvDM4ogiHn0m8VNC2ZJ5B/V3+D1bwhlpC47XnY3OFFfHezud8QKwcsxmt5c9oWjr
	MkDNHBX/qAL4co+hu4ExGD9JxkvwAeA5ZNLHdbW6XeRwR5b5504hF1lGVUwsVH7SGORggwRew9b
	nNvpjYMyp8/CdACYJfwOFLzMSzjF1b+Z1B7HxVMAy+tYweAgtInsKiQZcVwK2wlnMcfy+5UL+Ed
	sBAaWbrU0cOVGHA0lG9ikspk1eecI1OFM2EkRSxLRjIvmNsGp/bhNiUGY6jsuf4/iJ+Et9kx8Kp
	+R9AgK8uuO5XNTfcCPRQrh/Wsk0esEfLvlE4wjhTNY77KvoFKzMsq4YZL2RCjTGcvZ93XdEDYKi
	Vnw8vyKDUn7YBlG2aAJEXwh+wmF5EQsyjsvsQmeQld1rHOW5yhFfRCHuimZUByiLvkVk8vN2M7o
	RpWBv46YCKTUk6HXWI9iXzCMRF5LqOB/GygSTuGLzhFUeD9ny8NBq3aMFSEj
X-Received: by 2002:a05:6a20:4f1a:b0:41b:5b56:2474 with SMTP id adf61e73a8af0-41b5b562821mr274466637.41.1796701281744;
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237bb41bsm5565747a12.20.2026.12.07.19.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: factor the mapping of one pNFS extent out of xfs_fs_map_blocks()
Date: Tue,  8 Dec 2026 12:41:11 +0900
Message-ID: <20261208034111.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201081728.GB26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-1-6d85b1388739@samsung.com> <20261201081728.GB26856@lst.de>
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

On Tue, Dec 01, 2026 at 09:17:28AM +0100, Christoph Hellwig wrote:
> > +	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb,
> > +				imap, &nimaps, XFS_BMAPI_ENTIRE);
> > +	if (error) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return error;
> > +	}
> > +	if (nimaps)
> > +		xfs_trim_extent(imap, offset_fsb,
> > +				max_t(xfs_fileoff_t, end_fsb,
> > +				      XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) -
> > +				offset_fsb);
>
> nimaps must be non-NULL here (I should have spotted that in your
> original patch adding the check).

Thanks. v3 drops the nimaps checks from xfs_fs_map_extent().

> > +	*seq = xfs_iomap_inode_sequence(ip, 0);
> > +
> > +	ASSERT(!nimaps || imap->br_startblock != DELAYSTARTBLOCK);
>
> Or the very original addition.  IIRC we used to have a corner case
> where 0 nimaps with a 0 return value could happen, but we fied that a long
> time ago.

The ASSERT loses the !nimaps part as well.

[...]
> > +	if (!write || (nimaps && imap->br_startblock != HOLESTARTBLOCK)) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return 0;
> > +	}
[...]
>
> Maybe keep the original flow here that leaves the alloction is the more
> exceptional path in the branch?

Will do. v3 keeps the allocation inside the if branch, with the
unlock in the else branch, as in xfs_fs_map_blocks() today.

> > +	error = xfs_fs_map_extent(ip, XFS_B_TO_FSBT(mp, offset),
> > +			offset + length, write, &imap, &seq, &update_inode);
>
> Passing the offset as FSB and the end as bytes is a bit odd.  I'll
> see if there is a good reason for that in the next patch, but in doubt
> we should avoid this if possible.

The end was in bytes only to keep the byte comparison with i_size that
xfs_fs_map_blocks() does today. v3 passes both in bytes, and the loop
in xfs_fs_map_blocks() turns the end of each mapping back into bytes.

Best regards,
Daejun
