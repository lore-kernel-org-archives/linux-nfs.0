Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316158;
	b=SO0M4gkez+bEN833eOmTSQYyVfhxHYqAcyx7vaeiuY9Oqzcj8YkBZCHoz8h/tecOOG6U
	 XY75fbuLtP0xEh8bU0h8649jmEl+uZDyxMUSVdmOz10hDRgu96UJLV5wQZSPiWY9qERsN
	 VAxuwOnTA33Pr9c+7Zk8vNGERW1rPDvx958SoKDCUST5NjiAomX6bihGOQorBu0+WGF9f
	 yr8d/F/LcUA+jmxfE7EyMa6DgrKeaWTifEsQmQ5+h9T1r5tBzPsJR6ZorPuNGtYvv2oZ6
	 FSB7QTx5O+m2SBIIz0qmPKBcMkGJ3RxA4+WD1ur134TLpBjeOIk1P4KBwHjwllVHVsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316158;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=nsbcFxd1+uvMQVTXuVASTJUm7+LMb1cXp0HiIZPYwc8=;
	b=GoXnKw+AoAmgqUeWdskePgfDTnABcgT/Cf/WEbLIRKpKlLffgF8ukYNb9O8aUYccSP86
	 +ZAthOtN98iWTMWFpIOEG9e5mHA4dSiE0HaJWyR/1hXxo+Miikdo9lGsKCYMBj5QJvyU3
	 7QBj+2tE4yc1qapZQ+/nZU+EoCH/cXUm+jCfQMVZrB4dJBg7fIZhEec4x2Xx/tZ5O0jfj
	 zpM2qfGTZj8hKr1xTFIZyGKWZ4PCbVMYcdrE6hGcta4N+wjTb0CApvgyMA/+p4w9ud8Wj
	 f9H2SCqNaMTWuxJCVYVMp1F94hvp8jpETFu2kSj7otokjJzzaRh+boq4M26J8oImlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MheLB4S+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F61606A683
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MheLB4S+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEEB41F0089C;
	Thu,  3 Dec 2026 16:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316157;
	bh=nsbcFxd1+uvMQVTXuVASTJUm7+LMb1cXp0HiIZPYwc8=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=MheLB4S+hmKmivs6e9v6wGlrDOIUvvK0IyOM2WW5WfehEKJQuKulzW8s8rhirH/6a
	 I6p3XRasbbrOg6LQxl6uurhUsDoEIcv8J5RuDl+S5XXv+/GbkeHKxqkYvOTalLdrjD
	 JumKZ2k+0eICHj6qmqqLUpQnOxbGpCw/qmg+MPigmeS0x4XZmbs0rKfkqgJ/1udOnt
	 BMOEwrIEGYazSzvRXfcVn9/jXWqgOWDc64R0vH/dSb1D4xL+ke4GLcsWGeE4vdXc8/
	 6KNM4TGYst+QL1VnRx1nRalMVcXjbC9LdWEnrW51O4M5sicfOniVE60jnMgJZqDd88
	 nkySjJXsyi9tQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE73805D97;
	Thu,  3 Dec 2026 16:42:37 +0000 (UTC)
From: "The Linux kernel's regression tracker (Thorsten Leemhuis) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:33 +0000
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
Message-ID: <20261203-b221261c1-b77a3112655a@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

The Linux kernel's regression tracker (Thorsten Leemhuis) writes via Kernel.org Bugzilla:

> 7.0.0-7-generic

That sounds like a highly patched vendor kernel, which leads to the question: Does this happen with a upstream kernel, too? And it sounds like this worked in earlier version, hence: could you bisect?

View: https://bugzilla.kernel.org/show_bug.cgi?id=221261#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

