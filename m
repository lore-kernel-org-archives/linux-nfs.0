Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316184;
	b=bHYrT9q01yeCkR7gcF+RTutXlxsyzwtx42Unc+q80BkZ/aVBSQ/1RrIHr7hN7gqr9eK1
	 g3CPnkfeB5httWNzsnKmueD6a5jwLjQhb8yxg5nRiodxsuUxiloh209IeCx5vWep4enMO
	 xrPLmN1FcR0r8cQnltB6LOLzZyl4XNIyNNqiIqdTeRa2SOtYG632J1AIm5ef/yQ3h5mHH
	 oR278pURBf6wZk/rgDOi1YBPyPp8TEu2MnJZInvLCWGBpkd7QgDVQ/5LTQShyB79ruZdB
	 I0iZFbOFbroXerLHnKAQuT8C1s9j9Jq2iqQPeDsUl0gbsa+11hGbOvcfZBljwEsAe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316184;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=IMJFaX20PDBD9NMD7ts0EYudlfs8vUjfcVh1bu0DLz4=;
	b=5QYhvR3y2pb6d3oeHbiROGqgpG+10zimL7zPIAyuTV6OZrxWlJP1FFOFQj4RyLmJQO8n
	 6ZtD2yz/OLcdsp1nbddgaixO5jIeajOietfmyPExiQ7ptAZQieennsKIc831fZGI2ygAc
	 hdBDsHFX/LRaVf2oatUqIKJAzmVK1OTTbWkPnzuP3WQVkNdCsyY0lyFVvhtZOXiHHV3wH
	 0S4aOpUR1tTaXrYU0s9bhR1pOXcigI1bfVn7Bh+es7C0AST1Y3ulEIiAblkug7IObP/T3
	 2cPbbLZdVy923Mp2yQUvrSjG4p0lx2fuS0emiE9WBpQLPpwXI9KN/mb9L7C7ynE5u3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlhmI61N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B520606A336
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlhmI61N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8741F00898;
	Thu,  3 Dec 2026 16:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316183;
	bh=IMJFaX20PDBD9NMD7ts0EYudlfs8vUjfcVh1bu0DLz4=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=VlhmI61NNxU0LWTDuhHMPqs9WRRAzxqfSly00eWFCTzfenmF5Jh46yrE/fpLlFX5N
	 yNRcFcuQHCvpz+jrPqiLliDM57gqwLFmOhnMvfVmOPFTEUHkQPz1qdD2HUXiqKlz5H
	 C1XNnEjSr2NL4UDmy5/J7p6gnfVMF7QTrYgFgjWLVFtMZW0AZuu4bUdMkzly+l4s2q
	 +IiNBf9nkaxG1n3GPw4N+QvNfJTldbPLW9RdhXBIcyIJFll4zVbXm20jtH1V27byE9
	 eiypAfy93UhtNTHd+R+ryo++12jixg3hqhklBXQA62HnGyE1iyvutKCiV+H8Ssrbo9
	 d+8fkdMPoecxg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0A3805D97;
	Thu,  3 Dec 2026 16:43:03 +0000 (UTC)
From: Marius Dinu via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:59 +0000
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
Message-ID: <20261203-b221788c2-c2f8f16b02af@bugzilla.kernel.org>
In-Reply-To: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
References: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
Subject: Re: NFSDv3 alone can't export btrfs dirs: mount.nfs: mount(2):
 Stale file handle
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

Marius Dinu writes via Kernel.org Bugzilla:

No, I did a git bisect down to v6.1 and the bug was still there. I coulnd't go any lower - the system won't boot. I would have to install qemu and make a VM to test earlier kernels.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221788#c2
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

