Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798832390;
	b=Y8e91CZxJLvOeF2z4sI0XWsm+LlmB3PDQMHeDU9fUJ6I7axxB3cRgze+qcLMdUojTImL
	 oHDmljajJUme+Q3aDePlrJPkBVuHtkYqJgbuuNRqP1mKoPjD+x0gApyCaK0Cno+IkP0He
	 pzzDoTvL8CPiFQIIFBeSyrWZlxCUlscJdtto936z6IguXGQqn9nFIJQpZ5Yg2JsFiyKkL
	 158Ruq4xPmrdTkk5QT+mZkq2mFjj5gP4+YU6q9epg+6gHVrzM9EevShHpFkEzvnQffLlN
	 HIVVK8xGwUJ+m8h1oMt5MqGD+R6qx1iyRZzS0iYfqlanxKFbLO2XeT7GXmAlYRy1uog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832390;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eoHjjMiv81oo+cffQvMGESgdC+7ozVdb1f5EC21aRa8=;
	b=2PkThUQX8x++WSQ6xogm1Mj0pLBGk3ESeGU2BfR0yHw6ZyH78i8zOCC/hg0Y7ULkBNMN
	 m/eXCtcX5KntMu8hhYmk6pfgQ1EChlxUMh8jm+1nmlkdZrwNtHa0Hm+SYDnmOI7nZSoiJ
	 Lrks/4j9KBxi8yws54htevCwfBab3NSmGGulunzqFZxGnw1N2EfVqJcrdgbDm82azUsrC
	 vagDF7GVPtrbsueiPJY9XLnwTJZIvQ9vsRDSrYizsLo2BX7paQ1mitmFZK6/zpyCb2uq1
	 iISUxCleFXilGi60SPIZc5pY85fysXui9sQsxt0RLgfOfxnDavRsY2pLmwrWqn6uROA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l58RtCqx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42203606A683;
	Fri,  1 Jan 2027 19:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l58RtCqx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798832389;
	b=LHLjJnp/K/2lsUgnskxeuL51WJ4Nih6ILO+g7hu+Deift4EDjMfikIkJS9de2qz1H+lJ
	 fuElJ+60Omf8g6//z79Y6e5fHGEVokZ2JsgNFBW61ddi6Ty91ru0W2pPCamhxrOLU2Iqk
	 LOnNH+S9i+U3ZceM8HDh97wD41cyd24n3a2Qte7bjtx6WdnBajwJy3ZHl8TSiqJOCycbY
	 9rFgZXo+4ngdnOZQNbe8dG9UBhdQ1SNepSNSKaBjj4G60YJpdbLdbE7k9Azbo4+OqjxXG
	 De2uMuHWKHQT7y0ImxzQx5XjGh2E8MKUQSvyag6PdQMC1CjM2eaZELl2xr+MfVId+Yw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798832389;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eoHjjMiv81oo+cffQvMGESgdC+7ozVdb1f5EC21aRa8=;
	b=YL13zTgmj7sR/l/301AlOlrK42OvcoXlysx3G/dt8m5p9karXt7jZNL/2laGr6Ev6GMV
	 vbOq4lXRj9z0EwizfK6Ia6+AyNnzI09XSeMN1YdSV/eBozDIw13IRWm5omgNVhKzXdtQE
	 8MoxlPcaAYUgE24B67wVW1pv10T9jD9PQL2DXWNNXWqParrSeeSLcTdhQbMSoBJs/Abs8
	 /6WvVF2zxYVV+j24tRRkdIAhOj95VzAb5NAmQ8Fd72sVO26X6pd05GaFmyKDVY24B8v+o
	 yilzfXYpFeUHoBOSfyS56dLPku9Trv4Nkj0w6zjVZ8iVaicgfDc9JO5Jy0YDyRQJM/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 615E51F000CA;
	Fri,  1 Jan 2027 19:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832389;
	bh=eoHjjMiv81oo+cffQvMGESgdC+7ozVdb1f5EC21aRa8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l58RtCqxHMfC6IQabRnKmtTALh7o0UkKAeWLuacS0bMmRuHyvWmGJyd01F7nAfr3D
	 J+E7hy4sBenobGT8Ofp/wqwQ88e/y4O9Q96K88QSYpsCjfGMwfeYomCsO7XUlE+UmX
	 bSeKlZaoN4vfZ3EshVMMlBcWbO4J6jo+hzCz3EHGQ6U3zgO2qNmC7cBM2M1xlWioF1
	 j+UWGA+tJYbdL5xpRrERCeD27BRPGcjisqQ0JFdtMJLEC/q021z38YkRQTKUBDQH0/
	 k6H7jX1s9hU1iPN7oeENR9u36xLg1DklP1Eg640Ygc3u4ku0seoPBcsv/DmF0PSXhR
	 4IJUWdj+BByGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B30C7551AA;
	Fri,  1 Jan 2027 19:39:48 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH 0/2] NFSv4: keep TLS mounts separate from other mounts
Date: Fri, 01 Jan 2027 19:39:36 +0000
Message-Id: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPhtIgkX0KsUHjaOuYJRdWwTx7
 qb18YOZ/ySFMJTq7CTBl5XXmODyjMLUxhGG+2Ty1pfWWWfioObYZFcEs0DS4NW7YFG2VdF5Sr9
 NMPDxb76bx/rpZoT9F6LrugHW5klBdQAAAA==
X-Change-ID: 20270101-nfs-xprtsec-merge-5d1c0e7a94b2
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798832388; l=2612;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=sSG0j5IOM67HQqNJ13fTzQAF3ORJvkoAqA0uR3J2ruU=;
 b=0RJjCaEvOrp8J+n+KrntS+PtPl6BYMfJNGJQ0k9Vmerc2h6s1+45GZo0ULFUNOtoSohf3xEsB
 16YQJyO4eNQCxNSYfaQVb5vQWxrdyD+nIE9K3CY11dzhfg8NNsk8g3N
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

Trunking discovery ignores transport security. If a server already has a
plain NFSv4 mount, a later mount of it with xprtsec=tls or xprtsec=mtls
succeeds, but runs over the plain connection without encryption.

- Patch 1 gives TLS mounts their own client owner string, so the server
  gives them their own lease.
- Patch 2 makes the trunking code compare the transport security too.
  Without it, two xprtsec=mtls mounts with different certificates share
  the identity of the first.

Tested with a Linux server on mainline (arm64) and on the Ubuntu 7.0
kernel (x86_64), by capturing the traffic:

- Before: file data is readable on the wire in every run.
- After: it is not, for tls and mtls, NFSv4.2 and NFSv4.0. Patch 1 alone
  is enough for this.
- Locks on a plain and a TLS mount survive a server restart.
- With 60 mounts of one server, every second one with xprtsec=tls, all 30
  TLS mounts now use TLS. Before, none did. There is one more connection,
  and mounting takes the same time.

Two things change for users:

- A plain and a TLS mount of the same export no longer share a superblock.
  Each has its own cache, as with nosharecache, so a file created or
  removed through one may take a few seconds to show in the other.
- If a client crashes while holding locks on a TLS mount, and then goes from
  a kernel without this change to one with it, or back, the old locks stay
  until the lease expires. This took 73 s with a 90 s lease. A clean
  unmount avoids it.

NFSv4.0 and the case with two certificates were tested on mainline only.

Not tested: servers other than Linux, pNFS, migration, and Kerberos.

Patch 2 makes the second of two mounts with different certificates fail
with -EPERM. Please say if you would prefer a separate owner string for
each certificate, so that both work.

I found these bugs and wrote the patches and this text with an AI
assistant (Claude). I have a reproducer and can send it to you
privately.

---
James Sawyer (2):
      NFSv4: Give TLS mounts their own lease
      NFSv4: Do not merge clients with different transport security

 fs/nfs/client.c      | 10 +---------
 fs/nfs/internal.h    | 11 +++++++++++
 fs/nfs/nfs40client.c |  8 ++++++++
 fs/nfs/nfs4client.c  | 11 +++++++++++
 fs/nfs/nfs4proc.c    | 37 ++++++++++++++++++++++++++++---------
 fs/nfs/nfs4state.c   |  1 +
 6 files changed, 60 insertions(+), 18 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-nfs-xprtsec-merge-5d1c0e7a94b2

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


