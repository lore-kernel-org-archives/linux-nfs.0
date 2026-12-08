Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701293;
	b=T0Wy2flcx99CRBgdeBECKJPiMnF8TUU8zTNpoNW3VnGuMb5vBQb1FEgCdQiKprxyt66r
	 6O8IC3ZWbllhMMOtOSu25L/T5X2wAV6xsf+Shtwrjgig2oqW5t4/Q0gV+CYungEvAShe7
	 hlnS98mXCXOyA/fJJu0XlsR9JGkxO5mss+wHImS0KMyE9bASpAfTX0E5Dj+xMmoF+hNaI
	 ZheP4fXQjkCdyDDW0se5f0m1Y46a41cRWUsPzK8vQOpjKyCQpXeTpIRCo1RbKgd015sZ0
	 VDxWSN18fsSviRCsucmq48p7dSfx0XcoSr0U6rmla0QGCySZMObwjndgXGXVqgmCpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
	b=Z6503y5eKv9QwXuZm7W/ksO56RdRBQYL91Gnywnu7TIApWGoJWMgoOTPqT80Bhd/heuU
	 tmKZuCtn/VkHSjv+L24t0+MLA08W5Ev7BzK0yn5m7dEHiaJlsauIwwtmu8y8uFH43spcc
	 7Fmb2zxwx+9u/lLmwNldMwV43rf6HKa7kwYOrHjPlbP91Tm2PvX0F7rTrYzZ5iOzLR1+E
	 J1fl4dlGb2/dbKqyB3ybWeVucIRmV7jB0Ag5Z4iN1/QIsN/93rb09SY4ULVZwptY2Dz2W
	 fXyNyJDtEW1pURxvci46pCS9tQuX8gBAFr8MQx8ZqhC7vLAqvc8sBQAyKN9adNgOu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0eCCtX4;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36686606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 03:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36686606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0eCCtX4
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3204239b3a.2
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 19:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701292; x=1797306092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
        b=j0eCCtX4XV/M+9HgXXtg55xnhTI8o6tbG4fPB20U//Xshf+L4H+pUprN3/7xVC7udq
         e3/HyN4AY6PskSXHMC9kqy7MyCq+QUmzr6eLNBHm7F617WxonBYH/JUrQnWx7wuyrlyz
         TjnoWwRrJHKkrRPNLQf0CSuoEMraOzZS2SHXt1ue7yfBpOeBf6enRp66H7/62NohLust
         GZviSXftSgSV2A09lE1oVHgblTty1LsBCIu7MnKrvu2HXerkqrQ6ipx7vOAKXISNbW3D
         8X/hO6aW62P0OKvcP/r4a9ZkXVI9RcF+RCIj23r3rWflQkXbZjDZQafTYZ7SB8/NP7A2
         M3yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701292; x=1797306092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
        b=Ko+YIQ/sPRg0ZcHXoJDzmMSz0qPG4JYP9rgSryvCm60RvKMsNsGqqrAjh1W4fG+HVJ
         +X0YKlkSEMXqLA1IJY2AEDhih2FEOBFlHZqFSUA1f2q8BheS8zjal88uxK4uyTV65i1u
         szP26GW0kouVNla5taro98loR995+dD9cYrVhK898USrXgKjq6Ycv8AvuONkd0IJkhet
         88woycoZVHjQmNLchBld3PLrrQH6/ynH8EwOMHUAPz9bxnmzBufxa8pmfiRquVmtzjOv
         tlUuw/1qdkcRQ7HK4XEVeP9GdupYr2FUEkbn05azEdHB6/BatfKtpHqFXcCoGJqiVvrb
         9Lrw==
X-Forwarded-Encrypted: i=1; AL+hErEMbA9TPB82LKs7eIMndQ6oH3LCRwLu2SdIsjgH7GHBbnqdKHi7yMGRoK6vUbW888tErV2nHcWgqME=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E0c1hqxmxfcpf1vjlaVW2kbtyUYDKUK4iq/RhzXQg7t0JFO7A
	57Xs+QfydsA7z/+SQ5Horja6zVl/tQGPQMDRqnptsEOan4LaO5GyZ9d+
X-Gm-Gg: AZFdTZcc1dA7fNvKIkSyBMm67aDl0OyZVc1g3xypNR5Ns8+E9QJfh9w1g10tDJWVOIq
	6hiygmhi/ZGtYdVPd5Olty+ev3zVlHfC1LdUVE8tdI61qU4QdbrEtMAK7bAc5n/Kk1HWJQeshR7
	zc6VdfQzfm+/Q8KsBT82OA7G9+y7gLU2Irh9+jdF2Evqa5mclxNluRCjzWE+Aotx6rlVHP5ZaFf
	0y/ARRAyNeJeLG5FMqdwO+176Eq5Z6bUei5UeDHpYmtDAvG7QzdMp/ztKMpERRsQid//cPYsPfz
	PjEssQbUYhrUrZzhFpHY71wf6W5mcswX1Nwxo38OhGLi54LeXa4P3nCh+wGxVxFZVinoD/o6sg+
	UqFFKNYeWsKzuiGSC2vhCEqlG3IAXooh505eyWfY76wLxEUCmevb1dMbpvKzx0eSFaQNQDXxwDj
	d9yBSpKwfq/KmA+cGhwFWzGGjZCkJ+HMWRnItBawWHdCoeMNgDPF2/nm32bSfaUUwEGxGqRxCMZ
	QoB70IMl25gjLX8YV01f/3wnDnMBfX+id0flKVU2gbarDWEO6OTBgDPQwtgTFscrmP8WKG/PYYi
	e3cVhB5tN9t1kU8ie94Tl204umqx379//uA1Z9HvWNxKgspZSbJ0+PP+hget
X-Received: by 2002:a05:6a00:f8e:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e275e14b16mr3637667b3a.47.1796701292341;
        Mon, 07 Dec 2026 19:41:32 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm4090482b3a.56.2026.12.07.19.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:31 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] exportfs, xfs, nfsd: map a whole pNFS block layout in one ->map_blocks call
Date: Tue,  8 Dec 2026 12:41:22 +0900
Message-ID: <20261208034122.19-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201082453.GD26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-2-6d85b1388739@samsung.com> <20261201082453.GD26856@lst.de>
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

On Tue, Dec 01, 2026 at 09:24:53AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:26AM +0900, Daejun Park via B4 Relay wrote:
[...]
> > lockdep. With XFS_DEBUG, generic/013, 075, 091, 112, 127 and 263 run,
> > and 075, 112 and 127 fail with fsx errors as without this series.
>
> Interesting, I've not usually seen them fail with pnfs layouts.  Do
> you only see this with DEBUG enabled?  What is the failure mode?

No. They fail the same way without XFS_DEBUG and without this series.
All three end with a Size error: fstat() returns a smaller size than
fsx wrote. I traced generic/127, and the cause is in the Linux client.
Its fsx run passes over NFSv4.1 and fails over NFSv4.2. I have not
traced 075 and 112. Over NFSv4.2 two client issues show up in 127, one
after the other:

- Size error: with delegated mtime, nfs_getattr() starts writeback
  but does not wait for it. fstat() sends a LAYOUTCOMMIT for the block
  write that has completed, and another block write completes while
  that LAYOUTCOMMIT is in flight. On the reply,
  nfs4_layoutcommit_release() calls
  nfs_post_op_update_inode_force_wcc(), and i_size drops to the
  server's size. With Lucheng Bao's "NFSv4/pNFS: prevent i_size
  regression while layoutcommit is outstanding", the Size error goes
  away.

- Zeros read back: fsx then reads zeros later on. It uses
  RWF_DONTCACHE, so the read goes to the device, and a NONE_DATA
  extent from a READ layout taken before the LAYOUTCOMMIT hides the
  block the client just wrote. That is the case of my
  "pnfs/blocklayout: don't let a READ layout hide written extents".

With both patches on nfsd-testing without this series, the fsx run of
generic/127 passes twice over NFSv4.2.

[...]
> >  static __be32
> > -nfsd4_block_map_extent(struct inode *inode, const struct svc_fh *fhp,
> > -		u64 offset, u64 length, u32 iomode, u64 minlength,
> > -		struct pnfs_block_extent *bex)
> > +nfsd4_block_iomap_to_extent(const struct iomap *iomap, u32 iomode,
> > +		u64 minlength, struct pnfs_block_extent *bex)
>
> Can you split the refactoring of this helper into a prep patch?  That'll
> make the real change much easier to read.

Will do. v3 adds a prep patch that moves the conversion of the iomap
into nfsd4_block_iomap_to_extent() and changes nothing else.

> Also maybe break up the nfsd/exportfs change for the new interface
> into one patch, and then another one for filling in more than a
> single extent in xfs, as that might be useful if we have to bisect
> bugs later.

Will do. In the interface patch, xfs still fills one mapping, and
nfsd calls ->map_blocks again until the range is covered, as it does
today, so the layouts stay the same. The next patch lets xfs fill the
array.

Best regards,
Daejun
