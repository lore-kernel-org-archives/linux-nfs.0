Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316160;
	b=pmqtRLq/zAkNhhnvCllGHJgyX3CshKNTPyi/9uEZpUspYliW/fA2cXV0GHzMQjdQKSVu
	 zl2IGPqkiz52cHRT5+PyjyTwQrv5qpjIgQLfMDfMeuAw7u5rnepqzrhSBdmqf16zRF3rb
	 rPw39oqrF7oNmDYXwNOcSQf8c3+BznEmafWhp5lCZMte2AinsFt/gEApdpE2tG90TF5Ki
	 zQ/4H0blfoM8VItAu+mpAs9gJgDbiAypLqKYAwfzcErh1D8WRyUxZzHKhtUi8TZvL7Cjb
	 pGx8RlN89FmahW5FurXDblWf+QZndhchkpVYJUuPR+eM2gyXykcnQRszwBEcTa3CIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316160;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=zQTDbj0+AK1CSNPT04JF6R/39EUpMcYmQzqlGXdT5t8=;
	b=daqBT1PF9rRsyo4jsIfR1h2ZfNrn6ajqFIps22j/rWD36GxMWe+hNxj4hyUALv7Ks4Px
	 db7fM5AAnoJ2xjXRoDjsBwj+r9kCQcKzzE4+8SPrLJBIvdpisOuS1MtssoRlcrIjmCRDF
	 G25KR5IIkAGlK9nl7rYMSBsrAA9k8iSSP47B7uDMnev/ACGMkJPSdJ02L5WLIpG2HyGKA
	 4u+ytB7qSBpvieNKbQPzKLBacGoXw42dYIJThj/oYbYjnzchqEOYUKwxPPoLBrJlpeT7n
	 8ZI4TG/0wFXlJNfTqOIzll5lOcAWSdm6Q3+PpH8thYQDIdCU/wRI5SfdKVuGMtWr0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX2B7+AK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C75606A335
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX2B7+AK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C651F0089C;
	Thu,  3 Dec 2026 16:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316160;
	bh=zQTDbj0+AK1CSNPT04JF6R/39EUpMcYmQzqlGXdT5t8=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=FX2B7+AKYvBNnA5xYK9nC+hpEcBn4iY5WIRQzOJjA87vR5EKz8Kr8NeyiBhKixAum
	 PgdKRV9eRLVJXfegcBgiXEQyjDnbJAbtuOmUswP57zsXqeIax+pFPW5yW9FeAvMsQJ
	 WtMnbQf1se2AY/WY7MguifUjIuPeeMCLL9RAcYZprAEbtA9wLSE88RmsBnMa8dTQKV
	 H7yT9PiJF9vfe2bbNzab6Ir1sOhajnhO3E8bJS/NUwhVHJr3qZy+8AkHQa+DSwGy5p
	 aJfxjloY5sud7Eub/HtaebaLHTF3qcg0cgUu+Q38+B5f6ewaYvpq+O9faAlqu4S/XY
	 zb5q9sOfG3w7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA543805D97;
	Thu,  3 Dec 2026 16:42:40 +0000 (UTC)
From: kernelbugs via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:34 +0000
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
Message-ID: <20261203-b221261c2-8e11a701e669@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

kernelbugs writes via Kernel.org Bugzilla:

I am also encountering this since 6.19 (6.18 was good for the versions I tested). I admittedly am running ZFS under the NFS4 share, but otherwise a completely stock kernel. I filed a similar bug with ZFS, but this seems quite similar, but with a different underlying file system. My issue on the ZFS side is filed here: https://github.com/openzfs/zfs/issues/18487

Bisect is quite difficult in my setup, but hopefully that 6.18.13 is good and kernel 6.19.11 is definitely bad might help if there were interesting changes between those. Repro is pretty consistent by running bazel from the client, and often manifests with containers as noted by the original filer.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221261#c2
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

