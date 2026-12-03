Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316163;
	b=cFuxYu67FmkBidMDZcwbuin+h9k29uAgONF2Pwp99af7F6G+RPAKVpQkuMKHyUQPSznb
	 WTM4BpYsE7Z1D8tY4FOopYDgvTMn5q8fPHbEXIqCsfIKouXXZg4gBrWPvrgn0kwLX9GBP
	 HiuNO76wjbOfgwYySRMd+88A5o9o3T1qqFSr++0xzaDfeVhUqSMbhwfGi8HokPi4DkANF
	 42XDKmU30UYkVaNQVjKEXZs5/IG7ZX6gTfv7GtmPRcZPCewGFHASUg1teT1Y6Quwl6lR6
	 obyrvMBVMq4fgeBe3/Z1sUFwK4RPZTIoc3NBkJoyqT/zGL1SBlQfnF3cNUMKpRLm3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316163;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=Kv+hwYxB+3EoGCDUNNK+FQtfBbyln+eaE9KEWtBjWw8=;
	b=px7dETfN5OBYHLz24JWyrCyKBqp5weeJt3AIm3StCCZ1680hbpUkiEYe8yz/F+kSdJHc
	 Grb5RI00NQtAF3StQ36bIc3J+5Q3NC9wEjVDzhTHUCBC7em53gD/HmO8f9y6YAXoQgJuj
	 HNGgjs2eGWmxcJs1WesQPLMklHei77h8UgM/jOpO7LiWvbAXyKIupxxYruHkHaC6c5vPg
	 7jy55TyBAVLw8bEfre6WTIjHZF5DJkjYyZ9fm9X8v0zigBvyDqpf7FwTUTJJMhbVaDr+q
	 QCyOQlNuhNAEi4QHL2E8fJ5pldIy8uo0S6O927qwA+qqFN5kPbhnULHhe2VWxboh4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEpVZfWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D34606A33C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEpVZfWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251681F00893;
	Thu,  3 Dec 2026 16:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316163;
	bh=Kv+hwYxB+3EoGCDUNNK+FQtfBbyln+eaE9KEWtBjWw8=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=gEpVZfWubgM+SJacdD2tfYi+6b2Dzr9rrGOXTi3kCyFLk5XWDsLUj0T07XPXH1pox
	 xqB7xgGRxxBP3K2EM58i/WNCu/VSxTHtsyz9x21yYYEhzJq3TvPY1LDtVggOKecUIw
	 5WMhz3sv/H/Zv7Ope0sgFl+TZR1+rmdAZxO0DBaiyRIrNCRLQvHrHZT6Ci/y+yGuER
	 9ONsG3jzDQ88+bxD8Btr0UFUrgj6U8judyop6Lal9F5epPQomHQFgw81Y2KCMPfUHE
	 UoQfTD6L5UJHxZ6e/zP1nho7krdoGdJnSzrRQGyoQWbYmeXXnkgncI5fWoRRF4vTCy
	 dE7C/FYfCuAwg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9FA3805D97;
	Thu,  3 Dec 2026 16:42:43 +0000 (UTC)
From: kernelbugs via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:36 +0000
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
To: linux-nfs@vger.kernel.org, anna@kernel.org, cel@kernel.org, 
 jlayton@kernel.org, trondmy@kernel.org
Message-ID: <20261203-b221261c4-928069318a62@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

kernelbugs writes via Kernel.org Bugzilla:

I put more details in the ZFS bug. tl;dr is that for me it's not just statx (so I'm not 100% sure this is exactly the same), but does seem to be "near" readdir, such as readdir followed by getdents. `git status` or 'rsync -av /nfs/lotsoffiles/ /nfs/lotsoffiles2/` are particularly good at triggering it. NFS logs and tcpdump don't seem any different to me. I cannot reproduce this on 6.18 series at all, but 6.19.something (I started at 11, haven't bisected further) seems to have kicked this off.

If you can help bisect, thanks! I guess we can find out that way if my issue is the same. Can you confirm the latest LTS kernel (6.18.26) is ok for you? If so, the first 6.19 series kernel I tested was 6.19.11, which was bad, as was 7.0.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221261#c4
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

