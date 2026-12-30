Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663511;
	b=DimSBKLZwmAta3dRvpqYlYeN0XmChzfL9GR7b9VZWCOeBykZCyizEhUDadkCsJtybqDH
	 yOUsSkh2o0CPhvzwRrzv6F19CxkkvIHitTG4mSszbg7bN8awZy6Exp6b8ewZSqA97w0ZM
	 7ClRTf82/WzSpxPGMEffL5+mo8UD3U6Rae2lolUoyvH2HyJ1FykCj5B6Du1Rg8thKGrK4
	 L6MJGJTyybpz17o9fgTnqZ7bNzDfJuvpWTzbimBEYrVRkJHXea3gaPn4d5mZGSY4c5v2g
	 vcx84BuofYlCq2yhOX0bl1VMzXmnohuMwRooZEW11KqNg6U1gAnIIisYFO2S8L76PfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AfUqe5UYusJDW42aG0oWoFWtEWIdtpbntq68xGRFP0s=;
	b=cJ7vuFhm4f7zguCT637eHsowVMGbZCO6cTUJC+ztv+Pj8O7kbERhxoYSRPY5foQ3NaE8
	 /WCKNbHv9PDfWUoekQXDqv+kO7/JNJckZdaDwTmY3k3Ytq5UgXYBMrhl/Xj0s62ecEjzE
	 JH/DKVX8kQ6dWVNR2ew7M/VsP/Chqut5iu7QDnZf4HQ/gBtukUwOSRPp763jif5B/qzcw
	 xTQXCRyIMPGwc6TsTee9B5qCnBU6/ixRYnfL6Q+j+wLpI7gySFEVOBE3WgvtxI52b6xoF
	 iKT9ORNbWzjcNLZ1txjsRsPJr1wiG5XWL5M/tomiOuhzES2TcDmNywbizIl7S4pdIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef315R6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33A8606A31F;
	Wed, 30 Dec 2026 20:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef315R6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774951F000E4;
	Wed, 30 Dec 2026 20:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663511;
	bh=AfUqe5UYusJDW42aG0oWoFWtEWIdtpbntq68xGRFP0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ef315R6xWVc4jyCdsByFAKvWs0vROUxZJ379agYunz4OkrszP9mI4V/97VtZzXGpS
	 GkdV8D82S26S+QAkte6yaeH2R0gQ3hsAGcrpgbruzJrjQjcoF64uyNmnb7ykx9oLjA
	 WsLFdLSwzj77H4iMhPSrms5ZFxN/gY+2YrgHtwF3dRYbl9b28hzEEtgvBcoH7Eidwt
	 AtIiAB5u4LJAygB1FDNXtLn1KbxO06zRWNP1Mpisb5tFIR9+WvhtiFfZoi4Ixnq2HD
	 IYFelShOLOjeFmU4F6lWWcsr33XYPJyggCs8i/b8pVvsc7e7xS9NLhZas3Qtn2Es0U
	 Sn48HtkFzxk4Q==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	cel@kernel.org,
	jlayton@kernel.org,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 6.1.y] exportfs: release get_name() file synchronously
Date: Wed, 30 Dec 2026 15:44:39 -0500
Message-ID: <2026-12-30-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com>
References: <nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 11:59:45AM -0500, Jiawen Liu wrote:
> @@ -337,7 +337,14 @@ static int get_name(const struct path *path, char
> *name, struct dentry *child)

Your mailer wrapped this hunk header, so git rejects the patch as corrupt.
The subject also differs from upstream's, which is "exportfs: Release the
get_name() directory file synchronously".

The change itself is right for 6.1. Could you resend it with git
send-email, unwrapped and with the upstream subject?

-- 
Thanks,
Sasha
