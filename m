Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181339;
	b=pA5P1ssXHK2S57HOzLNGHPZ5nbo1FyjCezEUW+Pt8kHyWaSe4OKCpzNW4hUM+B3BnnVL
	 xI5l1rqLd1rmfQXmlgCUNfEgew0QsCJ36tONR4SRQbc6IGOra6NWTkifY/KQ5xlrlkjd9
	 FH0Pn+hjpQRbkJg8zanQK0C9RleQMgXnIDLwddeQi6DGN9izWqikeQ3lwU5U4S1HkDJYk
	 h3tFD3lRnu7LNE7t34srUWEoE0cjPCTAhdFnXP0YwEZgmbrTPOBHsSPnO0IKG/fFHscjo
	 FuULjNKVZCs2FARSuV2VB7B3GZAzpySd6dQQrWlQyURseQW8NEfra0jyUVmaqLHoZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=fwjFakM3nGIRXvAgsdVjlJt7mT6b13QeFMQgnLiSmLgs2uVe1pqyvxRxd0exrEcVzhfr
	 xZHbTc5ZepOF0Wi5Cyo4iQhJ2UNsggo1SvmIwptcApKr3sqShi9O9eAHSbQKjohY6OBnG
	 jV8RRksRy5DEIbMPwiGKsjh9GfPAdXbY3InDjub0V98+scX9uqADyOBpjSdvRA5RfU1X2
	 T2glkrnymGhJe/aEmgOxWFgKNccgxWtU12/ovwYx7pZltqiKYRCn4hbbnur99QTot3prn
	 EhdsylHlsB/nscBuBKAhCQBPbktlSAOxid0LUVnmm4a4aRb2R1Xu9wW4qbdru7E16Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9AD606A329
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9AD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so11920038f8f.3
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=jSh4IV9kw1rQqLhnlXNK+HgI8y6TD7OwBREQqZGHhLF1W3/qH3Y7rqp5gsAyGwm5Qd
         FRJh6IHACbcFkx0XtLVWcOqvNhIuXGuHZ6eRqMm6HmcnFrL6Sjn9RjmSyXHjnhCYXWhQ
         oryWIJXJtNsb+SLff0DUnWZQw8Ozc+NcIr2i50GviYZ08hKbtaYAAmAeX9VPOua0bOui
         9D6Hjux+We0LrZwSDZi5pbbsYFbYwkwWwsfkK87opJnarGlFUcJ2mj54/IF+z+U6QAWL
         LvW8FTsu/2yz7w8Y8tEoU569gL8KD0QOM6rZ/uHL+OFkMuApmfD1tcYHYQS9e2H24oa/
         rmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=07jO78kA8pCEYAQILkV9jF+qZ77cBX8fDwo3T26HV5SINXJLWVyi1jLilEsB9KgKCr
         dW0faKB3/Ltt5AMqUbWhrhxqYxSaQJaCbj3t4TZ+kSI+kgm2vjzmpNkgL2fzATx5RXdo
         qJtgA5ozjs2onJzc7iT6pdEQwBJW57IDLbRbo11Oih+DSQe2ybqtdc18vv5Zbzheacnj
         BucntAFgJ5/rhE4gRQJoUGUkX/Kpn3EOr4IMCXtVCg/B/KOqmJ76vRd0CFUg8bcDJ3gz
         2S2Mebgdi9kXj8q03bpm1uJMkgUKcijb/OQXT3wv00ZnzOMfma31OSyyceooWW2nROIk
         PTwg==
X-Forwarded-Encrypted: i=1; AL+hErEDa/F4pAw+NzZOykSiTFbiNVBORM89dKDrckvM7UyaryTMSxZqv1buz/vS3ltwaCyH1eVk+1ur9WE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sd8Na8FeOlsp98ETFr+IYkWw7AZog5DosNGiOlHCED1njSjLK
	m+mgGCBNpDx3vKtPu/xQhDan9+S8ALf+RDTbeg4edxrbYLiPxnqgZqma
X-Gm-Gg: AZFdTZf49Nz511cWnrfcMNYqI/Yhg/2+ObqPqxntqzGOq0+5QUmoCnM5wfWaBQ/1qLU
	P0of99EIk1G3csrPJ50tcDzT9jjBxISKUgXcnW226+lqDDVY7CDlzapvBn5mpbDi0WbPjf1bZ9T
	Gda6wIcunW+h24zMWepexBGL+VKDl10nymqneLqN4cRRFZ7A824Xj1PJgNTgmW+DEoO8RQGJuyM
	yzmdfz55cIlHt4HCh3mGCheiCPB6IXVFr7HUjg1C1FKkv855fJOH/tO8f90r9hMbr2qIZOTgJpR
	+ZAdnEQepoccr1y44Ub0EcjK/iKY5uUvirTDNio635ew6YoIBjXQglWCSbYxYEJzVWcUViQCVDy
	4EUhr8FGumac5rnuDSJmrxis4Lg7KXweQGMOfNM8IrWgAAqQ8XPSpCenHcFESJYHkU7mg0MycXj
	HoBhSi232Od8u4Rn1wNnDZloBD9odCaZjhcgJPIWU3DhQE3I4Nz8IaTivwB+mM8crotinVMA1xa
	681oz29CVSDwwvoeh39y5qoMF2YQNGz5ZyqE3+kIFc0bm1+Q960CDtiugA2XUP/DF66Tnu9V+De
	tUoBbDbv4Y/juEG1vV29WI1OjnuJ1yMGYAMZpw==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays

