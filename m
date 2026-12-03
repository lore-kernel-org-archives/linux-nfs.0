Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316175;
	b=dCBmI+tHiTyzLVKPG8Wz68I+rioR3h4wIKo2b4DwbSrYBInWWQ8ah31vr64feT7oJB1/
	 M3lrP+rwZOin2XH1h1xbZfqPgszsl39V0vfU7zTGib1nfC2wCqVRkyMPJiLgpYDDLEu9C
	 TC+GJhc/6Bso3AzF9kd/hBRjvk0uikkOeekk/dJm4e2NNo76YXajjYMG6aSNFLWFh3uDN
	 zr8Bb+4b7XILKMMUGqrcMtxKDt/Y8VFBto/iVmKYPzevk/ltPrRM1hnECEpI3gKyELteG
	 u++sp5L0EXhV+6LyDQvvohADXx3LVR1LHyU45p4BN3Z02YMpoaPyMjF26bX7wDxml/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316175;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=/PIrJMBMs5FrLI/3w5Ns0jdwNm2KW6ef+t7/hqgS/rw=;
	b=kxmbsZz8P5Kvv5SPj9HQA8PIb6T9iiLrop7geQpPYJxSVph/yIkvAJn/+Nd9GmDL9XcW
	 3TXwGrwyL7S1nUVqe7KBkFShKSGL9ukbAKmtLpgrt9xnQ+zGSkoAmoc2oluvZ5c+cNKFv
	 bQ9oF3mvCqV140h2EadKvEWLBKhF1DgqlSnEKzs+I9p336aU8Wx2r0JVFL9rEy3KyJ/LT
	 vnrC3VgTxub8KvF657n3nkQGqX1UM7VPazMHoSs1gmIrfTPEr45t7wTBWfr/rg8r59wIG
	 GZnp1fA2RcOd8jfgwOh1D+9RpayUbyzh0gEAX8AIZKZqUXkYWB/ObRMyNMzxoUVkibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oohdUPmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDC9606A33C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oohdUPmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCED61F00893;
	Thu,  3 Dec 2026 16:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316174;
	bh=/PIrJMBMs5FrLI/3w5Ns0jdwNm2KW6ef+t7/hqgS/rw=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=oohdUPmYpVWOx4pNojtd3BbkbXQhZUIpGeDkM6RL2GgdV8av2N39OyIqXM1tvPlOj
	 bmBm3xuku9/f2JVkG17iZvFMXo7uYj61pqu+mtRTO1BM+D1n5zrwhm6JhuI8JBZTAm
	 TCmdX9qrPMb0tPS69Glzo5Ipiv4B6b5bjFeBaf/nbUok9YOYQKmND0Bk0yoVKrAG4Q
	 uudMUKSABFnjqDlsjin/5UkoOLH53Pnb1cE7PRMNhb5ACUztVd1nUWh9FHLIFoENJp
	 PawSGPjmkdHcCozUVD0kpDEkNVg3Cf6smwD4Fg8WSJnaCYne2koaBvjSf9ktf20vSK
	 Z9dk7svvlkkZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B9A3805D97;
	Thu,  3 Dec 2026 16:42:54 +0000 (UTC)
From: Chuck Lever via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:47 +0000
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
Message-ID: <20261203-b221631c4-23df006823b5@bugzilla.kernel.org>
In-Reply-To: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
References: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
Subject: Re: kernel compile error in: fs/nfsd/nfs4state.c
 (linux-5.15.209.tar.xz)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

Chuck Lever writes via Kernel.org Bugzilla:

This needs to be reported to stable@vger.kernel.org -- maybe v5.15.209 is missing an upstream patch that addresses this build failure.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221631#c4
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

