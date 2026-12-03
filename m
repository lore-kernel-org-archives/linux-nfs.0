Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316176;
	b=Jz9fmuRTqIj96X/PwGCwx9S5fwXuJntqQJp4b2fs5qSV4z2f8xOMzsxQ2gQfNKVuMB0B
	 14x8BqQMpbN5/+EQo9HjS6Z+a+LyxhJ5wHtgObud3UrWXZHrZXThBsKJTX58uoqIDODfk
	 lCxZ6qOWqPDT1pLwgTpzjELvpnpQ3BchuJ5kJdxhfqrLol8z067zyoYWwl4QLVCNNdM97
	 JHBW2ph7eUezGmEO79T/NCnpIeBcIj4lzOZ6NBqYWy1/j7qcZL5rhWOmaeG6OSRB62du7
	 n/zWgJAfefHBuP27c8bj93BNCgKdJDAyY51jgP/JnMikK1uYNN4nt7WCc8gTXwYl1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316176;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=gbJsUG487YXC0V5DUgvlgeP1Brem8+lET1ImNFRDTPU=;
	b=hne9gtwR159nvQdDfK1yX/K74GWMaFhFlBB1xAMI8XKfAZRYzWCWqwRk551MXPP8UFik
	 Z2kNWOmVat1t5KvgYJz14duK0mO3BACRKvT+U79H9B0hGRhPBF6imYoD2fSVWlxzI276O
	 Y9fj8+XDuECUiinTeXJKUrqLV2oZx05JjCsxuWBmIpo6+0wwNqJSHg/mbu6EJcmRkuFhH
	 ii/9o/RFmzK/KTGL46pSpQGxgQZpaIJQTPRsUS7m9EqaG/PDZl28WXOeU+DClAGMd6fS9
	 Q3W90I3qVcoC4XJyEsoq6OxyqwXBEDMz3Q/vVJ5ZbeCjEQhZX2CbkPUTwhvbu7nrGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuThlgNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B097E606A32F
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuThlgNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634831F000C1;
	Thu,  3 Dec 2026 16:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316176;
	bh=gbJsUG487YXC0V5DUgvlgeP1Brem8+lET1ImNFRDTPU=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=KuThlgNLv/NSwd0eCj8UdCIoqTYaWe+qKWsYs8hQwxp+Jyp5WosmG2/U07JnPO3yU
	 ilsdq4Rd1Hc6vwm/ytIk+ooy90vF+jyu7a85tZlCGj8MDIO6qEiH6N2rIEYSHaT2/q
	 ZNStHcZ/KSY7cOP88UtVOkSkY88E3nD1buoxllSj8RxU/p/HcDNB6lRsCnaNeeMw0B
	 iu5GJegxqKlzD3mrkwPNHG/aXinV2HQI6gwLYNQc2XRzexg2UuqeBTCFvMMKh3izY3
	 OhhznrI+y354G+U2OEnRix0rAaUb6YxdqbvVxJh516tIfoe3CJRPR+RRt4V/9KmW+F
	 34nY/jIyFJ0Xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AC93805D97;
	Thu,  3 Dec 2026 16:42:56 +0000 (UTC)
From: daffyduck via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:48 +0000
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
Message-ID: <20261203-b221631c5-a648b3208504@bugzilla.kernel.org>
In-Reply-To: <20261203-b221631c4-23df006823b5@bugzilla.kernel.org>
References: <20261203-b221631c4-23df006823b5@bugzilla.kernel.org>
Subject: Re: kernel compile error in: fs/nfsd/nfs4state.c
 (linux-5.15.209.tar.xz)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

daffyduck writes via Kernel.org Bugzilla:

(In reply to Chuck Lever from comment #4)
> This needs to be reported to stable@vger.kernel.org -- maybe v5.15.209 is
> missing an upstream patch that addresses this build failure.
OK, but I won't report it, because this bug report was just a side-task for me. 
You are free to report the bug there if you want.

The problem is probably that the original bug report from 2025 says pnly kernel versions "> 6.1.156" are affected (which is likely incorrect), so noone backported the patch to older kernel versions.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221631#c5
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

