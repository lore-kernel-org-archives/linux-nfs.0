Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316182;
	b=VuSggR93WV8g9XzWLHpnG75y0c0ah+Lmv747Tu4OrQ65ceQwr394xYXyFziP5KZj+tI9
	 /mlviW1xmNcQbOuF6mKCXPc96j97+hFjE23KJw4tz+B9iDigBf4fx9z3gPxf5H8UyqwDR
	 +ixM95FW7gN++Tg9E6AOWe1p0GDNohYBefMbbqbHrX0z76jTTGTo9YrUEpHzsSOfbV8zi
	 G04aD2bUnq2D1nzXNLtx3AGN0As9jH0I+Bx0nS/6Y2ZvI54hJf15pfWxOXjH/PQTsS90o
	 1lZHwWkDbBKkJ4coyoPQBZ4CEaKYAhcU1a7+9RLgEt2wIb3B5d9CS0Rde0odQcwo63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316182;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=nn1MTA6wi4OmU30b+LcgrqyOYr6SJAl1VydNaRh2BE0=;
	b=LjfE9I3aV/SHt5CIIAcFGxjEkeqnf+rUdWOX9nSI+GwJ3LmUlcVvXsCFhFuZFJj8uQfT
	 W8swLCSZHS1C07YKqRvZkC4xSph9Gruhwqa4Z3pPKU4mt4V1XATuftojR/e/LOny7bHDi
	 7hCuY5oUYSoIEnzErg/KQgvAjlu1wcf7SDqH8XBVaZEcgPjyn7LmvIlXZYHDrVbYb9FwF
	 s7uneVva/3l+oX04pgorEuIjnrhV6HRIPgOXCUrHmRvckKeGQpLmVLySTLLp4PVVjaaGk
	 b/t0iSTyD4ZFrTIxTWlvxTRqPRW5Z25s86wbvfbMMj/9rrut8jLnFOPXWYyWpnbuSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNy5oNQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E81C606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNy5oNQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABB91F00893;
	Thu,  3 Dec 2026 16:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316182;
	bh=nn1MTA6wi4OmU30b+LcgrqyOYr6SJAl1VydNaRh2BE0=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=GNy5oNQzklOAEir7TrrERMqRrMCZ7qlpQRiRiwFC77Lj6Vb/0e3wv6a4ZpLXTsmi4
	 gBc4RWLLt41CHr4c1EdgsRWc54zn242ekt1PTeeDDo08vxdmt4bK/Hv7j8gujWtYcS
	 U9GGmVJwTdHAeBeiJB6mYSggl95J0Rg+GCCJAuoycuCAEpvoGsqFU49uoYvHT+xZJm
	 S5D9QzFQFMJBx73QGiZUh+LHGjTEt4OX+BdOqAZYLT4hJJNYEkrwMROTjahkOxYhtm
	 kf4kNxjCp38YNzra3x9fNcY9nRmQTYTMPU5Q+a5zmil0hl/k5izikKDPoiSxLYgM4p
	 otZ2KiM9Eo2Iw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA923805D97;
	Thu,  3 Dec 2026 16:43:02 +0000 (UTC)
From: "The Linux kernel's regression tracker (Thorsten Leemhuis) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:58 +0000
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
Message-ID: <20261203-b221788c1-5f69b76f7fe2@bugzilla.kernel.org>
In-Reply-To: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
References: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
Subject: Re: NFSDv3 alone can't export btrfs dirs: mount.nfs: mount(2):
 Stale file handle
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

The Linux kernel's regression tracker (Thorsten Leemhuis) writes via Kernel.org Bugzilla:

Did this work with earlier kernel version? If yes: would be great it might be a good idea to compile the newer with a derived config (e.g. use the .config from the older and run "make oldconfig" before building the newer).

View: https://bugzilla.kernel.org/show_bug.cgi?id=221788#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

