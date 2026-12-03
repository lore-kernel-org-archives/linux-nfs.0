Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324108;
	b=oSOqd5sDiIU8n85HxE5vQ2/h09VF7EXH55eB+Ixuo0mLltZq/8vhZF6MWZo+eU8JP3LW
	 9oE2B8IqXd4Fa+3NjnQkw4oUo+eUbh9ItZoapqQInh5hgAt4NTxF8qNC/TU6e7H9F7kBI
	 zIvhtS0PVbsd7X0n3Spe2GmpTid1ZN0mGqoXrgsL5p72CoWMXzmklp14qj4AvghIXsi2H
	 CaSeG+jnZskghNTRt5IxIvmpZ/2bbnlts9NXIyJbjJsNi3AnhlnU7cxNqipi7acgycLXQ
	 6nSJSiEEra9z7smBOJ3JLbRK16jBQr27esznnSXgRi/nUPLn/u6F/B2qV99mmoAD1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324108;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=AkxlUcaCoOGyx4BfJzaWIFo1yGns8U8aaAeZ0mJvCPg=;
	b=Xp8PWpEjaGNIw5ZQUOrFJdSXPOwljMfaLafolUlzmf7EfHO341jGSUy4g2HPPo4s8LT5
	 Gb4QW3cgZN0mwqrrDv/pllclq7i656duB2EpZN3PmjrWcqjTjz2OxykFy7YXxE0sE7sZI
	 qLJBTRqAsdnfxo1YePtw8nMnlTWgpPK0ErnUPmWSlaiTYpOJGB0RswJEfxXILSYmZGdeC
	 1YVwgznxH4/7VZ7DZC9dMajqrfFZDuxCNKv2474e+pOAIiaUsMqpHmaZOo0z+ImjSl4/K
	 LlgwVaFV5Z8um2CNsA5UbrDmDY7/Ff5/REPo8BicIGwI0YswSnIKtT48NrF9eA9+2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3blZhkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8178D606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 18:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3blZhkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092F61F00893;
	Thu,  3 Dec 2026 18:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324108;
	bh=AkxlUcaCoOGyx4BfJzaWIFo1yGns8U8aaAeZ0mJvCPg=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=M3blZhkWybCG5pqyen8EeDbKzFx5H3Vw1by0/M3JguIvWC1ltg1zQoyJK2OTIXTmL
	 rKoTsKkxmASjTixl+7Cb7Acs5+qEMGXZHSty635FRIpHyYmzem5G4bSBeQVzLdswb6
	 c3vLr6R7bFZntTRC4j1p9WRxUF+06VqXryc7Y/3y0inAU0qb+dJ8vn+uMdbi1pEgIP
	 XVkorOMr//GEhHyfLagngI6iO/GsZRK/pl6wGabp6yS4Mgzp8ZS8C1Ow88nCbo/3IZ
	 HxvWjzoWW0gOkaa7q+YA/2481Qb+ckvwANPzpaO5jiZMJVaV9BkKEbH8x8/G39qDVG
	 UgRDl7AbUuDdw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D63543822E05;
	Thu,  3 Dec 2026 18:55:07 +0000 (UTC)
From: Marius Dinu via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 18:55:09 +0000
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
To: cel@kernel.org, jlayton@kernel.org, anna@kernel.org, 
 linux-nfs@vger.kernel.org, trondmy@kernel.org
Message-ID: <20261203-b221788c6-d42281a9819d@bugzilla.kernel.org>
In-Reply-To: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
References: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
Subject: Re: NFSDv3 alone can't export btrfs dirs: mount.nfs: mount(2):
 Stale file handle
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

Marius Dinu writes via Kernel.org Bugzilla:

Thank you for the patch!

View: https://bugzilla.kernel.org/show_bug.cgi?id=221788#c6
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

