Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408906;
	b=FKk1SbA9KVZxTcI4W8QGz34CdMq1cUNnHmGR340flyYRHoQS9K1fwdh8YiltYkVtk6uc
	 Refzn+XsWqbGNdt9woN9nox8Ue4RXGBeV1LShRfY5CLwpQVbjfxziV3saao5zHJgYmNCj
	 y9qfbSx6QshGOymkuzHUkAhSU997ynfXoKecK0CSuTT5exUs53Huy3TNEk5/G1nmOTCLK
	 ptiEEUeAATSPT/NI7IEm1mZbvk4Q7vedmkSpUMYDxQrzC1pC4KCMzHmsx4IKSZIT/6kQe
	 YPYviuJHGHPRXTiexhGGyFw8pSLuCLRbD5fGQsJN2Od+Xtgp0P55RSsZ+qkZhZdcG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408906;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZsqGVCg4LORPWyolDZz1wl79XYpM2JjCZ7xC+AZmcWI=;
	b=BIzSkZur2up1PV1oZMgMMur94iYKf+tOkZw0iM7snohoH+1hS+ilpOGh6jC1ngdV2d+3
	 4MhcGK51S5OJ+NNPP6pKXJvjcCA1lEvfs7S0HGgAnhhjyOMWzWeF1D+Q2lt9L7GoVQS8Q
	 dk6BDqx3Z0xcycvadGnuMFdsE+mMV7Qi4rhUrixcHGUifBjCpWa3SzfUXF5LJ7ieUR1Nm
	 GG6iS2ZqP0yJzG70ETJf1Vr6ax0r9HQirRDNvhUrOCn5hqdx6U19ZR2M3U/Ocz37DXFcA
	 I5VOpg4P8fQVBXOuR2V+sHOaEW+O0PNghdnHNMxk8N9Gqv/ZY4mwOLVKO3AEuP6KdmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9XFPLJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90E3606A334;
	Fri,  4 Dec 2026 18:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9XFPLJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6568E1F00A07;
	Fri,  4 Dec 2026 18:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408906;
	bh=ZsqGVCg4LORPWyolDZz1wl79XYpM2JjCZ7xC+AZmcWI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=R9XFPLJGlFTZcZSunmPvgHGl2l4yL2st5BgF3NdcHL7muBQmPXgIttexNb1q7Iw8r
	 nw8spPUu/AwKx5hhj4Ux45a/4MOEZ2WnowCIuNg56f95ssAU/aEch9UcuacAsKsrZb
	 gPmOnTFVdmq40GldAaKtOVKo77/mG9e08DKwAQGL29KJ/lyHo5OH9OgjAMsn8j2dLr
	 Ux5QPlLNFdI+Bjykz7a7M/RgvWCoAAVx2XOEAvXXxn1t4qxtldo9H5PDeh/htwKXwD
	 Fqd9nIu68E2E/ta5/2ddaQ3xyC8JoxM6H/hRUtHrm5fD6KjnFChoy5LctVICr+vMKI
	 RRieElJkyDfyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B233808236;
	Fri,  4 Dec 2026 18:28:26 +0000 (UTC)
Subject: Re: [GIT PULL] Another NFSD fix for v7.4-rc
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261204164812.11776-1-cel@kernel.org>
References: <20261204164812.11776-1-cel@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261204164812.11776-1-cel@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-2
X-PR-Tracked-Commit-Id: 3e9497e1bf0c4c8b7257ce4f749315ec5c81244b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 91fed31d37ba01f6fc57e948ff40d438a1ec949b
Message-Id: <179640890484.1800517.15855572939032136489.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:28:24 +0000
To: Chuck Lever <cel@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri,  4 Dec 2026 11:48:12 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/91fed31d37ba01f6fc57e948ff40d438a1ec949b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
