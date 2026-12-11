Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991310;
	b=otFoJIlHsj78m+6pzmSQ+UOK4OBxoAJIMPSfvAEFRcXtuSuumQHE7lkliNmkslHiujaH
	 tPToNiisgPHwsSZJr2aF7b7+e1aY6HMpM58Iqsf3E0zPq1Y95rWIaOPHhncnyUCeYrnYY
	 wNIf47w52QxTPf3UtDm6pBCcumZBl906Mp218VS+GGyg0tQKt1qPuaHcvxACnjO63H0dj
	 1uJahPASXLfG60H+32GEMqZZMKWZYyfZPvme/Av/0MjHiofYXACqsqD8+MVKaHcFpccbM
	 ShxySoMM6OOqSrF6t7J7f7dn0/8PYdE4ZSQVrfgJwxBi4P8AqaE/LTLNAwMZO3BBsLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991310;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=4SdnLTWsj5AK/GSWxEhCxR6QWwpLF5vb+jIsMY4EUTI=;
	b=JgesxG/QjXMTRFmSQanjtTJFQom7rO06En3oGGWaHzMUtelMRtSEphpXDFUC6nHmkmjH
	 k8EVpQnpbBSn8+xgzDt+sE/NHYxCaeqLOnRoWI31eFxW0EU7GlnVDZtS3kbKnbexmGqhI
	 4pclKB2Xs5RKNBmt0V6PhpSLGQrJN8hVjQrdsjHX4L+t1Sd9Bk7cc+uTRUB9cMoIrzLtF
	 sn0H7gIs3HePgLB50Gd1nMaBuzQD3Gph0s/tQRlXCV3wPNvSpLOLzjv2XQafFWgF5/b+T
	 RdNy0cGZpxHoTDDeHDFTTC+4F6AdlacmGZdkYM5uXuUYxnZWxh6etDNJzh/bpnl9y2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccAfcw0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B9606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccAfcw0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB221F00A06;
	Fri, 11 Dec 2026 12:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991309;
	bh=4SdnLTWsj5AK/GSWxEhCxR6QWwpLF5vb+jIsMY4EUTI=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=ccAfcw0PUfMq6Kz3qmAyElgJ+cJfYiS8VrZqLbc+MudMENrJrTdkSxMy8939Svk3N
	 c8C/Rm87B4tcSfUVrEEARv5qNYCiIFyPi84HOSk36CBiREs1opq9xrEA17LfNdbDhl
	 w6nsZrn/Z2/Df2zv8wc02k0qX05pRv3I0TwgB4ihpYx9Mw6ibcGdVTHeZ3olKB/jOB
	 bHn1sqkgFTO8I5F/Yd/6LrXEzN8nGVPAf9lowJtuET8PvJw/49Ne/9xhHgD6jkPcbO
	 iRMkq2xDdGI4nzO6S8h4XXx1r52y85oRLg/+VCnJHDlK11r6KOkt1L7P7cFiLWjFfO
	 o069mIVGawBmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 996FF3800464;
	Fri, 11 Dec 2026 12:15:09 +0000 (UTC)
From: ericyunlinchiang via Bugspray Bot <bugbot@kernel.org>
Date: Fri, 11 Dec 2026 12:15:10 +0000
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
To: trondmy@kernel.org, jlayton@kernel.org, linux-nfs@vger.kernel.org, 
 cel@kernel.org, anna@kernel.org
Message-ID: <20261211-b221261c6-a66b20803af0@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

ericyunlinchiang added an attachment on Kernel.org Bugzilla:

Created attachment 311730
Files listed in comment 5 (RESULTS.md, run-index.md, run_index.py, statxloop.c, server-nolease.patch, config-fragment)

File: bugzilla-221261-files.tar.gz (application/gzip)
Size: 6.09 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311730
---
Files listed in comment 5 (RESULTS.md, run-index.md, run_index.py, statxloop.c, server-nolease.patch, config-fragment)

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

