Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812338;
	b=CCefH6oq1nmp/7SA54w7tQh0pUxTvhLxuVc4EAP+PPmtNVZG2qUfiaNKAjQf+uAUDc+k
	 iatBgMHzkeCUd6tntT/b4TtssFTjplMFeX6PDswpWnxafYrgWLLkqzRLyl0j6JNvu6v34
	 8NGK9D7g3i84MePiu/mS6l/6nB+emuBNqN7hETpsTpNRSfNZVWbDR4CTl1UIZmmLOq7HF
	 4VNFpgrg4WvnRL2bSXloe0pd7AeqZMpLreS3C3Oh+2kE2mcUkc5KxlteDhr6GSn1+ZNel
	 IbqASF3y0fQ4pcwcRZvuKHaE7n8d3r+kYkiz3OYUZYXVrL6k+vx24lWJ90ft7nH3TRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812338;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fJd1LN8G8Z58M9U3G/oG7XueYVPtpL0vtqQvrEZvD3s=;
	b=n/ssCJwDG3M2tGWXGBKPAgGfQ3nczf8fg/gm5upR4hTARFzHZfcmhV5l0htu7te+7IR/
	 zLVDkADUrK3IRAr+7+yiDyqU1joYXv5d5n0nbhs9lf1CdYVwiof0pquhOAjVbyxPyghwG
	 P8r0R+BCpZ5KPFog84LtcwpqfbUZ1Y5WerNSqFd5ZR82YdSrKhYc2zYT1hf/ftw1tdcE0
	 cXnC8p04FnzKH4d2wuhHv/xlbxPH4fYndXYK2pcNLgDxMHdTW1pmabXA+Dv+cL2bz4wlp
	 pl6+hUpFloMDn/l0y7zDhPJrXO4jKJ2xfMqHoO4H4QZDSquUK9rLoqsyo7FZDGGC7gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmO7Zcjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6593F606A31F;
	Fri,  1 Jan 2027 14:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmO7Zcjz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798812337;
	b=ON8cIP3v7wnMNd6gSrUQVplcqzUI1ASp4tMzrmGAziPoPBU1SJr/yb5FPGvS1n6v5HfE
	 f3x4EZa1wT6iKO8IZaLrwVLRgqcbDOQs39IrMhfBA/AtEuthPkygNtlzwb31to5gT9VgQ
	 b27987mvK3DfQ44HBoWKjZLSm5ct2fX1uTWYlG1yreT63quu+A2BAdKw31kE9p1F/25xz
	 7wyZ+DFMd7rzwWxbCWUY+jJG1U17XIExcmQk0awLr/VpaEtmo4Sp2OezkpfrbZazU8Z/h
	 SAnQR3ZTkVEmzKC0KLE+v/iJS3Tn3ELfyvFBmMlkuPm1OX3Np23N2VEgBAoRcp8QJ5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812337;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fJd1LN8G8Z58M9U3G/oG7XueYVPtpL0vtqQvrEZvD3s=;
	b=JWpll5jLNz/Lpkzh/OxbfA2SQJB/gl/dkS1sDYYeKyq5eDNCV+cMhf40FnereAYMXcCf
	 P2XdHxVqXs3szJAhV2QsI8HvXTcCtfwElj4T7lYxmc12Q36s/kfme4+2Ub975aIG6Ug2q
	 qv3cM/3yeiKIgwyPZs34H3WRcqWd6v+g4waiv7Jj4LprfsoPIBHtgikzgSwENimY2F5Ht
	 Fyam4I8bi2JLZWLmzA1NKCqWUNgkUiWybrPiEmGmF2BPlyNWD5Uj6ctDUfbkb/YP3aLXN
	 Bfb4D3hrkfAk6IDTEFcpWlHB5LFgPPfZqwor5uLoIRa6hxBU4xm4H8eCui7NvpkH0hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65CB31F000C4;
	Fri,  1 Jan 2027 14:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812337;
	bh=fJd1LN8G8Z58M9U3G/oG7XueYVPtpL0vtqQvrEZvD3s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hmO7ZcjzDVgjFSpiyUWyAqnj+23wd8vEKKiYlaSCG/WPjm6v01cVpplPfRlkTuIFE
	 rl/UqEqR2RzDzEzM1C+1obG2sJ5IZGNCk6+NLGviyTUqvZ8krMe78mu0VGj+jfm4zM
	 Mau2PnAXbDO7/2zLJ68t2iQglk56+JVmg6MXuGtq58dNRmgzi6PmJe3en22kHv18pQ
	 NBVRxceT1TL68JKIx0GI4UHs1e4kltLe3dxmjIKOhd9ZqlbmVaV19pqrrwODz1sD9B
	 iZoVGaXwfvNV7O3/IyGP+IGSC58uRCelmQBUEje6TFaSmUbk067xwbkikmpScz7zHs
	 mx4/mtGHXCx8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1643550B3;
	Fri,  1 Jan 2027 14:05:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH v4 0/2] xfs: fix pNFS layouts over delalloc and in-flight
 direct I/O
Date: Fri, 01 Jan 2027 23:05:35 +0900
Message-Id: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK+yN2sC/4XNzQrCMAzA8VcZPRtp0w+dJ99DPLRdpoW5jlXHZ
 Ozd7byoiHgJ/AP5ZWKJ+kCJ7YqJ9TSEFGKbQ60K5s+2PRGEKjdDjkYINDDWCbo2j4oa2zTRA8U
 aNtpJNNySd57l266nOoxP93DMfQ7pGvv7880glu0/cRAgQPOyIrcpLWq9T/aSbu1p7eOFLeaAL
 wdR/HIwO9YotXUoyenq25FvjuS/HAkcPFdklHHcOvp05nl+ABMZn79MAQAA
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Josef Bacik <josef@bacik.io>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798812335; l=1844;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=NKumdMJP19tWc85hgjlJBHWVipxOQgaZqAwQCa1IKd0=;
 b=Lj3N3RaOvLPuy4Po7JBmCS8rtVT46tnCHHSQYLifEY/j50tZ3agQ43s/sYnWkq3+coGJ26mL7
 uhjVE8jthQqBi8c/eKPFWID9LEjWJ6jYIPsdX3c7bEjdOJo1Cr6XBbA
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

LAYOUTCOMMIT can cut off the server's finished direct append. LAYOUTGET
can miss blocks a direct write fills, and warns over delalloc past EOF.

Tested with modified pynfs and generic/013, 075, 091, 112, 127, 263 over
pNFS. Failing without the series too:
 - BLOCK3, GETDLIST1 (skips GETDINFO1): test bugs.
 - CSID7: wants files layouts.
 - GETLAYOUT1 (skips LAYOUTRET1-3), our BLOCKMAX1: need "nfsd: stop a
   block layout at the maximum file size". LAYOUTRET1 then hits a test
   bug, LAYOUTRET3 NFS4ERR_NOFILEHANDLE.
 - 075, 112, 127 over NFSv4.2: need client commit 1066b688443b
   ("pnfs/blocklayout: don't let a READ layout hide written extents") and
   v1 of "NFSv4/pNFS: prevent i_size regression while layoutcommit is
   outstanding".

Context conflicts with fs-verity v23.

Still open: LAYOUTCOMMIT can leave delalloc inside EOF, and folios
cached with the old EOF can overwrite client appends, lose stores into
holes, or expose older stores past EOF.

Changes in v4:
 - Refuse the layout, like the base. v2 freed the blocks, losing an
   append in 3/3 runs (1 KiB blocks, one-block free extents, error tag
   bmap_alloc_minlen_extent). Refusing only helps while delalloc exists.
 - Keep the eofblocks tag for blockgc. Christoph asked to clear it.
 - Drop v3's LAYOUTCOMMIT changes except the wait. Its punch could lose
   later stores through existing mappings.

---
Daejun Park (2):
      xfs: wait for direct I/O in the pNFS layout operations
      xfs: refuse a pNFS layout over delalloc past EOF without a warning

 fs/xfs/xfs_pnfs.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261126-xfs-pnfs-delalloc-eof-75b3260aecbc

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


