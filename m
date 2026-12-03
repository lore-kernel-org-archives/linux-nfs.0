Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316169;
	b=xgMyIyHraGDz73mMjByrPm1Q7Eib3QBtQ6mlyvDwdPcai5Z4HdYNmi46o47k9ay0KKBt
	 3FvijtCpVht8gWwlaaQ8wCoxycz/2x+8ppNeN3L+/InNDRM+phtluGOfY/F2hQmhMOY2w
	 UeCwZ6B0m7HbRLWQGcwNOdL1O0iEvkSImIC5+lsbqnkxuf4TVjGjBQ04q76aZQkxIDyKX
	 /yQLu5P6Hi2lAGkBun8tcsTY8Vtd3d5wyUFe4jf0Rdiz3cMURFgi5wIVdj3yhOpNm4eAV
	 AuKwlVZAjJVxks62J08H49ofTfja9NjsU6d3RTfm4xmHRF43IOwX7Za1ivYOEghen7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316169;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=hR8aUoBl+hoodXj0PErR75zvSu4xvLMFoNYKHIzRD6Y=;
	b=5iCsRh8MoYnfH/Pwy+xrgU0C4GINUvTj/BtGjOPj0aebRKs/9Ruvt+fzmzl7mWLjAT1E
	 FusQQ7s3GXjKoP0C0Trd37A3UwlpGvYEEG9zJ0STr9K3mfWROfmKzcQ6MBiHhTmf4EMVa
	 +kP4cBHpLodzsC2poMfgQlL9wM/90JOjwvAeAHfRON5OAjeAqCiuE8iXu9X/w4a/9fBRl
	 r2+KJdS6wrDoby8ZTZ8YQWYKGD87jDNer9JowPjvo8Hheff6MrGYa6JhP42dnHi+6z5k2
	 QYKYLQJfe8KsRuN46vHsLxj1IC3+33biPvTGKktCjzg22PWWQ5K4lT8lbxxDzyzCQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QN9WqwLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BBF606A339
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QN9WqwLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D0C1F00893;
	Thu,  3 Dec 2026 16:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316169;
	bh=hR8aUoBl+hoodXj0PErR75zvSu4xvLMFoNYKHIzRD6Y=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=QN9WqwLpHh/5g5ZQRu00gzlBBMqiuV62PESM6Yh9V0R44nLBQ2sTlKwdKEugEwzDI
	 IksQD9jKsg+gcBa/Um7Q4iD/M/UX+2IC/6Xn5kSyGY+d1JGUuEudK45N+Y3Fxxpkp2
	 DbTioVseqX4GWgvWcHmsWLw+cTYcrcHM7JQUvxQCydaJddgOxsD1gr565Jn2BfkexS
	 KNgaApAcvF5NkVpNAmFYqXPOn7PLO/7Uugu4PLSREJUfmCfv+Gf574Lq8DUSpvQ5pd
	 VGK6d2GyKqpNnapDw9LCpwhrNEed5N7XZUl2AkrxAUWSHYoTF20doc2CNhvhZ0n9B2
	 N8MnO1lm408Dg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAEF3805D97;
	Thu,  3 Dec 2026 16:42:49 +0000 (UTC)
From: daffyduck via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:44 +0000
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
Message-ID: <20261203-b221631c1-6b7edf340980@bugzilla.kernel.org>
In-Reply-To: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
References: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
Subject: Re: kernel compile error in: fs/nfsd/nfs4state.c
 (linux-5.15.209.tar.xz)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

daffyduck writes via Kernel.org Bugzilla:

I fixed it by, but my fix misses the point. I don't need nfs, so I don't care. 


###############  How I fixed it (badly):
	in fs/nfsd/nfs4state.c:1826:10:
		avail = clamp_t(unsigned long,  avail,  total_avail/scale_factor,  total_avail/scale_factor);

View: https://bugzilla.kernel.org/show_bug.cgi?id=221631#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

