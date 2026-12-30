Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624057;
	b=sP69G9SopEwIkTzMN2mc0xeV84O+gB7bSW700mNZY9VyTdgR5FBi5ngHqdhPXIhBXEhK
	 pna0ZaoR59be9LyfiPso04K0NXytEuwhhuVkxsfkVCuBcNQJeiSVb477ghiMu7k6VgJMw
	 eviISD6upsgHKg/1rPWRFovN9DVpJGnw/KpEf48RSZbJ/NGyfbSZ+2VjoLfzFmGp0yZs7
	 1YBCU6OJqcINW7gmOWe7+QZaso699+5799i68bu2pJY8CzMYPMKHKM04sHq34BNC0E2w3
	 9rZ7RNpCjCwtYKi1NSeJala+dHy/uJkw4cFgbpRV8QUjZfjn5mvrsY+gGT93E3hZvDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624057;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zUYR6RRFUR9mTMuyrRc4BF92TxyA2AI25+agL4PnO9A=;
	b=anEj6gamkSR0DydVeQGDU8ecMM6KL+loD+C5Yg3xfSqmQ2QBGst6DGXcT21asNfz8pnw
	 p6vEwySY4S97RiFBWtpXpmo7JA/rRplJSD+mcxEvaDZ2EZhKZqGEORWAwXyNyx+rPXyab
	 QnBgg/FV+PSPiTMKjBNr6AxzbxYIcEAsi0DqzBViH6AEqveC18AVvxvKA+Vv1tlV0qw6L
	 hSpBg/17Q/8qf0VztI3lAaILBUcsPpuPK2OISZGcSwMW8S2y6QFXev2pjH3B0xwAQEQVp
	 MGzjA24YfX8b/NekKezVLGmi4nIl6C9DvDJqU8BldjDs1esUZehhkdNcPy6lFhgLGYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve2YWEQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992EB606A6A9;
	Wed, 30 Dec 2026 09:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve2YWEQQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798624057;
	b=uIqxRsmm0EiraJ7RLhTXqa2uTGIkqtKAg858x0camM0StZ6zKRTmNVXZssH1UbYfE0Zv
	 gZJl02vOD4PSBfTdv7EyZiTayS7k3yUGWl5eVmLATy2WtbZr8atAx+4UvSVV+9lcGV4DH
	 KNlsiz5OLgUX3K2Q463QcqpJsXwWyCJRac0uNuFFuGuprO99ZHfbeTx25XMvqr/ylFS8W
	 ebLit56R8ucgnSkdcGtMV2Lj1lWX8VCozqwTOvnIfzUh2k3XKBraJqAdgyhPYm/NXB3Pi
	 eqoiG+5QyHL7RTszQrFaVP7SVwzdnP46OEr5G3upYnynFtYKV4Cqbo8baKuTKhMRDbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624057;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zUYR6RRFUR9mTMuyrRc4BF92TxyA2AI25+agL4PnO9A=;
	b=x+sbOJ3HpjwLzypRKeUYG9eAP0VSTIQ6Vqdo0Dpb+0XcmzSqFYReLrbtek5Drt5Rg1Yj
	 7W7mmNIP8QIyuAOy4ibF10Cj+ODVKVEzJpqXlPbMjmww73qcGxBOibsR3RYgsqf03A+Sy
	 kPkliYnrbW9SyKokdu/ZY3i9m7nYESA9GO4PnS8Jv5SC2UHc1OR91jwuzZmghbb6ZUmL9
	 tBNqD4hI3QX9OzHpLSoUYDr/L7nyy/yQkOTpbcasoj0AG7fbp1U61GfQZMzRFS3aYQq8J
	 HaoJatEyg38qmGKMtwQ29diEKnPCnQuRnyd8RXaWDudtiau5BIaEj//97A0A7aWeeFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2CF61F000DA;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624057;
	bh=zUYR6RRFUR9mTMuyrRc4BF92TxyA2AI25+agL4PnO9A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ve2YWEQQ6DbFiEKKdiPGFVGLlUkMpR9bzI/IaWsuiUxtMIyWlq83ZOFAIQnRm2Cge
	 9AGwMx4stSa7znXA+l9fz13wIlSJI/bNdZ0kJbOamVcwxw0kFbO/VT4NR3i+sd5NJW
	 brMAGLCdCl4DHuFAmRHQC41e+mZmZNI6xqE3NrzJIptxIQ1NWfH6RVQsGIXNJ7ZeJH
	 ryzg0+1X4LLC4h8ydW1EC64Bm4svDhTNVjRWw3ehE/tAS7TFjM/7d1hCnZJaEtQZfu
	 T3+bb/9fh0N1zSZ5blr/hqq6yJ8442fjZKvQN03E+fYn7Jej0DHKFA6FyeThHccgwB
	 M2TlJjcJLQixA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00CC658A8F;
	Wed, 30 Dec 2026 09:47:35 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH v3 0/4] xfs: fix pNFS layouts over delalloc and in-flight
 direct I/O
Date: Wed, 30 Dec 2026 18:47:34 +0900
Message-Id: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIADbTNGsC/4XNSw6CMBCA4auYrq2hAy3iynsYF30M0ARa0mqDI
 dzdwsa4MG4m+SeZbxYSMViM5HJYSMBko/UuR3k8EN1L1yG1JjeBAgRjIOjcRjq5PAwOchi8puh
 bWnNVgigkaqVJvp0Ctnbe3ds9d2/jw4fX/iaxbftPTIwyyovGoKobCZxfoxzj03Un7UeymQk+D
 gD75UB2pKiqs4ISFTffzrqub3zYviEEAQAA
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798624054; l=1708;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=wvHKga455TbPGDBVtvsEu+Jrwk0zn5TA+S+islhKLpU=;
 b=2dKIUCdPZ2Ox/q1Fp4d+nYRM1vxEWunMREdLxytnCdzBbkwIIhcY5XJ4aYemw6SYLNGuiMuey
 Mu3XujzOmZSAYs0n5MdcCsY8fNcajX2BDZ0WV4JIzjXCWZ85VQ0rvJz
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

In-flight direct I/O and delalloc past EOF give pNFS block clients wrong
layouts and sizes, and a page cached on the server can overwrite what a
client appended.

Patch 2 conflicts with patch 19 of the fs-verity series v23.

Changes in v3:
 - Split the wait from the punch, and add the LAYOUTCOMMIT fixes.
 - Share the punch and the tag clearing with xfs_free_eofblocks().
 - Skip the punch while the extents are not read in (Sashiko).
 - Do not take the AG lock if there is no eofblocks tag (Sashiko).

Changes in v2:
 - Wait for direct I/O after taking the iolock (Christoph).
 - Clear the eofblocks tag only for preallocated and append-only files.

fstests generic/013 075 091 112 127 263 over pNFS (fsx without
copy_file_range) pass with NFSv4.1. With NFSv4.2, 075, 112 and 127 also
fail without this series. Commit 1066b688443b ("pnfs/blocklayout: don't
let a READ layout hide written extents") and, from the list,
"NFSv4/pNFS: prevent i_size regression while layoutcommit is
outstanding" fix them.

---
Daejun Park (4):
      xfs: wait for direct I/O in the pNFS layout operations
      xfs: split a helper out of xfs_free_eofblocks()
      xfs: handle cached and delalloc blocks past EOF in a pNFS LAYOUTCOMMIT
      xfs: punch delalloc blocks past EOF before mapping a pNFS layout

 fs/xfs/xfs_bmap_util.c |  32 ++++++++---
 fs/xfs/xfs_bmap_util.h |   1 +
 fs/xfs/xfs_pnfs.c      | 142 +++++++++++++++++++++++++++++++++++++++++++++++--
 3 files changed, 166 insertions(+), 9 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261126-xfs-pnfs-delalloc-eof-75b3260aecbc

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


