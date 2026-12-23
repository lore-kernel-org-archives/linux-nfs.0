Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017846;
	b=2kPC9WsYaEK708k0LIkEd44pihq5zsxY9iycS0VhxIlhBKUG54ci7W7Xkvg3raI6a/xH
	 j8+Mx9SYgREqmnYiFPBUSJw4BlJCr387JFX7ZLBRWmeHVm4M1AfPMEcD9w7bXsAQ3q4l0
	 2hU/Qq6KXKxXnZVqjfeBGnfAEFif5KHUT2k7nXMjyp24pAznqTd2Gfnu0UHaGOt3ac5xx
	 nlr+W/WuURh9QS7MFQIanhVEqiYdOdsJu5R1IT6ZHbLAk2HsUstAoo1V71ZS56vXpzWms
	 Z7vXFV0REsT9fKsePs7yGkjD6/QgSurRe0keCYKdYRu7B8F76jztMQYkaVWbW8J5aog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017846;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Wsvp2hO6XGsvExtiImb7hWCXuE3AW29zUy25QtXkrH8=;
	b=ZtATCgHuiEIfF1odfUV2NCEYmwbG8hU49KRIhtRyPb9DTzciP5goicrvqKd5nThsW75j
	 fRhrFidsw11/6Ugf/daMkf/E+GsVJMj7a4pYvdZwp1xumCBuNL2KX9SGs7ii2ESwtSnG5
	 5V3X0YmWrFYqbSiAOCTCB30oTwwLrKYzLcmW7LurPmdZdiHRrnk2gopWljrktczAZq0CP
	 vfWdTYoNdGYEWW3o+a8pzkQy8hh9DyJVIA604sm85tFJz1kNpqVuac696YzhIf6c6Kcwd
	 zP6CDEx+foHBtxeI92+XCbll8UtXy39N0cSZHmJokbqxTEkOFQRjkgAjFAMqKlW35cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AilNoRNU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB25606A31A;
	Wed, 23 Dec 2026 09:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AilNoRNU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798017846;
	b=Yv/ZsAuvTjWwyrg7eR6DKsIFU3DlTuawuw9yFeH+dX/C6jJVw3vDuOilj72ZU8OsXz1B
	 v2cv3FhPGroMkXFkiWurqGl/w2CAqawBQnGTjpk04qjZYtmB+wMgPCbkNRAwZOCMXQbAB
	 mtqBlX9hZfBVPOHntu73JDglKjuzqRAz81/bhPxftpwBqZSzotsXWOnoJIrF1TfHY2hm1
	 tM8imjXn/3L6maLy4xvf6ljwOMDFVUOXRgvDapoZQLyoF3LFZNBudldgm19JH9vucsBu1
	 NtJze224Q06qzQXU2ybFkSDs1kimtIXRqVoLZ2Xjems3zE1nooVa8nI97qo+LQN0a8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017846;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Wsvp2hO6XGsvExtiImb7hWCXuE3AW29zUy25QtXkrH8=;
	b=uIEtNqv9DuFIy8e3IIm0OelcP1C1EMUEDbTvws2JDSzVKSWB9cU2XT1j3Ctv7+LGH6uM
	 42sV0l8E0LkBHM6XoBMIVU4foGWqwOWQ0/T7iFc1zNwEAvbsdvmtutH127nrmeAtgKWyA
	 +zDowoh7miQtu71rNDBEe2C1o+ZmVsBJtTXsFizXUXXgYSR/jmFrmK8G640av5jTmeLtz
	 KbqrpJBpNO8DreJWrJY1fKK1BXXELA4ZqwCVpNdg74TvcSoqdr0S6OgLlk7JgZkAQfvbt
	 qWDeHlJhNiPbLVsdYrIitklQaHOs+LFTKUN3fLJqtVKDLCICGSEvfC0bhDV5JUBUNWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BAFE61F000D9;
	Wed, 23 Dec 2026 09:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017846;
	bh=Wsvp2hO6XGsvExtiImb7hWCXuE3AW29zUy25QtXkrH8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AilNoRNUCjzoLGDc4Ppajg5XdQMntTjI5Q100IVKBk26ACbu+3gwzaedjhWI5v+kt
	 McB5rNhcTT3Yy3db96sYi1ouia6XgvSJ1oPh0fSsaOomMKqFU9HclQhueDzBd1FNQD
	 ETir7Rtu2qyDbwKiDMtS6FlqGh5PW1ddH2m9sNGNYT2bvy9jl3D/vNYWx/zNM2dPFn
	 tiJR0FQ64KG3jreTeUvTLilsO1d3e57sbQ+pEge3c2N/OLk2v8wJmpYm4HrS4i/BX2
	 uV2NZfD2Cse4qeRjdlRTuzSmmpyZQ07ohiSskKQdbdK3cAtWClw3zYZDK/oWQBFypz
	 zfJtCXPCKc02Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1645C56EF6;
	Wed, 23 Dec 2026 09:24:05 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/3] nfsd: two cases where a layout recall is given up too
 early
Date: Wed, 23 Dec 2026 18:24:04 +0900
Message-Id: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIADSTK2sC/x3MQQrDIBBA0avIrDvQKIjpVUoWomMyIFocUxJC7
 l7p8i3+v0CoMQm81AWNvixcy8D0UBA2X1ZCjsOgn9pOWhssSSJmf9a9Y6Pgc8ZcpaObQ7TOzcb
 6BKP+NEp8/M/v5b5/WVSHJmkAAAA=
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798017844; l=1841;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=7uNZu06l6kFeuKPdcD83C1jpzH+wX4c+fpvTab7v/TU=;
 b=sC6S72ejB0gTaJ7NIfBQ6Gk3zAgFo7YKytaw+WyJm3QHsdYnrLssDaAYaly8U+vD50GiYMWZ5
 JBio9pTrC83CACuLJ63Ay1Ou9uuKoQ0Hc7EoyR2UzBDefjZt0XnDn76
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

nfsd gives up a layout recall too early in two cases. Without a
backchannel it drops the layout, and the operation that waits frees
blocks the client still writes to (patch 2). After a lost reply it
fences a client that is alive (patch 3, which needs patch 2).

Conflicting operations now wait for a layout holder that cannot be
reached. In my tests a write took 103 seconds instead of 0.2 when the
holder was dead, and a LAYOUTGET took 182 seconds instead of going
through at once when it was alive without a backchannel.

Not fixed here:

- nfsd grants layouts to a client that has no backchannel.
- A layout is lost without a fence when CB_SEQUENCE fails, when the
  client is expired, and when the fence in nfsd4_cb_layout_done() fails.
- A layout recall that is sent but never answered has no time limit.
- A CB_RECALL that finds no backchannel is dropped, and nothing revokes
  its delegation then.

Tested with block layouts and O_DIRECT writers, which get no delegation,
on a KASAN and lockdep kernel.

This applies before or after patch 7 of Jeff's "nfsd: a pile of
bugfixes" v4. I will rebase my "nfsd: keep a layout whose recall
overtakes the LAYOUTGET reply" v2, which conflicts.

---
Daejun Park (3):
      nfsd: split two helpers out of the layout recall code
      nfsd: keep a layout whose recall has no backchannel to go out on
      nfsd: ask again when a layout recall gets NFS4ERR_RETRY_UNCACHED_REP

 fs/nfsd/nfs4callback.c |  15 ++++-
 fs/nfsd/nfs4layouts.c  | 163 +++++++++++++++++++++++++++++++++++--------------
 fs/nfsd/state.h        |  12 +++-
 3 files changed, 142 insertions(+), 48 deletions(-)
---
base-commit: eff2527c79d4b233fb7b57dcd499dcf2945a3f1c
change-id: 20261223-nfsd-layout-recall-lost-89cd688936af

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


